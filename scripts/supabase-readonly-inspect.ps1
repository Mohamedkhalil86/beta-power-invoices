param()

$ErrorActionPreference = 'Stop'

# This script never writes to Supabase. It requires a password-free connection
# URI and asks psql to prompt for the short-lived database access token.
$connectionUri = $env:SUPABASE_READONLY_DB_URL
$rootCertificate = $env:SUPABASE_SSLROOTCERT

if ([string]::IsNullOrWhiteSpace($connectionUri)) {
  throw 'Set SUPABASE_READONLY_DB_URL to a PostgreSQL connection URI without a password.'
}
if ($connectionUri -notmatch '^postgres(?:ql)?://') {
  throw 'SUPABASE_READONLY_DB_URL must use the postgresql:// scheme.'
}
if ($connectionUri -match '^postgres(?:ql)?://[^/@:]+:[^@]+@' -or $connectionUri -match '(?i)(?:password|token|apikey)=') {
  throw 'Do not put a password, token, or API key in SUPABASE_READONLY_DB_URL. psql will prompt securely.'
}
if ($connectionUri -match '(?i)[?&]sslmode=(?!verify-full(?:&|$))') {
  throw 'Remove any non-verify-full sslmode from the URI. This script enforces certificate and hostname verification.'
}
if ([string]::IsNullOrWhiteSpace($rootCertificate) -or -not (Test-Path -LiteralPath $rootCertificate -PathType Leaf)) {
  throw 'Set SUPABASE_SSLROOTCERT to the downloaded Supabase database CA certificate file.'
}

$psqlCommand = Get-Command psql -ErrorAction SilentlyContinue
if (-not $psqlCommand) {
  throw 'psql was not found. Install the PostgreSQL command-line client and ensure psql.exe is on PATH.'
}

$sql = @'
\set ON_ERROR_STOP on
BEGIN READ ONLY;
SET LOCAL statement_timeout = '15s';
SET LOCAL lock_timeout = '3s';

\echo 'Authenticated database role and RLS guard (no user ID or credentials are displayed)'
SELECT current_user AS database_role,
       CASE WHEN auth.uid() IS NULL THEN 'false' ELSE 'true' END AS has_authenticated_context,
       r.rolsuper AS is_superuser,
       r.rolbypassrls AS bypasses_rls
FROM pg_roles AS r
WHERE r.rolname = current_user;

SELECT CASE WHEN r.rolsuper OR r.rolbypassrls THEN 'false'
            WHEN auth.uid() IS NULL THEN 'false'
            WHEN EXISTS (
              SELECT 1
              FROM pg_class AS c
              JOIN pg_namespace AS n ON n.oid = c.relnamespace
              WHERE n.nspname = 'public'
                AND c.relname IN ('products', 'invoices')
                AND pg_has_role(current_user, c.relowner, 'MEMBER')
                AND NOT c.relforcerowsecurity
            ) THEN 'false'
            WHEN (SELECT count(*) FROM pg_class AS c
                  JOIN pg_namespace AS n ON n.oid = c.relnamespace
                  WHERE n.nspname = 'public'
                    AND c.relname IN ('products', 'invoices')
                    AND c.relkind IN ('r', 'p')
                    AND c.relrowsecurity) <> 2 THEN 'false'
            ELSE 'true' END AS inspection_is_safe
FROM pg_roles AS r
WHERE r.rolname = current_user
\gset

\if :inspection_is_safe
\echo 'RLS guard passed. Counts below are limited to rows visible to this role.'
\else
\echo 'REFUSED: session is missing authenticated context, RLS is disabled, or the role can bypass RLS.'
ROLLBACK;
\quit 3
\endif

\echo 'Foreign keys involving public.products (both inbound and outbound)'
SELECT child_ns.nspname AS referencing_schema,
       child.relname AS referencing_table,
       con.conname AS constraint_name,
       parent_ns.nspname AS referenced_schema,
       parent.relname AS referenced_table,
       pg_get_constraintdef(con.oid, true) AS definition
