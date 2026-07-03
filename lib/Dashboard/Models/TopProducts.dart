class TopProduct {
  String? status;
  String? message;
  int? count;
  List<Productdata>? data;

  TopProduct({this.status, this.message, this.count, this.data});

  TopProduct.fromJson(Map<String, dynamic> json) {
    status = json['status'];
    message = json['message'];
    count = json['count'];
    if (json['data'] != null) {
      data = <Productdata>[];
      json['data'].forEach((v) {
        data!.add(new Productdata.fromJson(v));
      });
    }
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = new Map<String, dynamic>();
    data['status'] = this.status;
    data['message'] = this.message;
    data['count'] = this.count;
    if (this.data != null) {
      data['data'] = this.data!.map((v) => v.toJson()).toList();
    }
    return data;
  }
}

class Productdata {
  int? productId;
  String? productName;
  String? totalPurchase;
  String? totalSale;
  String? soldQuantity;
  String? profit;
  String? loss;

  Productdata(
      {this.productId,
        this.productName,
        this.totalPurchase,
        this.totalSale,
        this.soldQuantity,
        this.profit,
        this.loss});

  Productdata.fromJson(Map<String, dynamic> json) {
    productId = json['product_id'];
    productName = json['product_name'];
    totalPurchase = json['total_purchase'];
    totalSale = json['total_sale'];
    soldQuantity = json['sold_quantity'];
    profit = json['profit'];
    loss = json['loss'];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = new Map<String, dynamic>();
    data['product_id'] = this.productId;
    data['product_name'] = this.productName;
    data['total_purchase'] = this.totalPurchase;
    data['total_sale'] = this.totalSale;
    data['sold_quantity'] = this.soldQuantity;
    data['profit'] = this.profit;
    data['loss'] = this.loss;
    return data;
  }
}
