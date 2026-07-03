class CategoryProducts {
  String? status;
  String? message;
  List<CategoryData>? data;

  CategoryProducts({this.status, this.message, this.data});

  CategoryProducts.fromJson(Map<String, dynamic> json) {
    status = json['status'];
    message = json['message'];
    if (json['data'] != null) {
      data = <CategoryData>[];
      json['data'].forEach((v) {
        data!.add(new CategoryData.fromJson(v));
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

class CategoryData {
  int? resStatus;
  String? resMessage;
  int? categoryId;
  String? categoryName;
  String? description;
  int? accountId;
  int? moduleId;
  String? imageExt;
  String? createdDate;
  String? updatedDate;
  String? imageUrl;

  CategoryData(
      {this.resStatus,
        this.resMessage,
        this.categoryId,
        this.categoryName,
        this.description,
        this.accountId,
        this.moduleId,
        this.imageExt,
        this.createdDate,
        this.updatedDate,
        this.imageUrl});

  CategoryData.fromJson(Map<String, dynamic> json) {
    resStatus = json['res_status'];
    resMessage = json['res_message'];
    categoryId = json['category_id'];
    categoryName = json['category_name'];
    description = json['description'];
    accountId = json['account_id'];
    moduleId = json['module_id'];
    imageExt = json['image_ext'];
    createdDate = json['created_date'];
    updatedDate = json['updated_date'];
    imageUrl = json['image_url'];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = new Map<String, dynamic>();
    data['res_status'] = this.resStatus;
    data['res_message'] = this.resMessage;
    data['category_id'] = this.categoryId;
    data['category_name'] = this.categoryName;
    data['description'] = this.description;
    data['account_id'] = this.accountId;
    data['module_id'] = this.moduleId;
    data['image_ext'] = this.imageExt;
    data['created_date'] = this.createdDate;
    data['updated_date'] = this.updatedDate;
    data['image_url'] = this.imageUrl;
    return data;
  }
}
