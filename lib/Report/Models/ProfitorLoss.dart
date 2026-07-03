class Profitorloss {
  String? entryDate;
  String? itemName;
  String? purchaseWeight;
  String? saleWeight;
  String? purchaseRate;
  String? saleRate;
  String? purchaseAmount;
  String? saleAmount;
  String? profit;
  String? loss;

  Profitorloss(
      {this.entryDate,
        this.itemName,
        this.purchaseWeight,
        this.saleWeight,
        this.purchaseRate,
        this.saleRate,
        this.purchaseAmount,
        this.saleAmount,
        this.profit,
        this.loss});

  Profitorloss.fromJson(Map<String, dynamic> json) {
    entryDate = json['entry_date'];
    itemName = json['item_name'];
    purchaseWeight = json['purchase_weight'];
    saleWeight = json['sale_weight'];
    purchaseRate = json['purchase_rate'];
    saleRate = json['sale_rate'];
    purchaseAmount = json['purchase_amount'];
    saleAmount = json['sale_amount'];
    profit = json['profit'];
    loss = json['loss'];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = new Map<String, dynamic>();
    data['entry_date'] = this.entryDate;
    data['item_name'] = this.itemName;
    data['purchase_weight'] = this.purchaseWeight;
    data['sale_weight'] = this.saleWeight;
    data['purchase_rate'] = this.purchaseRate;
    data['sale_rate'] = this.saleRate;
    data['purchase_amount'] = this.purchaseAmount;
    data['sale_amount'] = this.saleAmount;
    data['profit'] = this.profit;
    data['loss'] = this.loss;
    return data;
  }
}
