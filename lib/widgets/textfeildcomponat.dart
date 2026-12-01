import 'package:flutter/material.dart';
import 'package:flutter/widgets.dart';

class Textfeildcomponat extends StatelessWidget {
  final TextEditingController controller;
  final String label;
  final IconData? preffixIcon;
  final IconData? suffixIcon;
  final bool isObscure;

  Textfeildcomponat({
    super.key,
    required this.label,
    this.preffixIcon,
    this.suffixIcon,
    this.isObscure = false,
    required this.controller,
  });

  @override
  Widget build(BuildContext context) {
    return Card(
      elevation: 20,
      child: TextFormField(
        controller: controller,
        obscureText: isObscure,
        decoration: InputDecoration(
          label: Text(label),
          prefixIcon: Icon(preffixIcon),
          suffixIcon: Icon(suffixIcon),

          border: OutlineInputBorder(borderRadius: BorderRadius.circular(20)),
          filled: true,
          fillColor: Color(24 - 31),
        ),

        validator: (value) {
          if (value == null || value.isEmpty) {
            return "Please fill the lables";
          } else if (label == "Name" && value.length < 3) {
            return "Name must be greater than 3 charactras";
          } else if (label == "Email" && !value.contains("@gmail.com")) {
            return "Enter a Valid Email";
          } else if (label == "Password" && value.length < 8) {
            return "Password must be greater than 8 charactras";
          }
        },
      ),
    );
  }
}
