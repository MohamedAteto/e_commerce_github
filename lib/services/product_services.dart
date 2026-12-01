import 'package:dio/dio.dart';
import 'package:e_commerce_app/models/product_model.dart';

class ProductServices {
  static Dio dio = Dio();

  static Future<ListProductModel> getProducts() async {
    try {
      final Response response = await dio.get(
        "https://e-shoppingapi.runasp.net/api/products",
      );

      return ListProductModel.fromJson(response.data);
    } on DioException catch (DioExceptionError) {
      throw Exception("Feild with fetching data");
    } catch (AnotherError) {
      throw Exception(AnotherError.toString());
    }
  }
}
