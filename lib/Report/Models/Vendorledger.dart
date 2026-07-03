class VendorLedger {
  int? branchId;
  String? branchName;
  int? vendorId;
  String? vendorName;
  String? itemName;
  String? category;
  String? rate;
  String? entryDate;
  String? tranNo;
  String? vehicleNo;
  String? quantity;
  String? freight;
  String? discountAmount;
  String? remarks;
  int? modelSequence;
  String? debit;
  String? credit;
  String? runningBalance;

  VendorLedger(
      {this.branchId,
        this.branchName,
        this.vendorId,
        this.vendorName,
        this.itemName,
        this.category,
        this.rate,
        this.entryDate,
        this.tranNo,
        this.vehicleNo,
        this.quantity,
        this.freight,
        this.discountAmount,
        this.remarks,
        this.modelSequence,
        this.debit,
        this.credit,
        this.runningBalance});

  VendorLedger.fromJson(Map<String, dynamic> json) {
    branchId = json['branch_id'];
    branchName = json['branch_name'];
    vendorId = json['vendor_id'];
    vendorName = json['vendor_name'];
    itemName = json['item_name'];
    category = json['category'];
    rate = json['rate'];
    entryDate = json['entry_date'];
    tranNo = json['tran_no'];
    vehicleNo = json['vehicle_no'];
    quantity = json['quantity'];
    freight = json['freight'];
    discountAmount = json['discount_amount'];
    remarks = json['remarks'];
    modelSequence = json['model_sequence'];
    debit = json['debit'];
    credit = json['credit'];
    runningBalance = json['running_balance'];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = new Map<String, dynamic>();
    data['branch_id'] = this.branchId;
    data['branch_name'] = this.branchName;
    data['vendor_id'] = this.vendorId;
    data['vendor_name'] = this.vendorName;
    data['item_name'] = this.itemName;
    data['category'] = this.category;
    data['rate'] = this.rate;
    data['entry_date'] = this.entryDate;
    data['tran_no'] = this.tranNo;
    data['vehicle_no'] = this.vehicleNo;
    data['quantity'] = this.quantity;
    data['freight'] = this.freight;
    data['discount_amount'] = this.discountAmount;
    data['remarks'] = this.remarks;
    data['model_sequence'] = this.modelSequence;
    data['debit'] = this.debit;
    data['credit'] = this.credit;
    data['running_balance'] = this.runningBalance;
    return data;
  }
}
