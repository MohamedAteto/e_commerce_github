class ProductModel {
  final int id;
  final String name;
  final num price;
  final String imageUrl;
  final String description;

  new({
    required this.id,
    required this.name,
    required this.price,
    required this.imageUrl,
    required this.description,
  });
}

class ListProductModel {
  final String message;
  final bool status;
  final List<ProductModel> prodcuts;

  ListProductModel({
    required this.message,
    required this.status,
    required this.prodcuts,
  });

  factory ListProductModel.fromJson(Map<String, dynamic> json) {
    final temp = json["data"]
        .map<ProductModel>(
          (item) => ProductModel(
            id: item["id"],
            name: item["name"],
            price: item["price"],
            imageUrl: item["image"],
            description: item["description"],
          ),
        )
        .toList();

    return ListProductModel(
      message: json["message"],
      status: json["status"],
      prodcuts: temp,
    );
  }
}
