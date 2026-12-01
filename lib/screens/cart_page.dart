import 'package:e_commerce_app/providers/cart_provider.dart';
import 'package:e_commerce_app/widgets/cart_item.dart';
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

class CartPage extends StatefulWidget {
  const CartPage({super.key});

  @override
  State<CartPage> createState() => _CartPageState();
}

class _CartPageState extends State<CartPage> {
  @override
  void initState() {
    super.initState();
    WidgetsBinding.instance.addPostFrameCallback((_) {
      context.read<CartProvider>().getCartProvider();
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text(
          "Your Cart",
          style: TextStyle(fontSize: 30, color: Colors.white),
        ),
        centerTitle: true,
        backgroundColor: Colors.blueAccent,
      ),
      body: Consumer<CartProvider>(
        builder: (context, value, child) {
          final data = value.cartModel?.listCarts;

          if (data == null) {
            return const Center(child: CircularProgressIndicator());
          }

          if (data.isEmpty) {
            return const Center(child: Text("Your cart is empty"));
          }

          return ListView.builder(
            itemCount: data.length,
            itemBuilder: (context, index) => CartItem(cart: data[index]),
          );
        },
      ),
    );
  }
}

// import 'package:e_commerce_app/providers/cart_provider.dart';
// import 'package:e_commerce_app/widgets/cart_item.dart';
// import 'package:flutter/material.dart';
// import 'package:provider/provider.dart';

// class CartPage extends StatelessWidget {
//   const new({super.key});

//   @override
//   Widget build(BuildContext context) {
//     var ProviderObjct = context.read<CartProvider>();
//     return Scaffold(
//       appBar: AppBar(
//         title: Text(
//           "Your Cart",
//           style: TextStyle(fontSize: 30, color: Colors.white),
//         ),
//         centerTitle: true,
//         backgroundColor: Colors.blueAccent,
//       ),
//       body: Consumer<CartProvider>(
//         builder: (context, value, child) {
//           final data = value.cartModel?.listCarts;

//           if (data == null) {
//             ProviderObjct.getCartProvider();
//             return Center(child: CircularProgressIndicator());
//           } else {
//             return ListView.builder(
//               itemCount: data.length,
//               itemBuilder: (context, index) => CartItem(cart: data[index]),
//             );
//           }
//         },
//       ),
//     );
//   }
// }
