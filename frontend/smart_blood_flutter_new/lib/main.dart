import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

import 'core/theme/app_theme.dart';

import 'features/auth/providers/auth_provider.dart';
import 'features/auth/screens/splash_screen.dart';
import 'features/blood_bank/providers/blood_bank_notification_provider.dart';
import 'features/hospital/providers/hospital_dashboard_provider.dart';
import 'features/admin/presentation/providers/admin_blood_request_provider.dart';
import 'features/blood_bank/providers/blood_bank_dashboard_provider.dart';

void main() {

  WidgetsFlutterBinding.ensureInitialized();

  runApp(
    MultiProvider(
      providers: [

        // ==================================================
        // AUTH PROVIDER
        // ==================================================

        ChangeNotifierProvider(
          create: (_) => AuthProvider(),
        ),

        // ==================================================
        // HOSPITAL DASHBOARD PROVIDER
        // ==================================================

        ChangeNotifierProvider(
          create: (_) => HospitalDashboardProvider(),
        ),

        // ==================================================
        // BLOOD BANK DASHBOARD PROVIDER
        // ==================================================

        ChangeNotifierProvider(
          create: (_) => BloodBankDashboardProvider(),
        ),
        ChangeNotifierProvider(
          create: (_) =>
              BloodBankNotificationProvider(),
        ),
        ChangeNotifierProvider(
          create: (_) => AdminBloodRequestProvider(),
        ),
      ],


      child: const SmartBloodApp(),
    ),
  );
}

class SmartBloodApp extends StatelessWidget {

  const SmartBloodApp({super.key});

  @override
  Widget build(BuildContext context) {

    return MaterialApp(
      debugShowCheckedModeBanner: false,

      title: 'Smart Blood',

      theme: AppTheme.lightTheme,

      home: const SplashScreen(),
    );
  }
}