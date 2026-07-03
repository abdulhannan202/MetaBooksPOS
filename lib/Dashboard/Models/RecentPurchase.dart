class RecentPurchase {
  List<RecentpurchaseData>? data;

  RecentPurchase({this.data});

  RecentPurchase.fromJson(Map<String, dynamic> json) {
    if (json['data'] != null) {
      data = <RecentpurchaseData>[];
      json['data'].forEach((v) {
        data!.add(new RecentpurchaseData.fromJson(v));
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

class RecentpurchaseData {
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

  RecentpurchaseData(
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
        this.moduleId});

  RecentpurchaseData.fromJson(Map<String, dynamic> json) {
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
    return data;
  }
}
