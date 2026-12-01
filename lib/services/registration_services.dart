import 'package:dio/dio.dart';
import 'package:e_commerce_app/models/registration_model.dart';
import 'package:shared_preferences/shared_preferences.dart';

class RegistrationServices {
  static Dio dio = Dio();
  final String baseUrl = "https://e-shoppingapi.runasp.net/api";

  Future<RegistrationModel> SignUp({
    required String name,
    required String email,
    required String phone,
    required String password,
  }) async {
    try {
      final Response response = await dio.post(
        "$baseUrl/auth/register",
        data: {
          "name": name,
          "email": email,
          "phone": phone,
          "password": password,
        },
      );

      return RegistrationModel.fromJson(response.data);
    } on DioException catch (DioExceptionError) {
      throw Exception("Feild with fetching data");
    } catch (AnotherError) {
      throw Exception(AnotherError.toString());
    }
  }

  Future<RegistrationModel> Login({
    required String email,
    required String password,
  }) async {
    try {
      final Response response = await dio.post(
        "$baseUrl/auth/login",
        data: {"email": email, "password": password},
      );

      RegistrationModel model = RegistrationModel.fromJson(response.data);

      SharedPreferences pref = await SharedPreferences.getInstance();

      await pref.setString("token", model.data!["token"]);

      return model;
    } on DioException catch (DioExceptionError) {
      throw Exception("Feild with fetching data");
    } catch (AnotherError) {
      throw Exception(AnotherError.toString());
    }
  }
}
