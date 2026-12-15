import 'dart:async';

import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../../donors/screens/donor_dashboard_screen.dart';
import '../../../core/theme/app_colors.dart';
import '../../../core/theme/app_text_styles.dart';
import '../providers/auth_provider.dart';

class OtpVerificationScreen extends StatefulWidget {

  // ==========================================
  // EMAIL
  // ==========================================

  final String email;

  const OtpVerificationScreen({
    super.key,
    required this.email,
  });

  @override
  State<OtpVerificationScreen> createState() =>
      _OtpVerificationScreenState();
}

class _OtpVerificationScreenState
    extends State<OtpVerificationScreen> {

  // ==========================================
  // OTP CONTROLLERS
  // ==========================================

  final List<TextEditingController> otpControllers =
  List.generate(
    6,
        (_) => TextEditingController(),
  );

  // ==========================================
  // OTP FOCUS NODES
  // ==========================================

  final List<FocusNode> otpFocusNodes =
  List.generate(
    6,
        (_) => FocusNode(),
  );

  // ==========================================
  // STATE
  // ==========================================

  bool isLoading = false;

  int seconds = 30;

  Timer? timer;

  // ==========================================
  // ENTERED OTP
  // ==========================================

  String get enteredOtp {

    return otpControllers
        .map(
          (controller) => controller.text,
    )
        .join();
  }

  // ==========================================
  // INIT
  // ==========================================

  @override
  void initState() {

    super.initState();

    startTimer();
  }

  // ==========================================
  // START TIMER
  // ==========================================

  void startTimer() {

    timer?.cancel();

    setState(() {
      seconds = 30;
    });

    timer = Timer.periodic(
      const Duration(seconds: 1),
          (timer) {

        if (seconds == 0) {

          timer.cancel();

        } else {

          if (mounted) {

            setState(() {
              seconds--;
            });
          }
        }
      },
    );
  }

  // ==========================================
  // DISPOSE
  // ==========================================

  @override
  void dispose() {

    timer?.cancel();

    for (final controller in otpControllers) {
      controller.dispose();
    }

    for (final focusNode in otpFocusNodes) {
      focusNode.dispose();
    }

    super.dispose();
  }

  // ==========================================
  // OTP BOX
  // ==========================================

  Widget otpBox(int index) {

    return SizedBox(
      width: 50,

      child: TextField(

        controller: otpControllers[index],

        focusNode: otpFocusNodes[index],

        keyboardType:
        TextInputType.number,

        maxLength: 1,

        textAlign:
        TextAlign.center,

        decoration:
        const InputDecoration(
          counterText: "",
        ),

        onChanged: (value) {

          // --------------------------------------
          // MOVE TO NEXT BOX
          // --------------------------------------

          if (value.isNotEmpty &&
              index < 5) {

            FocusScope.of(context).requestFocus(
              otpFocusNodes[index + 1],
            );
          }

          // --------------------------------------
          // MOVE TO PREVIOUS BOX
          // --------------------------------------

          if (value.isEmpty &&
              index > 0) {

            FocusScope.of(context).requestFocus(
              otpFocusNodes[index - 1],
            );
          }
        },
      ),
    );
  }

  // ==========================================
  // VERIFY OTP
  // ==========================================

  Future<void> verifyOtp() async {

    // ==========================================
    // GET OTP
    // ==========================================

    final otp = enteredOtp;

    // ==========================================
    // VALIDATE OTP
    // ==========================================

    if (otp.length != 6) {

      ScaffoldMessenger.of(context)
          .showSnackBar(
        const SnackBar(
          content: Text(
            "Please enter the 6-digit OTP.",
          ),
          backgroundColor: Colors.red,
        ),
      );

      return;
    }

    // ==========================================
    // START LOADING
    // ==========================================

    setState(() {
      isLoading = true;
    });

    try {

      // ========================================
      // VERIFY OTP
      // ========================================

      await context
          .read<AuthProvider>()
          .verifyForgotPasswordOtp(
        widget.email,
        otp,
      );

      // ========================================
      // CHECK MOUNTED
      // ========================================

      if (!mounted) return;

      // ========================================
      // STOP TIMER
      // ========================================

      timer?.cancel();

      // ========================================
      // SUCCESS MESSAGE
      // ========================================

      ScaffoldMessenger.of(context)
          .showSnackBar(
        const SnackBar(
          content: Text(
            "OTP verified successfully. Login successful.",
          ),
          backgroundColor: Colors.green,
        ),
      );
      Navigator.pushAndRemoveUntil(
        context,
        MaterialPageRoute(
          builder: (context) => const DonorDashboardScreen(),
        ),
            (route) => false,
      );

      // ========================================
      // NAVIGATE TO APPLICATION
      // ========================================
      //
      // IMPORTANT:
      // Replace '/home' with the same route
      // used by your normal successful login.
      //
      // pushNamedAndRemoveUntil removes:
      //
      // Forgot Password
      // OTP Screen
      //
      // so the user cannot return to those
      // screens using the back button.
      //
      // ========================================

      Navigator.pushAndRemoveUntil(
        context,
        MaterialPageRoute(
          builder: (context) => const DonorDashboardScreen(),
        ),
            (route) => false,
      );

    } catch (e) {

      // ========================================
      // ERROR
      // ========================================

      if (!mounted) return;

      ScaffoldMessenger.of(context)
          .showSnackBar(
        SnackBar(
          content: Text(
            e.toString().replaceFirst(
              "Exception: ",
              "",
            ),
          ),
          backgroundColor: Colors.red,
        ),
      );

    } finally {

      // ========================================
      // STOP LOADING
      // ========================================

      if (mounted) {

        setState(() {
          isLoading = false;
        });
      }
    }
  }

  // ==========================================
  // BUILD
  // ==========================================

  @override
  Widget build(BuildContext context) {

    return Scaffold(
      backgroundColor: AppColors.background,

      // ========================================
      // APP BAR
      // ========================================

      appBar: AppBar(
        backgroundColor: AppColors.background,
        elevation: 0,
        centerTitle: true,
        title: const Text(
          "OTP Verification",
        ),
      ),

      // ========================================
      // BODY
      // ========================================

      body: SafeArea(
        child: Padding(
          padding: const EdgeInsets.all(24),

          child: Column(
            children: [

              const SizedBox(height: 20),

              // ==================================
              // LOGO
              // ==================================

              Image.asset(
                "assets/images/logo.png",
                height: 130,
              ),

              const SizedBox(height: 25),

              // ==================================
              // TITLE
              // ==================================

              Text(
                "OTP Verification",
                style: AppTextStyles.heading,
              ),

              const SizedBox(height: 10),

              // ==================================
              // DESCRIPTION
              // ==================================

              Text(
                "Enter the 6-digit OTP sent to your registered email.",
                textAlign: TextAlign.center,
                style: AppTextStyles.body,
              ),

              const SizedBox(height: 35),

              // ==================================
              // OTP BOXES
              // ==================================

              Row(
                mainAxisAlignment:
                MainAxisAlignment.spaceEvenly,

                children: [

                  otpBox(0),
                  otpBox(1),
                  otpBox(2),
                  otpBox(3),
                  otpBox(4),
                  otpBox(5),

                ],
              ),

              const SizedBox(height: 35),

              // ==================================
              // TIMER
              // ==================================

              Text(
                seconds == 0
                    ? "Didn't receive OTP?"
                    : "Resend OTP in 00:${seconds.toString().padLeft(2, '0')}",
                style: AppTextStyles.caption,
              ),

              const SizedBox(height: 10),

              // ==================================
              // RESEND OTP
              // ==================================

              if (seconds == 0)

                TextButton(

                  onPressed: () {

                    // Clear existing OTP
                    for (final controller
                    in otpControllers) {

                      controller.clear();
                    }

                    // Restart timer
                    startTimer();

                    // Focus first OTP box
                    FocusScope.of(context)
                        .requestFocus(
                      otpFocusNodes[0],
                    );
                  },

                  child: const Text(
                    "Resend OTP",
                  ),
                ),

              const SizedBox(height: 30),

              // ==================================
              // VERIFY BUTTON
              // ==================================

              SizedBox(
                width: double.infinity,
                height: 55,

                child: ElevatedButton(

                  onPressed:
                  isLoading
                      ? null
                      : verifyOtp,

                  // =================================
                  // LOADING INDICATOR
                  // =================================

                  child: isLoading

                      ? const SizedBox(
                    width: 22,
                    height: 22,

                    child:
                    CircularProgressIndicator(
                      color: Colors.white,
                      strokeWidth: 2,
                    ),
                  )

                  // =================================
                  // BUTTON TEXT
                  // =================================

                      : const Text(
                    "VERIFY OTP",

                    style: TextStyle(
                      fontSize: 16,
                      fontWeight:
                      FontWeight.bold,
                    ),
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