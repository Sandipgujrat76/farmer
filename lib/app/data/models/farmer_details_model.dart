class FarmerDetailsProductModel{
  final String productId;
  final String productName;
  final String grade;
  final double quantity;
  final double price;
  final String currency;
  final double pricePerMT;
  final double totalPrice;
  final String productSpecifications;

  FarmerDetailsProductModel({
    required this.productId,
    required this.productName,
    required this.grade,
    required this.quantity,
    required this.price,
    required this.currency,
    required this.pricePerMT,
    required this.totalPrice,
    required this.productSpecifications,
  });

  factory FarmerDetailsProductModel.fromJson(Map<String, dynamic> json) {
    return FarmerDetailsProductModel(
      productId: json['ProductID'] ?? '',
      productName: json['ProductName'] ?? '',
      grade: json['Grade'] ?? '',
      quantity: (json['Quantity'] ?? 0).toDouble(),
      price: (json['Price'] ?? 0).toDouble(),
      currency: json['Currency'] ?? '',
      pricePerMT: (json['PricePerMT'] ?? 0).toDouble(),
      totalPrice: (json['TotalPrice'] ?? 0).toDouble(),
      productSpecifications: json['productSpecifications'] ?? '',
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'ProductID': productId,
      'ProductName': productName,
      'Grade': grade,
      'Quantity': quantity,
      'Price': price,
      'Currency': currency,
      'PricePerMT': pricePerMT,
      'TotalPrice': totalPrice,
      'productSpecifications': productSpecifications,
    };
  }
}