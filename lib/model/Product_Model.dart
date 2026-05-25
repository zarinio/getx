class ProductModel {
  final String? id;
  final String? ProductName;
  final int? ProductCode;
  final int? Qty;
  final int? UnitPrice;
  final int? TotalPrice;

  ProductModel({
   required this.id,
   required this.ProductName,
   required this.ProductCode,
   required this.Qty,
   required this.UnitPrice,
   required this.TotalPrice,
});

  factory ProductModel.fromJson(Map<String,dynamic>json)
  {
    return ProductModel(
        id: json['id'],
        ProductName: json['ProductName'] ,
        ProductCode: json['ProductCode'],
        Qty: json['Qty'],
        UnitPrice: json['UnitPrice'],
        TotalPrice: json['TotalPrice']

    );
  }


}