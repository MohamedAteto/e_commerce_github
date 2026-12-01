import 'package:e_commerce_app/providers/register_provider.dart';
import 'package:e_commerce_app/screens/home_page.dart';
import 'package:e_commerce_app/screens/login_page.dart';
import 'package:e_commerce_app/widgets/textfeildcomponat.dart';
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

class SignupPage extends StatelessWidget {
  final TextEditingController nameController = TextEditingController();
  final TextEditingController emailController = TextEditingController();
  final TextEditingController phoneController = TextEditingController();
  final TextEditingController passwordController = TextEditingController();
  final GlobalKey<FormState> _globalKey = GlobalKey<FormState>();

  SignupPage({super.key});

  @override
  Widget build(BuildContext context) {
    final ProviderObject = context.read<RegisterProvider>();
    return Scaffold(
      appBar: AppBar(),
      body: Form(
        key: _globalKey,
        child: SingleChildScrollView(
          padding: const EdgeInsets.symmetric(horizontal: 25),

          child: Column(
            mainAxisAlignment: .center,
            children: [
              Textfeildcomponat(
                controller: nameController,
                label: "Name",
                preffixIcon: Icons.person_outline,
              ),
              SizedBox(height: 5),

              Textfeildcomponat(
                controller: emailController,
                label: "Email",
                preffixIcon: Icons.email_outlined,
              ),
              SizedBox(height: 5),

              Textfeildcomponat(
                controller: phoneController,
                label: "Phone",
                preffixIcon: Icons.phone,
              ),
              SizedBox(height: 5),

              Textfeildcomponat(
                controller: passwordController,
                label: "Password",
                preffixIcon: Icons.lock,
                suffixIcon: Icons.remove_red_eye,
                isObscure: true,
              ),
              SizedBox(height: 5),

              SizedBox(
                width: double.infinity,
                height: 45,
                child: ElevatedButton(
                  onPressed: () async {
                    if (!_globalKey.currentState!.validate()) return null;

                    final success = await ProviderObject.SignUp(
                      name: nameController.text,
                      email: emailController.text,
                      phone: phoneController.text,
                      password: passwordController.text,
                    );

                    ScaffoldMessenger.of(context).showSnackBar(
                      SnackBar(
                        content: Text(
                          ProviderObject.registrationModel?.message ?? "",
                        ),
                        backgroundColor: success
                            ? Colors.blueGrey
                            : Colors.redAccent,
                      ),
                    );
                    if (success) {
                      Navigator.push(
                        context,
                        MaterialPageRoute(builder: (context) => HomePage()),
                      );
                    }
                  },
                  child: Text("Sign In"),
                ),
              ),

              Center(
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    const Text(
                      "Already have account? ",
                      style: TextStyle(color: Colors.grey),
                    ),
                    GestureDetector(
                      onTap: () {
                        Navigator.push(
                          context,
                          MaterialPageRoute(builder: (_) => LoginPage()),
                        );
                      },
                      child: const Text(
                        "Sign In",
                        style: TextStyle(
                          color: Color(0xff123B63),
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                    ),
                    const SizedBox(height: 50),
                  ],
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
