class PurchaseInvoices {
  List<Data>? data;

  PurchaseInvoices({this.data});

  PurchaseInvoices.fromJson(Map<String, dynamic> json) {
    if (json['data'] != null) {
      data = <Data>[];
      json['data'].forEach((v) {
        data!.add(new Data.fromJson(v));
      });
    }
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = new Map<String, dynamic>();
    if (this.data != null) {
      data['data'] = this.data!.map((v) => v.toJson()).toList();
    }
    return data;
  }
}

class Data {
  int? poId;
  int? branchId;
  String? branchName;
  int? flockId;
  String? flockName;
  int? vendorId;
  String? vendorName;
  int? warehouseId;
  String? warehouseName;
  Null? vehicleNo;
  String? status;
  String? orderDate;
  String? totalPrice;
  Null? moduleId;
  List<Items>? items;

  Data(
      {this.poId,
        this.branchId,
        this.branchName,
        this.flockId,
        this.flockName,
        this.vendorId,
        this.vendorName,
        this.warehouseId,
        this.warehouseName,
        this.vehicleNo,
        this.status,
        this.orderDate,
        this.totalPrice,
        this.moduleId,
        this.items});

  Data.fromJson(Map<String, dynamic> json) {
    poId = json['po_id'];
    branchId = json['branch_id'];
    branchName = json['branch_name'];
    flockId = json['flock_id'];
    flockName = json['flock_name'];
    vendorId = json['vendor_id'];
    vendorName = json['vendor_name'];
    warehouseId = json['warehouse_id'];
    warehouseName = json['warehouse_name'];
    vehicleNo = json['vehicle_no'];
    status = json['status'];
    orderDate = json['order_date'];
    totalPrice = json['total_price'];
    moduleId = json['module_id'];
    if (json['items'] != null) {
      items = <Items>[];
      json['items'].forEach((v) {
        items!.add(new Items.fromJson(v));
      });
    }
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = new Map<String, dynamic>();
    data['po_id'] = this.poId;
    data['branch_id'] = this.branchId;
    data['branch_name'] = this.branchName;
    data['flock_id'] = this.flockId;
    data['flock_name'] = this.flockName;
    data['vendor_id'] = this.vendorId;
    data['vendor_name'] = this.vendorName;
    data['warehouse_id'] = this.warehouseId;
    data['warehouse_name'] = this.warehouseName;
    data['vehicle_no'] = this.vehicleNo;
    data['status'] = this.status;
    data['order_date'] = this.orderDate;
    data['total_price'] = this.totalPrice;
    data['module_id'] = this.moduleId;
    if (this.items != null) {
      data['items'] = this.items!.map((v) => v.toJson()).toList();
    }
    return data;
  }
}

class Items {
  int? itemId;
  Null? itemName;
  Null? itemCode;
  int? quantity;
  int? unitPrice;
  int? discount;
  int? discountPercentage;
  int? uomId;
  String? uomName;

  Items(
      {this.itemId,
        this.itemName,
        this.itemCode,
        this.quantity,
        this.unitPrice,
        this.discount,
        this.discountPercentage,
        this.uomId,
        this.uomName});

  Items.fromJson(Map<String, dynamic> json) {
    itemId = json['item_id'];
    itemName = json['item_name'];
    itemCode = json['item_code'];
    quantity = json['quantity'];
    unitPrice = json['unit_price'];
    discount = json['discount'];
    discountPercentage = json['discount_percentage'];
    uomId = json['uom_id'];
    uomName = json['uom_name'];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = new Map<String, dynamic>();
    data['item_id'] = this.itemId;
    data['item_name'] = this.itemName;
    data['item_code'] = this.itemCode;
    data['quantity'] = this.quantity;
    data['unit_price'] = this.unitPrice;
    data['discount'] = this.discount;
    data['discount_percentage'] = this.discountPercentage;
    data['uom_id'] = this.uomId;
    data['uom_name'] = this.uomName;
    return data;
  }
}
