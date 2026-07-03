// ─── Data Models ────────────────────────────────────────────────────────────
class SalesInvoice {
  final String invoiceNo;
  final String customer;
  final int amount;
  final String invoicedate;

   SalesInvoice({
    required this.invoiceNo,
    required this.customer,
    required this.amount,
    required this.invoicedate,
  });
}