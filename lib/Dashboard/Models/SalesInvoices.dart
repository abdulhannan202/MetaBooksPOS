class SalesInvoices {
  int? salesInvoiceId;
  int? salesInvoiceNo;
  int? customerId;
  String? customerName;
  String? invoiceDate;
  dynamic salesPersonId;
  String? salesPersonName;
  dynamic receivableAccountId;
  String? receivableAccountCode;
  String? paymentTerm;
  dynamic creditLimit;
  String? discount;
  dynamic tax;
  dynamic moduleId;
  dynamic ntn;
  dynamic regNo;
  int? companyId;
  int? branchId;
  String? branchName;
  int? flockId;
  String? flockName;
  dynamic totalQty;
  dynamic totalExclusiveAmount;
  dynamic totalAmount;
  String? status;
  String? remarks;
  String? createdBy;
  String? creationDate;
  dynamic updatedBy;
  String? updatedDate;
  String? vehicleNo;
  // List<Items>? items;

  SalesInvoices(
      {this.salesInvoiceId,
        this.salesInvoiceNo,
        this.customerId,
        this.customerName,
        this.invoiceDate,
        this.salesPersonId,
        this.salesPersonName,
        this.receivableAccountId,
        this.receivableAccountCode,
        this.paymentTerm,
        this.creditLimit,
        this.discount,
        this.tax,
        this.moduleId,
        this.ntn,
        this.regNo,
        this.companyId,
        this.branchId,
        this.branchName,
        this.flockId,
        this.flockName,
        this.totalQty,
        this.totalExclusiveAmount,
        this.totalAmount,
        this.status,
        this.remarks,
        this.createdBy,
        this.creationDate,
        this.updatedBy,
        this.updatedDate,
        this.vehicleNo,
      //  this.items
      });

  SalesInvoices.fromJson(Map<String, dynamic> json) {
    salesInvoiceId = json['sales_invoice_id'];
    salesInvoiceNo = json['sales_invoice_no'];
    customerId = json['customer_id'];
    customerName = json['customer_name'];
    invoiceDate = json['invoice_date'];
    salesPersonId = json['sales_person_id'];
    salesPersonName = json['sales_person_name'];
    receivableAccountId = json['receivable_account_id'];
    receivableAccountCode = json['receivable_account_code'];
    paymentTerm = json['payment_term'];
    creditLimit = json['credit_limit'];
    discount = json['discount'];
    tax = json['tax'];
    moduleId = json['module_id'];
    ntn = json['ntn'];
    regNo = json['reg_no'];
    companyId = json['company_id'];
    branchId = json['branch_id'];
    branchName = json['branch_name'];
    flockId = json['flock_id'];
    flockName = json['flock_name'];
    totalQty = json['total_qty'];
    totalExclusiveAmount = json['total_exclusive_amount'];
    totalAmount = json['total_amount'];
    status = json['status'];
    remarks = json['remarks'];
    createdBy = json['created_by'];
    creationDate = json['creation_date'];
    updatedBy = json['updated_by'];
    updatedDate = json['updated_date'];
    vehicleNo = json['vehicle_no'];
    // if (json['items'] != null) {
    //   items = <Items>[];
    //   json['items'].forEach((v) {
    //     items!.add(new Items.fromJson(v));
    //   });
    // }
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = new Map<String, dynamic>();
    data['sales_invoice_id'] = this.salesInvoiceId;
    data['sales_invoice_no'] = this.salesInvoiceNo;
    data['customer_id'] = this.customerId;
    data['customer_name'] = this.customerName;
    data['invoice_date'] = this.invoiceDate;
    data['sales_person_id'] = this.salesPersonId;
    data['sales_person_name'] = this.salesPersonName;
    data['receivable_account_id'] = this.receivableAccountId;
    data['receivable_account_code'] = this.receivableAccountCode;
    data['payment_term'] = this.paymentTerm;
    data['credit_limit'] = this.creditLimit;
    data['discount'] = this.discount;
    data['tax'] = this.tax;
    data['module_id'] = this.moduleId;
    data['ntn'] = this.ntn;
    data['reg_no'] = this.regNo;
    data['company_id'] = this.companyId;
    data['branch_id'] = this.branchId;
    data['branch_name'] = this.branchName;
    data['flock_id'] = this.flockId;
    data['flock_name'] = this.flockName;
    data['total_qty'] = this.totalQty;
    data['total_exclusive_amount'] = this.totalExclusiveAmount;
    data['total_amount'] = this.totalAmount;
    data['status'] = this.status;
    data['remarks'] = this.remarks;
    data['created_by'] = this.createdBy;
    data['creation_date'] = this.creationDate;
    data['updated_by'] = this.updatedBy;
    data['updated_date'] = this.updatedDate;
    data['vehicle_no'] = this.vehicleNo;
    // if (this.items != null) {
    //   data['items'] = this.items!.map((v) => v.toJson()).toList();
    // }
    return data;
  }
}

// class Items {
//   int? itemId;
//   String? itemName;
//   int? quantity;
//   int? unitPrice;
//   int? discountPercentage;
//   int? discountAmount;
//   int? extraDiscount;
//   int? tax;
//   Null? uom;
//   int? exclusiveAmount;
//   int? totalAmount;
//
//   Items(
//       {this.itemId,
//         this.itemName,
//         this.quantity,
//         this.unitPrice,
//         this.discountPercentage,
//         this.discountAmount,
//         this.extraDiscount,
//         this.tax,
//         this.uom,
//         this.exclusiveAmount,
//         this.totalAmount});
//
//   Items.fromJson(Map<String, dynamic> json) {
//     itemId = json['item_id'];
//     itemName = json['item_name'];
//     quantity = json['quantity'];
//     unitPrice = json['unit_price'];
//     discountPercentage = json['discount_percentage'];
//     discountAmount = json['discount_amount'];
//     extraDiscount = json['extra_discount'];
//     tax = json['tax'];
//     uom = json['uom'];
//     exclusiveAmount = json['exclusive_amount'];
//     totalAmount = json['total_amount'];
//   }
//
//   Map<String, dynamic> toJson() {
//     final Map<String, dynamic> data = new Map<String, dynamic>();
//     data['item_id'] = this.itemId;
//     data['item_name'] = this.itemName;
//     data['quantity'] = this.quantity;
//     data['unit_price'] = this.unitPrice;
//     data['discount_percentage'] = this.discountPercentage;
//     data['discount_amount'] = this.discountAmount;
//     data['extra_discount'] = this.extraDiscount;
//     data['tax'] = this.tax;
//     data['uom'] = this.uom;
//     data['exclusive_amount'] = this.exclusiveAmount;
//     data['total_amount'] = this.totalAmount;
//     return data;
//   }
// }
