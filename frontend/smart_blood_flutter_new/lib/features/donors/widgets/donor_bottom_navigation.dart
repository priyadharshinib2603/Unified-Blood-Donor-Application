import 'package:flutter/material.dart';

import 'package:smart_blood_flutter_new/features/donors/screens/donor_dashboard_screen.dart';
import 'package:smart_blood_flutter_new/features/donors/screens/donor_profile_screen.dart';
import 'package:smart_blood_flutter_new/features/emergency/screens/emergency_requests_screen.dart';
import 'package:smart_blood_flutter_new/features/maps/screens/emergency_map_screen.dart';

class DonorBottomNavigation extends StatelessWidget {
  final int currentIndex;

  const DonorBottomNavigation({
    super.key,
    required this.currentIndex,
  });

  @override
  Widget build(BuildContext context) {
    return BottomNavigationBar(
      currentIndex: currentIndex,
      selectedItemColor: const Color(0xffC62828),
      unselectedItemColor: Colors.grey,
      type: BottomNavigationBarType.fixed,

      onTap: (index) {
        if (index == currentIndex) return;

        switch (index) {
          case 0:
            Navigator.pushReplacement(
              context,
              MaterialPageRoute(
                builder: (_) => const DonorDashboardScreen(),
              ),
            );
            break;

          case 1:
            Navigator.pushReplacement(
              context,
              MaterialPageRoute(
                builder: (_) => const EmergencyRequestsScreen(),
              ),
            );
            break;

          case 2:
            Navigator.pushReplacement(
              context,
              MaterialPageRoute(
                builder: (_) => const EmergencyMapScreen(),
              ),
            );
            break;

          case 3:
            Navigator.pushReplacement(
              context,
              MaterialPageRoute(
                builder: (_) => const DonorProfileScreen(),
              ),
            );
            break;
        }
      },

      items: const [
        BottomNavigationBarItem(
          icon: Icon(Icons.home),
          label: "Home",
        ),
        BottomNavigationBarItem(
          icon: Icon(Icons.assignment),
          label: "Requests",
        ),
        BottomNavigationBarItem(
          icon: Icon(Icons.location_on),
          label: "Map",
        ),
        BottomNavigationBarItem(
          icon: Icon(Icons.person),
          label: "Profile",
        ),
      ],
    );
  }
}