import 'package:e_commerce_app/models/product_model.dart';
import 'package:e_commerce_app/services/product_services.dart';
import 'package:flutter/material.dart';

class ProductProvider extends ChangeNotifier {
  ListProductModel? listProductModel;

  Future<void> getproduts() async {
    listProductModel = await ProductServices.getProducts();
    notifyListeners();
  }
}
