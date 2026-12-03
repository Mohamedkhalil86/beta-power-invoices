-- SELECT-only diagnostics for public.products. Does not execute triggers/functions or write data.
-- Function definitions are shown with SQL string literals/comments redacted. Review the redacted bodies manually.

-- 1) SQL Editor session role, relation owner, RLS state, and current-role capabilities.
SELECT current_user AS sql_editor_current_user,
       session_user AS session_user,
       current_setting('role', true) AS active_role_setting,
       n.nspname AS schema_name,
       c.relname AS table_name,
       owner_role.rolname AS table_owner,
       c.relrowsecurity AS rls_enabled,
       c.relforcerowsecurity AS force_row_level_security,
       owner_role.rolsuper AS owner_is_superuser,
       current_user = owner_role.rolname AS current_role_is_owner,
       pg_has_role(current_user, c.relowner, 'MEMBER') AS current_role_member_of_owner,
       has_table_privilege(current_user, c.oid, 'SELECT') AS current_role_has_select,
       has_table_privilege(current_user, c.oid, 'UPDATE') AS current_role_has_update,
       (current_user = owner_role.rolname OR pg_has_role(current_user, c.relowner, 'MEMBER') OR
        EXISTS (SELECT 1 FROM pg_roles r WHERE r.rolname=current_user AND r.rolsuper)) AS current_role_can_alter_as_owner_or_superuser
FROM pg_class c
JOIN pg_namespace n ON n.oid=c.relnamespace
JOIN pg_roles owner_role ON owner_role.oid=c.relowner
WHERE c.oid=to_regclass('public.products');

-- 2) Every RLS policy on public.products. Single-quoted literals (including IDs/emails) are redacted.
SELECT schemaname, tablename, policyname, permissive, roles, cmd,
       regexp_replace(qual, $literal$'([^']|'')*'$literal$, $$'[REDACTED_LITERAL]'$$, 'g') AS using_expression_redacted,
       regexp_replace(with_check, $literal$'([^']|'')*'$literal$, $$'[REDACTED_LITERAL]'$$, 'g') AS check_expression_redacted
FROM pg_policies
WHERE schemaname='public' AND tablename='products'
ORDER BY policyname;

-- 3) Effective table privileges for the SQL Editor/session roles, table owner, and policy roles.
SELECT r.rolname AS role_name,
       r.rolsuper AS is_superuser,
       r.rolbypassrls AS bypasses_rls,
       r.rolinherit AS inherits_role_privileges,
       c.relowner=(SELECT oid FROM pg_roles WHERE rolname=r.rolname) AS is_table_owner,
       pg_has_role(r.oid,c.relowner,'MEMBER') AS member_of_table_owner_role,
       has_table_privilege(r.rolname,c.oid,'SELECT') AS can_select,
       has_table_privilege(r.rolname,c.oid,'UPDATE') AS can_update,
       (r.rolsuper OR c.relowner=r.oid OR pg_has_role(r.oid,c.relowner,'MEMBER')) AS can_alter_as_owner_or_superuser
FROM pg_roles r
CROSS JOIN pg_class c
WHERE c.oid=to_regclass('public.products')
  AND (r.rolname IN (current_user,session_user,'anon','authenticated','service_role','postgres')
       OR EXISTS (SELECT 1 FROM pg_policies p WHERE p.schemaname='public' AND p.tablename='products' AND r.rolname=ANY(p.roles)))
ORDER BY r.rolname;

-- 4) Explicit ACL entries. ALTER is ownership-based and is reported in query 3, not as a GRANT privilege.
SELECT CASE WHEN acl.grantee=0 THEN 'PUBLIC' ELSE grantee_role.rolname END AS grantee,
       grantor_role.rolname AS grantor,
       acl.privilege_type,
       acl.is_grantable