FROM pg_constraint AS con
JOIN pg_class AS child ON child.oid = con.conrelid
JOIN pg_namespace AS child_ns ON child_ns.oid = child.relnamespace
JOIN pg_class AS parent ON parent.oid = con.confrelid
JOIN pg_namespace AS parent_ns ON parent_ns.oid = parent.relnamespace
WHERE con.contype = 'f'
  AND (con.conrelid = to_regclass('public.products')
       OR con.confrelid = to_regclass('public.products'))
ORDER BY child_ns.nspname, child.relname, con.conname;

\echo 'RLS state for products and invoices'
SELECT n.nspname AS schema_name,
       c.relname AS table_name,
       c.relrowsecurity AS rls_enabled,
       c.relforcerowsecurity AS force_rls,
       pg_get_userbyid(c.relowner) AS table_owner
FROM pg_class AS c
JOIN pg_namespace AS n ON n.oid = c.relnamespace
WHERE n.nspname = 'public'
  AND c.relname IN ('products', 'invoices')
ORDER BY c.relname;

\echo 'RLS policies for products and invoices (literal values withheld)'
SELECT schemaname,
       tablename,
       policyname,
       permissive,
       roles,
       cmd,
       CASE WHEN qual IS NULL THEN NULL ELSE '[USING expression present; literal values withheld]' END AS using_expression,
       CASE WHEN with_check IS NULL THEN NULL ELSE '[WITH CHECK expression present; literal values withheld]' END AS check_expression
FROM pg_policies
WHERE schemaname = 'public'
  AND tablename IN ('products', 'invoices')
ORDER BY tablename, policyname;

\echo 'Visible row and invoice-item counts (no invoice contents are output)'
SELECT count(*) AS visible_products FROM public.products;
SELECT count(*) AS visible_invoices FROM public.invoices;
SELECT COALESCE(sum(CASE WHEN jsonb_typeof(items) = 'array'
                         THEN jsonb_array_length(items) ELSE 0 END), 0) AS visible_invoice_items
FROM public.invoices;

ROLLBACK;
\echo 'Read-only transaction rolled back; no database changes were made.'
'@

$tempSql = Join-Path ([System.IO.Path]::GetTempPath()) ("supabase-readonly-inspect-" + [guid]::NewGuid().ToString('N') + '.sql')
$oldSslMode = $env:PGSSLMODE
$oldSslRootCert = $env:PGSSLROOTCERT
$oldPassword = $env:PGPASSWORD

try {
  [System.IO.File]::WriteAllText($tempSql, $sql, [System.Text.UTF8Encoding]::new($false))
  $env:PGSSLMODE = 'verify-full'
  $env:PGSSLROOTCERT = $rootCertificate
  Remove-Item Env:PGPASSWORD -ErrorAction SilentlyContinue

  & $psqlCommand.Source --no-psqlrc --set=ON_ERROR_STOP=1 --password --dbname $connectionUri --file $tempSql
  if ($LASTEXITCODE -ne 0) {
    throw "Read-only inspection stopped (psql exit code $LASTEXITCODE). No database changes were made."
  }
}
finally {
  Remove-Item -LiteralPath $tempSql -Force -ErrorAction SilentlyContinue
  if ($null -eq $oldSslMode) { Remove-Item Env:PGSSLMODE -ErrorAction SilentlyContinue } else { $env:PGSSLMODE = $oldSslMode }
  if ($null -eq $oldSslRootCert) { Remove-Item Env:PGSSLROOTCERT -ErrorAction SilentlyContinue } else { $env:PGSSLROOTCERT = $oldSslRootCert }
  if ($null -eq $oldPassword) { Remove-Item Env:PGPASSWORD -ErrorAction SilentlyContinue } else { $env:PGPASSWORD = $oldPassword }
}
