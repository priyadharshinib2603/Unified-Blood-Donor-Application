
import 'package:flutter/material.dart';

import '../../../core/theme/app_colors.dart';

class DashboardCard extends StatelessWidget {

  final String title;
  final IconData icon;
  final VoidCallback onTap;

  const DashboardCard({
    super.key,
    required this.title,
    required this.icon,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {

    return InkWell(

      onTap: onTap,

      borderRadius: BorderRadius.circular(18),

      child: Container(

        decoration: BoxDecoration(

          color: Colors.white,

          borderRadius: BorderRadius.circular(18),

          boxShadow: [

            BoxShadow(

              color: Colors.grey.withOpacity(0.15),

              blurRadius: 8,

              offset: const Offset(0, 3),

            ),

          ],

        ),

        child: Column(

          mainAxisAlignment: MainAxisAlignment.center,

          children: [

            CircleAvatar(

              radius: 28,

              backgroundColor: AppColors.primary.withOpacity(.12),

              child: Icon(

                icon,

                color: AppColors.primary,

                size: 30,

              ),

            ),

            const SizedBox(height: 14),

            Text(

              title,

              textAlign: TextAlign.center,

              style: const TextStyle(

                fontSize: 15,

                fontWeight: FontWeight.w600,

              ),

            ),

          ],

        ),

      ),

    );

  }
}