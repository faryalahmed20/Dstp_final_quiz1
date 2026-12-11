import 'package:flutter/material.dart';
import 'package:get/get.dart';
import '../controllers/signupController.dart';

class SignupScreen extends StatelessWidget {
  SignupScreen({super.key});

  final SignupController controller =
      Get.put(SignupController());

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xffF9F8FD),
      body: SafeArea(
        child: Padding(
          padding: const EdgeInsets.symmetric(horizontal: 20),
          child: Column(
            children: [
              Expanded(
                child: SingleChildScrollView(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      const SizedBox(height: 30),

                      // Back Button
                      Container(
                        height: 42,
                        width: 42,
                        decoration: BoxDecoration(
                          color: Colors.white,
                          shape: BoxShape.circle,
                          border: Border.all(
                            color: const Color(0xffE5E5E5),
                          ),
                        ),
                        child: IconButton(
                          onPressed: () {
                            Get.back();
                          },
                          icon: const Icon(
                            Icons.arrow_back,
                            size: 21,
                            color: Color(0xff1D1B2E),
                          ),
                        ),
                      ),

                      const SizedBox(height: 25),

                      // Heading
                      const Text(
                        'Create account',
                        style: TextStyle(
                          fontSize: 25,
                          fontWeight: FontWeight.bold,
                          color: Color(0xff1D1B2E),
                        ),
                      ),

                      const SizedBox(height: 5),

                      const Text(
                        'Join BookNest and save the books you love.',
                        style: TextStyle(
                          fontSize: 13,
                          color: Color(0xff777482),
                        ),
                      ),

                      const SizedBox(height: 30),

                      // Full Name
                      const Text(
                        'Full name',
                        style: TextStyle(
                          fontSize: 14,
                          fontWeight: FontWeight.w500,
                        ),
                      ),

                      const SizedBox(height: 8),

                      TextField(
                        controller: controller.nameController,
                        keyboardType: TextInputType.name,
                        decoration: inputDecoration(
                          'Enter your full name',
                          Icons.person_outline,
                        ),
                      ),

                      const SizedBox(height: 18),

                      // Email
                      const Text(
                        'Email',
                        style: TextStyle(
                          fontSize: 14,
                          fontWeight: FontWeight.w500,
                        ),
                      ),

                      const SizedBox(height: 8),

                      TextField(
                        controller: controller.emailController,
                        keyboardType: TextInputType.emailAddress,
                        decoration: inputDecoration(
                          'Enter your email',
                          Icons.email_outlined,
                        ),
                      ),

                      const SizedBox(height: 18),

                      // Password
                      const Text(
                        'Password',
                        style: TextStyle(
                          fontSize: 14,
                          fontWeight: FontWeight.w500,
                        ),
                      ),

                      const SizedBox(height: 8),

                      Obx(
                        () => TextField(
                          controller: controller.passwordController,
                          obscureText:
                              controller.isPasswordHidden.value,
                          decoration: inputDecoration(
                            'At least 6 characters',
                            Icons.lock_outline,
                          ).copyWith(
                            suffixIcon: IconButton(
                              onPressed: controller.togglePassword,
                              icon: Icon(
                                controller.isPasswordHidden.value
                                    ? Icons.visibility_outlined
                                    : Icons.visibility_off_outlined,
                                size: 21,
                                color: const Color(0xff777482),
                              ),
                            ),
                          ),
                        ),
                      ),

                      const SizedBox(height: 18),

                      // Confirm Password
                      const Text(
                        'Confirm password',
                        style: TextStyle(
                          fontSize: 14,
                          fontWeight: FontWeight.w500,
                        ),
                      ),

                      const SizedBox(height: 8),

                      Obx(
                        () => TextField(
                          controller:
                              controller.confirmPasswordController,
                          obscureText:
                              controller.isConfirmPasswordHidden.value,
                          decoration: inputDecoration(
                            'Re-enter your password',
                            Icons.lock_outline,
                          ).copyWith(
                            suffixIcon: IconButton(
                              onPressed:
                                  controller.toggleConfirmPassword,
                              icon: Icon(
                                controller
                                        .isConfirmPasswordHidden.value
                                    ? Icons.visibility_outlined
                                    : Icons.visibility_off_outlined,
                                size: 21,
                                color: const Color(0xff777482),
                              ),
                            ),
                          ),
                        ),
                      ),

                      const SizedBox(height: 28),

                      // Sign Up Button
                      SizedBox(
                        width: double.infinity,
                        height: 53,
                        child: ElevatedButton(
                          onPressed: controller.signup,
                          style: ElevatedButton.styleFrom(
                            backgroundColor:
                                const Color(0xff6754BD),
                            foregroundColor: Colors.white,
                            elevation: 0,
                            shape: RoundedRectangleBorder(
                              borderRadius:
                                  BorderRadius.circular(12),
                            ),
                          ),
                          child: const Text(
                            'Sign Up',
                            style: TextStyle(
                              fontSize: 17,
                              fontWeight: FontWeight.w600,
                            ),
                          ),
                        ),
                      ),

                      const SizedBox(height: 20),
                    ],
                  ),
                ),
              ),

              // Navigate to Login
              Row(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  const Text(
                    'Already have an account? ',
                    style: TextStyle(
                      fontSize: 13,
                      color: Color(0xff777482),
                    ),
                  ),

                  GestureDetector(
                    onTap: () {
                      Get.back();
                    },
                    child: const Text(
                      'Login',
                      style: TextStyle(
                        fontSize: 14,
                        fontWeight: FontWeight.w600,
                        color: Color(0xff6754BD),
                      ),
                    ),
                  ),
                ],
              ),

              const SizedBox(height: 40),
            ],
          ),
        ),
      ),
    );
  }

  // Common TextField Decoration
  InputDecoration inputDecoration(
    String hint,
    IconData icon,
  ) {
    return InputDecoration(
      hintText: hint,
      hintStyle: const TextStyle(
        fontSize: 15,
        color: Color(0xff777482),
      ),
      prefixIcon: Icon(
        icon,
        size: 21,
        color: const Color(0xff777482),
      ),
      filled: true,
      fillColor: Colors.white,
      enabledBorder: OutlineInputBorder(
        borderRadius: BorderRadius.circular(12),
        borderSide: const BorderSide(
          color: Color(0xffE5E5E5),
        ),
      ),
      focusedBorder: OutlineInputBorder(
        borderRadius: BorderRadius.circular(12),
        borderSide: const BorderSide(
          color: Color(0xff6754BD),
        ),
      ),
    );
  }
}