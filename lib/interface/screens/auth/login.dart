import 'package:flutter/material.dart';
import 'package:mobileapp_alert_app/index.dart';

class LoginScreen extends StatelessWidget {
  const LoginScreen({super.key});
  static const String id = "/login";

  @override
  Widget build(BuildContext context) {
    double height = MediaQuery.of(context).size.height;
    double width = MediaQuery.of(context).size.width;

    return Scaffold(
      body: Container(
        width: width,
        height: height,
        padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 20),
        child: Center(
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              Container(
                decoration: BoxDecoration(
                  // color: BrandColors.grey,
                  borderRadius: BorderRadius.circular(10),
                  border: Border(
                    top: BorderSide(color: BrandColors.grey, width: 1),
                    left: BorderSide(color: BrandColors.grey, width: 1),
                    right: BorderSide(color: BrandColors.grey, width: 1),
                    bottom: BorderSide(color: BrandColors.grey, width: 1),
                  )
                ),
                padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 40),
                child: Center(
                  child: Column(
                    mainAxisSize: MainAxisSize.min,
                    children: [
                      buildTextField(
                        controller: TextEditingController(),
                        labelText: "Email",
                        prefixIcon: Icons.email_outlined,
                        keyboardType: TextInputType.emailAddress,
                      ),
                      const SizedBox(height: 20),
                      buildTextField(
                        controller: TextEditingController(),
                        labelText: "Password",
                        prefixIcon: Icons.lock_outline,
                        keyboardType: TextInputType.visiblePassword,
                      ),
                      const SizedBox(height: 30),
                      CustomButton(
                        text: "Login",
                        onPressed: () {
                          Navigator.pushReplacementNamed(
                            context,
                            DashboardScreen.id,
                          );
                        },
                      ),
                      const SizedBox(height: 20),
                      Row(
                        mainAxisAlignment: MainAxisAlignment.center,
                        children: [
                          const BodyTextGrey(text: "Don't have an account?"),
                          TextButton(
                            onPressed: () {
                              // Navigate to the registration screen
                              // Navigator.pushNamed(context, RegisterScreen.id);
                            },
                            child: const BodyTextGrey(text: "Sign Up"),
                          ),
                          ]
                      ),
                    ],
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}