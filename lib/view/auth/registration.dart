import 'package:flutter/material.dart';
import 'package:get/get.dart';

import '../../core/constant/app_colors.dart';
import '../home/home.dart';

class RegisterationScreen extends StatelessWidget {
  const RegisterationScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(),
      body: SafeArea(
        child: Padding(
          padding: const EdgeInsets.symmetric(horizontal: 20.0),
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              const Text(
                "Create Account",
                style: TextStyle(
                  color: Color.fromARGB(255, 110, 110, 110),
                  fontSize: 28,
                  fontWeight: FontWeight.bold,
                ),
              ),
              const SizedBox(height: 30),

              buildTextField(hint: 'Full Name'),
              const SizedBox(height: 15),

              buildTextField(hint: 'Email'),
              const SizedBox(height: 15),

              buildTextField(hint: 'Password', isPassword: true),
              const SizedBox(height: 15),

              buildTextField(hint: 'Confirm Password', isPassword: true),

              const SizedBox(height: 30),

              ElevatedButton(
                onPressed: () {
                  Get.to(Home());
                },

                style: ElevatedButton.styleFrom(
                  backgroundColor: AppColors.cardColor,
                  foregroundColor: AppColors.lightTextColor,

                  minimumSize: Size(double.infinity, 50),
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(10),
                  ),
                ),
                child: const Text(
                  "Register",
                  style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }

  Widget buildTextField({required String hint, bool isPassword = false}) {
    return TextField(
      obscureText: isPassword,
      decoration: InputDecoration(
        filled: true,

        fillColor: Colors.grey[200],
        hintText: hint,
        border: OutlineInputBorder(
          borderRadius: BorderRadius.circular(10),
          borderSide: BorderSide.none,
        ),
        contentPadding: const EdgeInsets.symmetric(
          horizontal: 16,
          vertical: 16,
        ),
      ),
    );
  }
}
