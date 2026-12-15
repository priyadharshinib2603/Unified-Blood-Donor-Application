import 'package:flutter/material.dart';

import '../../../core/theme/app_colors.dart';

class HeaderWidget extends StatelessWidget {

  final String username;

  const HeaderWidget({
    super.key,
    required this.username,
  });

  @override
  Widget build(BuildContext context) {

    return Container(

      width: double.infinity,

      padding: const EdgeInsets.all(20),

      decoration: const BoxDecoration(

        color: AppColors.primary,

        borderRadius: BorderRadius.only(

          bottomLeft: Radius.circular(30),

          bottomRight: Radius.circular(30),

        ),

      ),

      child: SafeArea(

        child: Column(

          crossAxisAlignment: CrossAxisAlignment.start,

          children: [

            const Text(

              "Smart Blood",

              style: TextStyle(

                color: Colors.white,

                fontSize: 28,

                fontWeight: FontWeight.bold,

              ),

            ),

            const SizedBox(height: 10),

            Text(

              "Hello, $username 👋",

              style: const TextStyle(

                color: Colors.white,

                fontSize: 22,

                fontWeight: FontWeight.w600,

              ),

            ),

            const SizedBox(height: 5),

            const Text(

              "Welcome Back",

              style: TextStyle(

                color: Colors.white70,

                fontSize: 16,

              ),

            ),

          ],

        ),

      ),

    );

  }
}