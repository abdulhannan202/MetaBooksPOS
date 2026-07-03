class Accounts_Lov {
  int? accountId;
  String? accountCode;
  String? accountName;

  Accounts_Lov({this.accountId, this.accountCode, this.accountName});

  Accounts_Lov.fromJson(Map<String, dynamic> json) {
    accountId = json['account_id'];
    accountCode = json['account_code'];
    accountName = json['account_name'];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = new Map<String, dynamic>();
    data['account_id'] = this.accountId;
    data['account_code'] = this.accountCode;
    data['account_name'] = this.accountName;
    return data;
  }
}
