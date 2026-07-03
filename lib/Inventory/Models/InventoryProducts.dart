class InventoryProducts {
  String? status;
  String? message;
  List<InventoryData>? data;

  InventoryProducts({this.status, this.message, this.data});

  InventoryProducts.fromJson(Map<String, dynamic> json) {
    status = json['status'];
    message = json['message'];
    if (json['data'] != null) {
      data = <InventoryData>[];
      json['data'].forEach((v) {
        data!.add(new InventoryData.fromJson(v));
      });
    }
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = new Map<String, dynamic>();
    data['status'] = this.status;
    data['message'] = this.message;
    if (this.data != null) {
      data['data'] = this.data!.map((v) => v.toJson()).toList();
    }
    return data;
  }
}

class InventoryData {
  int? resStatus;
  String? resMessage;
  int? productId;
  String? productName;
  int? categoryId;
  String? categoryName;
  int? uomId;
  String? uomName;
  String? quantity;
  String? lowStockQty;
  String? price;
  String? imageExt;
  String? description;
  String? status;
  String? barCode;
  String? productCode;
  int? accountId;
  int? purchaseAccountId;
  int? saleAccountId;
  String? websiteChk;
  int? createdBy;
  String? createdAt;
  int? updatedBy;
  String? updatedAt;
  String? imageUrl;

  InventoryData(
      {this.resStatus,
        this.resMessage,
        this.productId,
        this.productName,
        this.categoryId,
        this.categoryName,
        this.uomId,
        this.uomName,
        this.quantity,
        this.lowStockQty,
        this.price,
        this.imageExt,
        this.description,
        this.status,
        this.barCode,
        this.productCode,
        this.accountId,
        this.purchaseAccountId,
        this.saleAccountId,
        this.websiteChk,
        this.createdBy,
        this.createdAt,
        this.updatedBy,
        this.updatedAt,
        this.imageUrl});

  InventoryData.fromJson(Map<String, dynamic> json) {
    resStatus = json['res_status'];
    resMessage = json['res_message'];
    productId = json['product_id'];
    productName = json['product_name'];
    categoryId = json['category_id'];
    categoryName = json['category_name'];
    uomId = json['uom_id'];
    uomName = json['uom_name'];
    quantity = json['quantity'];
    lowStockQty = json['low_stock_qty'];
    price = json['price'];
    imageExt = json['image_ext'];
    description = json['description'];
    status = json['status'];
    barCode = json['bar_code'];
    productCode = json['product_code'];
    accountId = json['account_id'];
    purchaseAccountId = json['purchase_account_id'];
    saleAccountId = json['sale_account_id'];
    websiteChk = json['website_chk'];
    createdBy = json['created_by'];
    createdAt = json['created_at'];
    updatedBy = json['updated_by'];
    updatedAt = json['updated_at'];
    imageUrl = json['image_url'];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = new Map<String, dynamic>();
    data['res_status'] = this.resStatus;
    data['res_message'] = this.resMessage;
    data['product_id'] = this.productId;
    data['product_name'] = this.productName;
    data['category_id'] = this.categoryId;
    data['category_name'] = this.categoryName;
    data['uom_id'] = this.uomId;
    data['uom_name'] = this.uomName;
    data['quantity'] = this.quantity;
    data['low_stock_qty'] = this.lowStockQty;
    data['price'] = this.price;
    data['image_ext'] = this.imageExt;
    data['description'] = this.description;
    data['status'] = this.status;
    data['bar_code'] = this.barCode;
    data['product_code'] = this.productCode;
    data['account_id'] = this.accountId;
    data['purchase_account_id'] = this.purchaseAccountId;
    data['sale_account_id'] = this.saleAccountId;
    data['website_chk'] = this.websiteChk;
    data['created_by'] = this.createdBy;
    data['created_at'] = this.createdAt;
    data['updated_by'] = this.updatedBy;
    data['updated_at'] = this.updatedAt;
    data['image_url'] = this.imageUrl;
    return data;
  }
}
