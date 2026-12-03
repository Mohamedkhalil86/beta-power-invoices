type InvoiceDiscountValues = {
  invoiceDiscountPercent?: number;
  invoiceDiscountAmount?: number;
  subtotal?: number;
};

export function getInvoiceDiscountPercent(invoice: InvoiceDiscountValues): number {
  const savedPercent = Number(invoice.invoiceDiscountPercent);
  if (Number.isFinite(savedPercent) && savedPercent > 0) return savedPercent;

  const subtotal = Number(invoice.subtotal);
  const discountAmount = Number(invoice.invoiceDiscountAmount);
  return subtotal > 0 && discountAmount > 0 ? discountAmount / subtotal * 100 : 0;
}
