import 'package:dio/dio.dart';
import 'package:e_commerce_app/models/cart_model.dart';
import 'package:shared_preferences/shared_preferences.dart';

class CartServices {
  static Dio dio = Dio();
  static const String baseUrl = "https://e-shoppingapi.runasp.net/api";

  static Future<ListCarts> getCarts() async {
    try {
      SharedPreferences pref = await SharedPreferences.getInstance();
      String? token = pref.getString("token");

      final Response response = await dio.get(
        "$baseUrl/Cart",
        options: Options(headers: {"Authorization": "Bearer $token"}),
      );

      return ListCarts.fromJson(response.data);
    } on DioException catch (DioExceptionError) {
      throw Exception("feild with fetchig data");
    } catch (anotherError) {
      throw Exception(anotherError.toString());
    }
  }

  static Future<void> AddToCart({
    required int productId,
    required num quantity,
  }) async {
    try {
      SharedPreferences pref = await SharedPreferences.getInstance();
      String? token = pref.getString("token");

      final Response response = await dio.post(
        "$baseUrl/Cart",
        data: {"productId": productId, "quantity": quantity},
        options: Options(headers: {"Authrization": "Bearer $token"}),
      );
    } on DioException catch (DioExceptionError) {
      throw Exception("Field to add this product please try again");
    } catch (anotherError) {
      throw Exception(anotherError.toString());
    }
  }

  static Future<void> updateCart({
    required int cartItemId,
    required int quantity,
  }) async {
    try {
      SharedPreferences prefs = await SharedPreferences.getInstance();

      String? token = prefs.getString("token");

      await dio.put(
        "$baseUrl/Cart/$cartItemId",
        data: {"quantity": quantity},
        options: Options(headers: {"Authorization": "Bearer $token"}),
      );
    } on DioException catch (dioError) {
      throw Exception("Dio Error: ${dioError.message}");
    } catch (error) {
      throw Exception("Other error: ${error.toString()}");
    }
  }

  static Future<void> deleteCart(int cartItemId) async {
    try {
      SharedPreferences prefs = await SharedPreferences.getInstance();

      String? token = prefs.getString("token");

      await dio.delete(
        "$baseUrl/Cart/$cartItemId",
        options: Options(headers: {"Authorization": "Bearer $token"}),
      );
    } on DioException catch (dioError) {
      throw Exception("Dio Error: ${dioError.message}");
    } catch (error) {
      throw Exception("Other error: ${error.toString()}");
    }
  }
}
