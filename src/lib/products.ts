import { getSupabaseBrowserClient } from "@/lib/supabase-browser";

export type SaleUnit = "meter" | "roll";
export type Product = { id: string; name: string; category: string; price: number; saleUnit: SaleUnit; updatedAt?: string };
type ProductRow = { id: string; name: string; category: string; price: number | string; sale_unit: string; updated_at: string | null };

export const saleUnitLabel = (saleUnit: SaleUnit): string => saleUnit === "meter" ? "متر" : "لفة";

function fromRow(row: ProductRow): Product {
  if (row.sale_unit !== "meter" && row.sale_unit !== "roll") {
    throw new Error(`Product ${row.id} has an unsupported sale_unit value.`);
  }
  return { id: row.id, name: row.name, category: row.category, price: Number(row.price), saleUnit: row.sale_unit, updatedAt: row.updated_at ?? undefined };
}

function throwIfError(error: { message: string } | null): void {
  if (error) throw new Error(error.message);
}

export async function fetchProducts(): Promise<Product[]> {
  const { data, error } = await getSupabaseBrowserClient()
    .from("products")
    .select("id,name,category,price,sale_unit,updated_at")
    .order("category", { ascending: true })
    .order("name", { ascending: true });
  throwIfError(error);
  return ((data ?? []) as ProductRow[]).map((row: ProductRow) => fromRow(row));
}

export async function saveProduct(product: { id?: string; name: string; category: string; price: number; saleUnit: SaleUnit }): Promise<Product> {
  const name = product.name.trim();
  const category = product.category.trim();
  if (!name || !category || !Number.isFinite(product.price) || (product.saleUnit !== "meter" && product.saleUnit !== "roll")) {
    throw new Error("Product name, category, price, and sale unit are required.");
  }

  const supabase = getSupabaseBrowserClient();
  const values = { name, category, price: product.price, sale_unit: product.saleUnit, updated_at: new Date().toISOString() };
  if (product.id) {
    const { data, error } = await supabase.from("products").update(values).eq("id", product.id)
      .select("id,name,category,price,sale_unit,updated_at").maybeSingle();
    throwIfError(error);
    if (!data) throw new Error("Product was not found or update was not permitted.");
    return fromRow(data as ProductRow);
  }

  const { data, error } = await supabase.from("products").insert(values)
    .select("id,name,category,price,sale_unit,updated_at").single();
  throwIfError(error);
  return fromRow(data as ProductRow);
}

export async function deleteProduct(id: string): Promise<void> {
  const { data, error } = await getSupabaseBrowserClient().from("products").delete().eq("id", id).select("id").maybeSingle();
  throwIfError(error);
  if (!data) throw new Error("Product was not found or deletion was not permitted.");
}

export async function adjustCategory(category: string, percent: number): Promise<void> {
  if (!Number.isFinite(percent)) throw new Error("A valid percentage is required.");
  const supabase = getSupabaseBrowserClient();
  const { data, error } = await supabase.from("products").select("id,name,category,price,sale_unit,updated_at").eq("category", category);
  throwIfError(error);
  if (!data?.length) return;
  const updatedAt = new Date().toISOString();
  const updates = (data as ProductRow[]).map((row) => ({
    id: row.id as string,
    name: row.name as string,
    category: row.category as string,
    price: Math.round(Number(row.price) * (1 + percent / 100) * 100) / 100,
    sale_unit: row.sale_unit,
    updated_at: updatedAt,
  }));
  const { error: updateError } = await supabase.from("products").upsert(updates, { onConflict: "id" });
  throwIfError(updateError);
}
