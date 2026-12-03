"use client";

import Link from "next/link";
import { useEffect, useMemo, useState } from "react";
import { toast } from "sonner";
import { ArrowRight, Plus, Trash2 } from "lucide-react";
import { getSupabaseBrowserClient } from "@/lib/supabase-browser";
import { adjustCategory, deleteProduct, fetchProducts, saleUnitLabel, saveProduct, type Product, type SaleUnit } from "@/lib/products";

export default function PricesPage() {
  const [selectedIds, setSelectedIds] = useState<string[]>([]);
  const [deleteIds, setDeleteIds] = useState<string[]>([]);
  const [deletePassword, setDeletePassword] = useState("");
  const [deleteError, setDeleteError] = useState("");
  const [deleting, setDeleting] = useState(false);
  const [rows, setRows] = useState<Product[]>([]);
  const [search, setSearch] = useState("");
  const [category, setCategory] = useState("الكل");
  const [busy, setBusy] = useState(false);
  const [newRow, setNewRow] = useState(false);
  const [name, setName] = useState("");
  const [group, setGroup] = useState("");
  const [price, setPrice] = useState("");
  const [saleUnit, setSaleUnit] = useState<SaleUnit>("roll");
  const [percent, setPercent] = useState("");

  const categories = useMemo(() => Array.from(new Set(rows.map((product) => product.category))), [rows]);
  const refresh = async () => {
    try {
      setRows(await fetchProducts());
    } catch (error) {
      toast.error(`Could not load products from Supabase: ${error instanceof Error ? error.message : "Unknown error"}`);
    }
  };

  useEffect(() => { void refresh(); }, []);
  useEffect(() => { if (!group && categories.length) setGroup(categories[0]); }, [categories, group]);

  const filtered = useMemo(() => rows.filter((product) =>
    (category === "الكل" || product.category === category)
      && product.name.toLocaleLowerCase().includes(search.toLocaleLowerCase())), [rows, category, search]);

  const save = async (product: Product) => {
    try {
      await saveProduct(product);
      toast.success("تم حفظ المنتج");
      await refresh();
    } catch {
      toast.error("تعذر حفظ المنتج");
    }
  };

  const add = async () => {
    if (!name.trim() || !price || !group) return;
    try {
      await saveProduct({ name: name.trim(), category: group, price: Number(price), saleUnit });
      setNewRow(false);
      setName("");
      setPrice("");
      setSaleUnit("roll");
      toast.success("تمت إضافة الصنف");
      await refresh();
    } catch {
      toast.error("تعذرت إضافة الصنف");
    }
  };

  const askDelete = (ids: string[]) => { setDeleteIds(ids); setDeletePassword(""); setDeleteError(""); };
  const confirmDelete = async () => {
    if (!deletePassword.trim()) { setDeleteError("أدخل كلمة مرور حسابك لتأكيد الحذف."); return; }
    setDeleting(true);
    try {
      const supabase = getSupabaseBrowserClient();
      const { data: { user }, error: userError } = await supabase.auth.getUser();
      if (userError || !user?.email) { setDeleteError("تعذر التحقق من الحساب. سجّل الدخول مجدداً."); return; }
      const { error: authError } = await supabase.auth.signInWithPassword({ email: user.email, password: deletePassword });
      if (authError) { setDeleteError("كلمة المرور غير صحيحة."); return; }
      const results = await Promise.all(deleteIds.map(async (id) => {
        try { await deleteProduct(id); return { id, error: null as string | null }; }
        catch (error) { return { id, error: error instanceof Error ? error.message : String(error) }; }
      }));
      const deleted = results.filter((result) => !result.error).map((result) => result.id);
      setRows((current) => current.filter((product) => !deleted.includes(product.id)));
      setSelectedIds((current) => current.filter((id) => !deleted.includes(id)));
      const failed = results.find((result) => result.error);
      if (failed) {
        setDeleteIds(results.filter((result) => result.error).map((result) => result.id));
        setDeleteError("تعذر حذف بعض الأصناف. حاول مرة أخرى.");
        toast.error("تعذر حذف بعض الأصناف");
        return;
      }
      toast.success(deleted.length > 1 ? `تم حذف ${deleted.length} أصناف` : "تم حذف الصنف");
      setDeleteIds([]);
      setDeletePassword("");
    } catch {
      setDeleteError("تعذر إكمال الحذف. حاول مرة أخرى.");
    } finally {
      setDeleting(false);
    }
  };

  const bulk = async () => {
    const value = Number(percent);
    if (!category || category === "الكل" || !Number.isFinite(value)) return;
    setBusy(true);
    try {
      await adjustCategory(category, value);
      toast.success("تم تحديث أسعار القسم");
      setPercent("");
      await refresh();
    } catch {
      toast.error("تعذر تحديث الأسعار");
    } finally {
      setBusy(false);
    }
  };

  return <main className="shell" dir="rtl">
    <header className="topbar"><Link href="/" className="secondary"><ArrowRight size={16}/> الفواتير</Link><h1>قائمة الأسعار</h1><span>United</span></header>
    <section className="panel" style={{ marginTop: 24, padding: 22 }}>
      <div className="panel-head"><div><h2>إدارة أسعار المنتجات</h2><p>{rows.length} صنف • الأسعار بالجنيه المصري</p></div><input className="text-input" style={{ maxWidth: 300 }} placeholder="بحث باسم الصنف" value={search} onChange={(event) => setSearch(event.target.value)}/></div>
      <div className="date-filter">
        <label>القسم <select value={category} onChange={(event) => setCategory(event.target.value)}><option>الكل</option>{categories.map((value) => <option key={value}>{value}</option>)}</select></label>
        <button className="primary" onClick={() => setNewRow((value) => !value)}><Plus size={16}/> إضافة صنف</button>
        {category !== "الكل" && <><input className="text-input" style={{ width: 130 }} type="number" step="0.1" placeholder="نسبة %" value={percent} onChange={(event) => setPercent(event.target.value)}/><button className="secondary" disabled={busy} onClick={() => void bulk()}>تعديل أسعار القسم ±%</button></>}
      </div>
      {newRow && <div className="date-filter">
        <input className="text-input" placeholder="اسم الصنف" value={name} onChange={(event) => setName(event.target.value)}/>
        <select value={group} onChange={(event) => setGroup(event.target.value)}>{categories.map((value) => <option key={value}>{value}</option>)}</select>
        <select aria-label="وحدة البيع" value={saleUnit} onChange={(event) => setSaleUnit(event.target.value as SaleUnit)}><option value="meter">متر</option><option value="roll">لفة</option></select>
        <input className="text-input" type="number" step="0.01" placeholder="السعر لكل وحدة" value={price} onChange={(event) => setPrice(event.target.value)}/>
        <button className="primary" onClick={() => void add()}>إضافة</button>
      </div>}
      {selectedIds.length > 0 && <div className="date-filter"><strong>{selectedIds.length} صنف محدد</strong><button className="danger-button" type="button" onClick={() => askDelete(selectedIds)}>حذف المحدد</button><button className="secondary" type="button" onClick={() => setSelectedIds([])}>إلغاء التحديد</button></div>}
      <div className="table-wrap"><table>
        <thead><tr>
          <th><input type="checkbox" aria-label="تحديد كل الأصناف الظاهرة" checked={filtered.length > 0 && filtered.every((product) => selectedIds.includes(product.id))} onChange={(event) => setSelectedIds((current) => event.target.checked ? Array.from(new Set([...current, ...filtered.map((product) => product.id)])) : current.filter((id) => !filtered.some((product) => product.id === id)))}/></th>
          <th>الصنف</th><th>القسم</th><th>وحدة البيع</th><th>السعر</th><th>آخر تحديث</th><th>حفظ / حذف</th>
        </tr></thead>
        <tbody>{filtered.map((product) => <tr key={product.id}>
          <td><input type="checkbox" aria-label={`تحديد ${product.name}`} checked={selectedIds.includes(product.id)} onChange={(event) => setSelectedIds((current) => event.target.checked ? [...current, product.id] : current.filter((id) => id !== product.id))}/></td>
          <td><input className="text-input" defaultValue={product.name} onBlur={(event) => { if (event.target.value !== product.name) void save({ ...product, name: event.target.value }); }}/></td>
          <td>{product.category}</td>
          <td><select aria-label={`وحدة بيع ${product.name}`} defaultValue={product.saleUnit} onBlur={(event) => { if (event.target.value !== product.saleUnit) void save({ ...product, saleUnit: event.target.value as SaleUnit }); }}><option value="meter">متر</option><option value="roll">لفة</option></select></td>
          <td><div style={{ display: "flex", alignItems: "center", gap: 8 }}><input className="text-input" type="number" step="0.01" defaultValue={product.price} style={{ minWidth: 0, flex: 1 }} onBlur={(event) => { if (Number(event.target.value) !== product.price) void save({ ...product, price: Number(event.target.value) }); }}/><span style={{ whiteSpace: "nowrap", fontSize: 12 }}>ج.م / {saleUnitLabel(product.saleUnit)}</span></div></td>
          <td>{product.updatedAt ? new Date(product.updatedAt).toLocaleDateString("ar-EG") : "—"}</td>
          <td><button className="icon-btn" title="حذف" onClick={() => askDelete([product.id])}><Trash2 size={16}/></button></td>
        </tr>)}</tbody>
      </table>{!filtered.length && <p className="empty">لا توجد أصناف مطابقة.</p>}</div>
    </section>
    {deleteIds.length > 0 && <div className="overlay" onMouseDown={(event) => { if (event.target === event.currentTarget && !deleting) setDeleteIds([]); }}><section className="modal confirm-modal" role="alertdialog" aria-modal="true" aria-labelledby="product-delete-title">
      <div className="modal-head"><h2 id="product-delete-title">تأكيد حذف الأصناف</h2><button className="close" type="button" disabled={deleting} onClick={() => setDeleteIds([])}>×</button></div>
      <form onSubmit={(event) => { event.preventDefault(); void confirmDelete(); }}><div className="modal-body"><p>سيتم حذف {deleteIds.length} صنف. أدخل كلمة مرور حسابك للمتابعة.</p><label className="field-label" htmlFor="product-delete-password">كلمة مرور البريد الإلكتروني</label><input id="product-delete-password" className="text-input" type="password" autoComplete="current-password" autoFocus value={deletePassword} onChange={(event) => { setDeletePassword(event.target.value); setDeleteError(""); }}/>{deleteError && <p className="error" role="alert">{deleteError}</p>}</div>
        <div className="modal-foot"><button className="danger-button" type="submit" disabled={deleting}>{deleting ? "جارٍ الحذف..." : "تأكيد الحذف"}</button><button className="secondary" type="button" disabled={deleting} onClick={() => setDeleteIds([])}>إلغاء</button></div></form>
    </section></div>}
  </main>;
}
