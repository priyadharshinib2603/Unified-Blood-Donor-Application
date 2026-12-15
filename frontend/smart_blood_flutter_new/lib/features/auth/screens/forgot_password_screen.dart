import 'package:flutter/material.dart';

import '../../../core/theme/app_colors.dart';
import '../../../core/theme/app_text_styles.dart';
import '../widgets/custom_text_field.dart';
import 'otp_verification_screen.dart';
import 'package:provider/provider.dart';

import '../providers/auth_provider.dart';
class ForgotPasswordScreen extends StatefulWidget {
  const ForgotPasswordScreen({super.key});

  @override
  State<ForgotPasswordScreen> createState() =>
      _ForgotPasswordScreenState();
}

class _ForgotPasswordScreenState
    extends State<ForgotPasswordScreen> {
  final GlobalKey<FormState> _formKey = GlobalKey<FormState>();

  final TextEditingController emailController =
  TextEditingController();

  bool isLoading = false;

  @override
  void dispose() {
    emailController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.background,

      appBar: AppBar(
        backgroundColor: AppColors.background,
        elevation: 0,
        centerTitle: true,
        title: const Text("Forgot Password"),
      ),

      body: SafeArea(
        child: SingleChildScrollView(
          padding: const EdgeInsets.symmetric(horizontal: 24),

          child: Form(
            key: _formKey,

            child: Column(
              children: [
                const SizedBox(height: 20),

                Image.asset(
                  'assets/images/logo.png',
                  height: 140,
                ),

                const SizedBox(height: 30),

                Text(
                  "Forgot Password?",
                  style: AppTextStyles.heading,
                ),

                const SizedBox(height: 18),

                Text(
                  "Enter your registered email address to receive a One-Time Password (OTP) for resetting your password.",
                  textAlign: TextAlign.center,
                  style: AppTextStyles.body,
                ),

                const SizedBox(height: 40),

                CustomTextField(
                  controller: emailController,
                  hintText: "Email Address",
                  prefixIcon: Icons.email_outlined,
                  keyboardType: TextInputType.emailAddress,

                  validator: (value) {
                    if (value == null || value.trim().isEmpty) {
                      return "Email is required";
                    }

                    final emailRegex =
                    RegExp(r'^[^@]+@[^@]+\.[^@]+$');

                    if (!emailRegex.hasMatch(value.trim())) {
                      return "Enter a valid email";
                    }

                    return null;
                  },
                ),

                const SizedBox(height: 40),

                SizedBox(
                  width: double.infinity,
                  height: 55,

                  child: ElevatedButton(
                    onPressed: isLoading
                        ? null
                        : () async {

                      if (!_formKey.currentState!.validate()) {
                        return;
                      }

                      final email =
                      emailController.text.trim();

                      setState(() {
                        isLoading = true;
                      });

                      try {

                        await context
                            .read<AuthProvider>()
                            .forgotPassword(email);

                        if (!mounted) {
                          return;
                        }

                        Navigator.push(
                          context,
                          MaterialPageRoute(
                            builder: (context) =>
                                OtpVerificationScreen(
                                  email: email,
                                ),
                          ),
                        );

                        ScaffoldMessenger.of(context)
                            .showSnackBar(
                          const SnackBar(
                            content: Text(
                              "OTP sent to your registered email.",
                            ),
                            backgroundColor: Colors.green,
                          ),
                        );

                      } catch (e) {

                        if (!mounted) {
                          return;
                        }

                        ScaffoldMessenger.of(context)
                            .showSnackBar(
                          SnackBar(
                            content: Text(
                              e.toString()
                                  .replaceFirst(
                                "Exception: ",
                                "",
                              ),
                            ),
                            backgroundColor: Colors.red,
                          ),
                        );

                      } finally {

                        if (mounted) {
                          setState(() {
                            isLoading = false;
                          });
                        }
                      }
                    },

                    child: isLoading
                        ? const SizedBox(
                      height: 22,
                      width: 22,
                      child: CircularProgressIndicator(
                        strokeWidth: 2,
                        color: Colors.white,
                      ),
                    )
                        : const Text(
                      "SEND OTP",
                      style: TextStyle(
                        fontSize: 16,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                  ),
                ),

                const SizedBox(height: 25),

                TextButton(
                  onPressed: () {
                    Navigator.pop(context);
                  },

                  child: const Text(
                    "Back to Login",
                    style: TextStyle(
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                ),

                const SizedBox(height: 20),
              ],
            ),
          ),
        ),
      ),
    );
  }
}