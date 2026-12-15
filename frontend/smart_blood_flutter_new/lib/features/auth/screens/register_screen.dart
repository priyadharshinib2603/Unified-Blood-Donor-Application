import 'package:flutter/material.dart';

import '../../../core/theme/app_colors.dart';
import '../../../core/theme/app_text_styles.dart';

import '../widgets/role_selection_card.dart';

import 'login_screen.dart';
import 'donor_register_screen.dart';
import 'hospital_register_screen.dart';

// Blood Bank module
import '../../blood_bank/screens/blood_bank_register_screen.dart';

class RegisterScreen extends StatelessWidget {
  const RegisterScreen({super.key});

  // ==========================================================
  // DONOR REGISTRATION
  // ==========================================================

  void _openDonorRegistration(BuildContext context) {
    Navigator.push(
      context,
      MaterialPageRoute(
        builder: (_) => const DonorRegisterScreen(),
      ),
    );
  }

  // ==========================================================
  // HOSPITAL REGISTRATION
  // ==========================================================

  void _openHospitalRegistration(BuildContext context) {
    Navigator.push(
      context,
      MaterialPageRoute(
        builder: (_) => const HospitalRegisterScreen(),
      ),
    );
  }

  // ==========================================================
  // BLOOD BANK REGISTRATION
  // ==========================================================

  void _openBloodBankRegistration(BuildContext context) {
    debugPrint(
      "========== OPENING BLOOD BANK REGISTRATION ==========",
    );

    Navigator.push(
      context,
      MaterialPageRoute(
        builder: (_) => const BloodBankRegisterScreen(),
      ),
    );
  }

  // ==========================================================
  // LOGIN
  // ==========================================================

  void _openLogin(BuildContext context) {
    Navigator.pushReplacement(
      context,
      MaterialPageRoute(
        builder: (_) => const LoginScreen(),
      ),
    );
  }

  // ==========================================================
  // BUILD
  // ==========================================================

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.background,

      // ========================================================
      // APP BAR
      // ========================================================

      appBar: AppBar(
        backgroundColor: AppColors.background,
        elevation: 0,
        centerTitle: true,
        title: const Text(
          "Register",
        ),
      ),

      // ========================================================
      // BODY
      // ========================================================

      body: SafeArea(
        child: SingleChildScrollView(
          padding: const EdgeInsets.symmetric(
            horizontal: 24,
            vertical: 20,
          ),
          child: Column(
            children: [

              // ==================================================
              // LOGO
              // ==================================================

              Image.asset(
                "assets/images/logo.png",
                height: 110,
                errorBuilder: (
                    context,
                    error,
                    stackTrace,
                    ) {
                  return const Icon(
                    Icons.bloodtype,
                    size: 100,
                    color: AppColors.primary,
                  );
                },
              ),

              const SizedBox(height: 25),

              // ==================================================
              // TITLE
              // ==================================================

              Text(
                "Create an Account",
                textAlign: TextAlign.center,
                style: AppTextStyles.heading,
              ),

              const SizedBox(height: 10),

              // ==================================================
              // DESCRIPTION
              // ==================================================

              Text(
                "Choose how you want to register",
                textAlign: TextAlign.center,
                style: AppTextStyles.caption,
              ),

              const SizedBox(height: 35),

              // ==================================================
              // DONOR
              // ==================================================

              RoleSelectionCard(
                icon: Icons.favorite,
                title: "Donor",
                subtitle:
                "Register as a voluntary blood donor",
                onTap: () {
                  _openDonorRegistration(context);
                },
              ),

              const SizedBox(height: 15),

              // ==================================================
              // HOSPITAL
              // ==================================================

              RoleSelectionCard(
                icon: Icons.local_hospital,
                title: "Hospital",
                subtitle:
                "Register your hospital",
                onTap: () {
                  _openHospitalRegistration(context);
                },
              ),

              const SizedBox(height: 15),

              // ==================================================
              // BLOOD BANK
              // ==================================================

              RoleSelectionCard(
                icon: Icons.bloodtype,
                title: "Blood Bank",
                subtitle:
                "Register your blood bank",
                onTap: () {
                  _openBloodBankRegistration(context);
                },
              ),

              const SizedBox(height: 40),

              // ==================================================
              // LOGIN
              // ==================================================

              Row(
                mainAxisAlignment:
                MainAxisAlignment.center,
                children: [

                  Text(
                    "Already have an account? ",
                    style: AppTextStyles.body,
                  ),

                  GestureDetector(
                    onTap: () {
                      _openLogin(context);
                    },
                    child: const Text(
                      "Login",
                      style: TextStyle(
                        color: AppColors.primary,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                  ),
                ],
              ),

              const SizedBox(height: 20),
            ],
          ),
        ),
      ),
    );
  }
}