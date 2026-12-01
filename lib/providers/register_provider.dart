import 'package:e_commerce_app/models/registration_model.dart';
import 'package:e_commerce_app/services/registration_services.dart';
import 'package:flutter/material.dart';

class RegisterProvider extends ChangeNotifier {
  RegistrationModel? registrationModel;
  RegistrationServices reg = RegistrationServices();

  Future<bool> SignUp({
    required String name,
    required String email,
    required String phone,
    required String password,
  }) async {
    registrationModel = await reg.SignUp(
      name: name,
      email: email,
      phone: phone,
      password: password,
    );

    return registrationModel!.status;
  }

  Future<bool> Login({required String email, required String password}) async {
    registrationModel = await reg.Login(email: email, password: password);

    return registrationModel!.status;
  }
}
