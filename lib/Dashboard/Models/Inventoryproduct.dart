class InventoryProduct {
  String? status;
  String? message;
  Data? data;

  InventoryProduct({this.status, this.message, this.data});

  InventoryProduct.fromJson(Map<String, dynamic> json) {
    status = json['status'];
    message = json['message'];
    data = json['data'] != null ? new Data.fromJson(json['data']) : null;
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = new Map<String, dynamic>();
    data['status'] = this.status;
    data['message'] = this.message;
    if (this.data != null) {
      data['data'] = this.data!.toJson();
    }
    return data;
  }
}

class Data {
  String? totalProducts;
  String? totalValue;
  String? lowStockAlert;
  String? warehouses;
  String? recentTranscations;
  String? valuationMethod;

  Data(
      {this.totalProducts,
        this.totalValue,
        this.lowStockAlert,
        this.warehouses,
        this.recentTranscations,
        this.valuationMethod});

  Data.fromJson(Map<String, dynamic> json) {
    totalProducts = json['total_products'];
    totalValue = json['total_value'];
    lowStockAlert = json['low_stock_alert'];
    warehouses = json['warehouses'];
    recentTranscations = json['recent_transcations'];
    valuationMethod = json['valuation_method'];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = new Map<String, dynamic>();
    data['total_products'] = this.totalProducts;
    data['total_value'] = this.totalValue;
    data['low_stock_alert'] = this.lowStockAlert;
    data['warehouses'] = this.warehouses;
    data['recent_transcations'] = this.recentTranscations;
    data['valuation_method'] = this.valuationMethod;
    return data;
  }
}