FROM pg_class c
CROSS JOIN LATERAL aclexplode(COALESCE(c.relacl,acldefault('r',c.relowner))) acl
LEFT JOIN pg_roles grantee_role ON grantee_role.oid=acl.grantee
LEFT JOIN pg_roles grantor_role ON grantor_role.oid=acl.grantor
WHERE c.oid=to_regclass('public.products')
ORDER BY grantee,acl.privilege_type;

-- 5) Every trigger, including internal triggers. This query reads metadata only; it never executes a trigger/function.
-- String literals and comments in definitions are redacted. SECURITY DEFINER and likely DML/dynamic SQL are flagged.
SELECT t.tgname AS trigger_name,
       CASE t.tgenabled WHEN 'O' THEN 'enabled: origin' WHEN 'D' THEN 'disabled'
            WHEN 'R' THEN 'enabled: replica' WHEN 'A' THEN 'enabled: always' ELSE 'unknown' END AS enabled_state,
       t.tgisinternal AS is_internal,
       pn.nspname AS function_schema,
       p.proname AS function_name,
       pg_get_userbyid(p.proowner) AS function_owner,
       p.prosecdef AS security_definer,
       ARRAY(SELECT split_part(setting,'=',1) FROM unnest(COALESCE(p.proconfig,ARRAY[]::text[])) AS config(setting)) AS function_config_keys,
       CASE WHEN pg_get_triggerdef(t.oid,true) ~* '(password|secret|token|api[_ -]?key|authorization|bearer)'
              OR pg_get_triggerdef(t.oid,true) ~ '--|/[*]'
            THEN '[REDACTED: sensitive marker/comment found in trigger definition]'
            ELSE regexp_replace(pg_get_triggerdef(t.oid,true), $literal$'([^']|'')*'$literal$, $$'[REDACTED_LITERAL]'$$, 'g')
       END AS trigger_definition_redacted,
       CASE WHEN pg_get_functiondef(p.oid) ~* '(password|secret|token|api[_ -]?key|authorization|bearer)'
              OR pg_get_functiondef(p.oid) ~ '--|/[*]'
            THEN '[REDACTED: sensitive marker/comment found in function definition]'
            ELSE regexp_replace(pg_get_functiondef(p.oid), $literal$'([^']|'')*'$literal$, $$'[REDACTED_LITERAL]'$$, 'g')
       END AS function_definition_redacted,
       pg_get_functiondef(p.oid) ~* '(^|[^[:alnum:]_])(insert|update|delete|merge|truncate|execute)([^[:alnum:]_]|$)' AS definition_mentions_dml_or_dynamic_sql
FROM pg_trigger t
JOIN pg_proc p ON p.oid=t.tgfoid
JOIN pg_namespace pn ON pn.oid=p.pronamespace
WHERE t.tgrelid=to_regclass('public.products')
ORDER BY t.tgisinternal,t.tgname;

-- 6) Relation dependencies recorded for trigger functions. PL/pgSQL and dynamic SQL dependencies may not be recorded here.
SELECT DISTINCT t.tgname AS trigger_name,
       pn.nspname||'.'||p.proname AS trigger_function,
       rn.nspname AS referenced_schema,
       rc.relname AS referenced_relation,
       d.deptype AS dependency_type
FROM pg_trigger t
JOIN pg_proc p ON p.oid=t.tgfoid
JOIN pg_namespace pn ON pn.oid=p.pronamespace
JOIN pg_depend d ON d.classid='pg_proc'::regclass AND d.objid=p.oid
                 AND d.refclassid='pg_class'::regclass
JOIN pg_class rc ON rc.oid=d.refobjid
JOIN pg_namespace rn ON rn.oid=rc.relnamespace
WHERE t.tgrelid=to_regclass('public.products') AND d.refobjid<>t.tgrelid
ORDER BY t.tgname,rn.nspname,rc.relname;

-- Inspect redacted function bodies for writes/dynamic SQL and inspect any called helper routines separately.
-- Catalog dependency output alone cannot prove the absence of dynamic or nested side effects.
