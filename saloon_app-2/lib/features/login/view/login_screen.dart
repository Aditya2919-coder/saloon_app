import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:saloon_app/utils/constants/app_strings/local_storage_key_strings.dart';
import '../../../../utils/constants/app_colors.dart';
import '../../../../utils/navigation/app_routes.dart';
import '../../../../utils/constants/app_images.dart';
import '../../../../utils/widgets/premium_image.dart';

class LoginScreen extends StatefulWidget {

  const LoginScreen({super.key});

  @override
  State<LoginScreen> createState() => _LoginScreenState();
}

class _LoginScreenState extends State<LoginScreen> {
  final TextEditingController _inputController = TextEditingController();
  String? _errorText;

  void _validateAndSubmit() {
    setState(() {
      final input = _inputController.text.trim();
      final emailRegex = RegExp(r'^[^@\s]+@[^@\s]+\.[^@\s]+$');
      final phoneRegex = RegExp(r'^\d{10}$');
      
      if (input.isEmpty) {
        _errorText = "Please enter an email or phone number.";
      } else if (!emailRegex.hasMatch(input) && !phoneRegex.hasMatch(input)) {
        _errorText = "Enter a valid email or 10-digit phone number.";
      } else {
        _errorText = null;
        LocalStorageKeyStrings.appNavKey.currentContext!.push(AppRoutes.otpScreen);
      }
    });
  }

  @override
  void dispose() {
    _inputController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      extendBodyBehindAppBar: true,
      body: Stack(
        children: [
          // Background Image
          const Positioned.fill(
            child: CommonNetworkImage(
              imageUrl: AppImages.loginBackground,
              fit: BoxFit.cover,
            ),
          ),
          
          // Gradient Overlay

          Positioned.fill(
            child: Container(
              decoration: BoxDecoration(
                gradient: LinearGradient(
                  begin: Alignment.topCenter,
                  end: Alignment.bottomCenter,
                  colors: [
                    Colors.black.withOpacity(0.0),
                    Colors.black.withOpacity(0.2),
                    Colors.black.withOpacity(0.7),
                    const Color(0xFF1E1E1E), // Dark section at the bottom matching image
                  ],
                  stops: const [0.0, 0.4, 0.7, 1.0],
                ),
              ),
            ),
          ),

          // Content
          SafeArea(
            child: Padding(
              padding: const EdgeInsets.symmetric(horizontal: 24.0, vertical: 30.0),
              child: Column(
                mainAxisAlignment: MainAxisAlignment.end,
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  const Text(
                    "Book Your Perfect\nLook in Minutes!",
                    style: TextStyle(
                      color: Colors.white,
                      fontSize: 32,
                      fontWeight: FontWeight.bold,
                      height: 1.2,
                    ),
                  ),
                  const SizedBox(height: 30),
                  
                  // Text Field
                  Container(
                    decoration: BoxDecoration(
                      color: Colors.white,
                      borderRadius: BorderRadius.circular(12),
                    ),
                    child: TextField(
                      controller: _inputController,
                      decoration: InputDecoration(
                        hintText: "Enter your email or phone number.",
                        hintStyle: TextStyle(
                          color: AppColors.hintTextColor,
                          fontSize: 15,
                        ),
                        errorText: _errorText,
                        border: InputBorder.none,
                        contentPadding: const EdgeInsets.symmetric(
                          horizontal: 20,
                          vertical: 18,
                        ),
                      ),
                    ),
                  ),
                  const SizedBox(height: 20),
                  
                  // Continue Button
                  SizedBox(
                    width: double.infinity,
                    height: 56,
                    child: ElevatedButton(
                      onPressed: _validateAndSubmit,
                      style: ElevatedButton.styleFrom(
                        backgroundColor: AppColors.primaryBlueColor,
                        shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(12),
                        ),
                        elevation: 0,
                      ),
                      child: const Text(
                        "Continue",
                        style: TextStyle(
                          color: Colors.white,
                          fontSize: 16,
                          fontWeight: FontWeight.w600,
                        ),
                      ),
                    ),
                  ),
                  const SizedBox(height: 40),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }
}
