class CartModel {
  final int id;
  final int productId;
  final String productName;
  final num price;
  final String image;
  final int quantity;

  CartModel({
    required this.id,
    required this.productId,
    required this.productName,
    required this.price,
    required this.image,
    required this.quantity,
  });
}

class ListCarts {
  final List<CartModel> listCarts;

  ListCarts({required this.listCarts});

  factory ListCarts.fromJson(Map<String, dynamic> json) {
    final temp = json["data"]
        .map<CartModel>(
          (cartItem) => CartModel(
            id: cartItem['id'],
            productId: cartItem['productId'],
            productName: cartItem['productName'],
            price: cartItem['price'],
            image: cartItem['image'],
            quantity: cartItem['quantity'],
          ),
        )
        .toList();
    return ListCarts(listCarts: temp);
  }
}
