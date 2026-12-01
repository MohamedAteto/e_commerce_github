import 'package:e_commerce_app/services/cart_services.dart';
import 'package:flutter/material.dart';

import '../models/cart_model.dart';

class CartProvider extends ChangeNotifier {
  ListCarts? cartModel;

  Future<void> getCartProvider() async {
    cartModel = await CartServices.getCarts();

    notifyListeners();
  }

  Future<void> addToCartProvider({
    required int productId,
    required int quantity,
  }) async {
    await CartServices.AddToCart(productId: productId, quantity: quantity);

    await getCartProvider();
  }

  Future<void> updateCartProvider({
    required int cartItemId,
    required int quantity,
  }) async {
    await CartServices.updateCart(cartItemId: cartItemId, quantity: quantity);

    await getCartProvider();
  }

  Future<void> deleteCartProvider(int cartItemId) async {
    await CartServices.deleteCart(cartItemId);

    await getCartProvider();
  }
}
