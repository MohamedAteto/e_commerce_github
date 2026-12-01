import 'package:e_commerce_app/providers/product_provider.dart';
import 'package:e_commerce_app/screens/cart_page.dart';
import 'package:e_commerce_app/widgets/product_item.dart';
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

class HomePage extends StatelessWidget {
  const new({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text("E-Commerce App", style: TextStyle(fontSize: 20)),
        backgroundColor: Colors.blue,
        centerTitle: true,

        actions: [
          IconButton(
            onPressed: () {
              Navigator.push(
                context,
                MaterialPageRoute(builder: (_) => CartPage()),
              );
            },
            icon: const Icon(Icons.shopping_cart, color: Colors.white),
          ),
        ],
      ),

      body: Consumer<ProductProvider>(
        builder: (context, value, child) {
          final data = value.listProductModel?.prodcuts;
          if (data == null) {
            value.getproduts();
            return const Center(child: CircularProgressIndicator());
          }
          return GridView.builder(
            gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
              crossAxisCount: 2,
              crossAxisSpacing: 5,
              mainAxisSpacing: 5,
              childAspectRatio: 0.65,
            ),
            itemBuilder: (context, index) {
              return ProductItem(productModel: data[index]);
            },
          );
        },
      ),
    );
  }
}
