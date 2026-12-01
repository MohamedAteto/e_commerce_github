import 'package:e_commerce_app/models/cart_model.dart';
import 'package:e_commerce_app/providers/cart_provider.dart';
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

class CartItem extends StatelessWidget {
  final CartModel cart;

  CartItem({super.key, required this.cart});

  @override
  Widget build(BuildContext context) {
    final providerObject = context.read<CartProvider>();
    return Card(
      elevation: 20,
      child: ListTile(
        leading: Image.network(cart.image),

        title: Text(
          cart.productName,
          style: TextStyle(fontSize: 15, color: Colors.black),
        ),
        subtitle: Text(
          cart.price.toString(),
          style: TextStyle(fontSize: 10, color: Colors.blue),
        ),

        trailing: Row(
          mainAxisAlignment: .spaceBetween,
          children: [
            Container(
              decoration: BoxDecoration(
                color: Colors.grey.shade100,
                borderRadius: BorderRadius.circular(12),
              ),
              child: Row(
                mainAxisSize: MainAxisSize.min,
                children: [
                  IconButton(
                    visualDensity: VisualDensity.compact,
                    constraints: const BoxConstraints.tightFor(
                      width: 32,
                      height: 34,
                    ),
                    onPressed: () {
                      if (cart.quantity > 1) {
                        providerObject.updateCartProvider(
                          cartItemId: cart.id,
                          quantity: cart.quantity - 1,
                        );
                      }
                    },
                    icon: Icon(Icons.remove, size: 16),
                  ),
                  Text(
                    "${cart.quantity}",
                    style: const TextStyle(
                      fontWeight: FontWeight.bold,
                      fontSize: 14,
                    ),
                  ),
                  IconButton(
                    visualDensity: VisualDensity.compact,
                    constraints: const BoxConstraints.tightFor(
                      width: 32,
                      height: 34,
                    ),
                    onPressed: () {
                      providerObject.updateCartProvider(
                        cartItemId: cart.id,
                        quantity: cart.quantity + 1,
                      );
                    },
                    icon: const Icon(Icons.add, size: 16),
                  ),
                ],
              ),
            ),
            SizedBox(width: 4),
            IconButton(
              visualDensity: VisualDensity.compact,
              constraints: const BoxConstraints.tightFor(width: 34, height: 34),
              onPressed: () {
                providerObject.deleteCartProvider(cart.id);
              },
              icon: const Icon(
                Icons.delete_outline,
                color: Colors.red,
                size: 20,
              ),
            ),
          ],
        ),
      ),
    );
  }
}
