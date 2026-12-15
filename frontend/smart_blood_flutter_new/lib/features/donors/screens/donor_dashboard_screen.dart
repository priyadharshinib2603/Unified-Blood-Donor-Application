import 'package:flutter/material.dart';
import 'package:smart_blood_flutter_new/features/donors/screens/donor_profile_screen.dart';
import 'package:smart_blood_flutter_new/features/donors/screens/donate_blood_screen.dart';
import 'package:smart_blood_flutter_new/features/emergency/screens/emergency_requests_screen.dart';
import 'package:smart_blood_flutter_new/features/maps/screens/emergency_map_screen.dart';
import 'package:smart_blood_flutter_new/features/donors/widgets/donor_bottom_navigation.dart';
import 'package:smart_blood_flutter_new/features/donors/models/donor_profile_model.dart';
import 'package:smart_blood_flutter_new/features/donors/services/donor_profile_api_service.dart';
import 'package:smart_blood_flutter_new/core/storage/secure_storage_service.dart';
import 'package:smart_blood_flutter_new/features/auth/screens/login_screen.dart';
import 'package:smart_blood_flutter_new/features/donors/screens/donor_notification_screen.dart';

class DonorDashboardScreen extends StatefulWidget {
  const DonorDashboardScreen({super.key});

  @override
  State<DonorDashboardScreen> createState() =>
      _DonorDashboardScreenState();
}

class _DonorDashboardScreenState extends State<DonorDashboardScreen> {

  int currentIndex = 0;

  final DonorProfileApiService _profileService =
  DonorProfileApiService();

  DonorProfileModel? donor;

  bool isLoading = true;
  @override
  void initState() {
    super.initState();
    loadDashboard();
  }

  Future<void> loadDashboard() async {
    try {
      donor = await _profileService.getProfile();
    } catch (e) {
      debugPrint(e.toString());
    }

    if (mounted) {
      setState(() {
        isLoading = false;
      });
    }
  }
  String formatBloodGroup(String? bloodGroup) {
    switch (bloodGroup) {
      case "A_POSITIVE":
        return "A+";
      case "A_NEGATIVE":
        return "A-";
      case "B_POSITIVE":
        return "B+";
      case "B_NEGATIVE":
        return "B-";
      case "AB_POSITIVE":
        return "AB+";
      case "AB_NEGATIVE":
        return "AB-";
      case "O_POSITIVE":
        return "O+";
      case "O_NEGATIVE":
        return "O-";
      default:
        return bloodGroup ?? "--";
    }
  }
  String getGreeting() {
    final hour = DateTime.now().hour;

    if (hour < 12) {
      return "Good Morning ☀️";
    } else if (hour < 17) {
      return "Good Afternoon 🌤️";
    } else {
      return "Good Evening 🌙";
    }
  }
@override
Widget build(BuildContext context) {

return Scaffold(

backgroundColor: const Color(0xffF7F7F7),

appBar: AppBar(

backgroundColor: const Color(0xffC62828),

elevation: 0,

centerTitle: true,

title: const Text(

"Smart Blood",

style: TextStyle(

color: Colors.white,

fontWeight: FontWeight.bold,

fontSize: 22,

),
),

actions: [

  IconButton(
    icon: const Icon(
      Icons.notifications_none,
      color: Colors.white,
    ),

    tooltip: "Notifications",

    onPressed: () async {

      await Navigator.push(
        context,
        MaterialPageRoute(
          builder: (_) =>
          const DonorNotificationScreen(),
        ),
      );
    },
  ),

  IconButton(
    icon: const Icon(
      Icons.logout,
      color: Colors.white,
    ),
    onPressed: () async {

      final shouldLogout = await showDialog<bool>(
        context: context,
        builder: (context) {
          return AlertDialog(
            shape: RoundedRectangleBorder(
              borderRadius: BorderRadius.circular(15),
            ),
            title: const Text("Logout"),
            content: const Text(
              "Are you sure you want to logout?",
            ),
            actions: [

              TextButton(
                onPressed: () {
                  Navigator.pop(context, false);
                },
                child: const Text("Cancel"),
              ),

              ElevatedButton(
                style: ElevatedButton.styleFrom(
                  backgroundColor: const Color(0xffC62828),
                ),
                onPressed: () {
                  Navigator.pop(context, true);
                },
                child: const Text(
                  "Logout",
                  style: TextStyle(color: Colors.white),
                ),
              ),

            ],
          );
        },
      );

      if (shouldLogout != true) return;

      await SecureStorageService.instance.clearSession();

      if (!mounted) return;

      Navigator.pushAndRemoveUntil(
        context,
        MaterialPageRoute(
          builder: (_) => const LoginScreen(),
        ),
            (route) => false,
      );
    },
  ),

],

),
  body: isLoading
      ? const Center(
    child: CircularProgressIndicator(
      color: Color(0xffC62828),
    ),
  )
      : RefreshIndicator(
    color: const Color(0xffC62828),
    onRefresh: loadDashboard,
    child: SingleChildScrollView(

child: Column(

children: [

//================ HEADER =================//

Container(

width: double.infinity,

padding: const EdgeInsets.all(20),

decoration: const BoxDecoration(

color: Color(0xffC62828),

borderRadius: BorderRadius.only(

bottomLeft: Radius.circular(35),

bottomRight: Radius.circular(35),

),

),

child: Column(

crossAxisAlignment: CrossAxisAlignment.start,

children: [

Row(

children: [
Container(
width: 72,
  height: 72,
  decoration: BoxDecoration(
    color: Colors.white,
    shape: BoxShape.circle,
    boxShadow: [
      BoxShadow(
        color: Colors.black.withValues(alpha: 0.15),
        blurRadius: 12,
        offset: const Offset(0, 5),
      ),
    ],
  ),
  child: const Icon(
    Icons.person,
    color: Color(0xffC62828),
    size: 38,
  ),
),

const SizedBox(width: 15),

Expanded(

child: Column(

crossAxisAlignment:

CrossAxisAlignment.start,

  children: [

    Text(
      getGreeting(),
      style: const TextStyle(
        color: Colors.white70,
        fontSize: 16,
        letterSpacing: 0.5,
      ),
    ),

  const SizedBox(height: 10),

  Text(
    donor?.fullName ?? "",
    maxLines: 1,
    overflow: TextOverflow.ellipsis,
    style: const TextStyle(
      color: Colors.white,
      fontWeight: FontWeight.bold,
      fontSize: 28,
      letterSpacing: 0.3,
    ),
  ),

  const SizedBox(height: 8),

  const Text(
    "Every donation saves lives ❤️",
    style: TextStyle(
      color: Colors.white70,
      fontSize: 15,
    ),
  ),


],

),

),

],

),

const SizedBox(height: 25),

Container(

padding: const EdgeInsets.all(18),

decoration: BoxDecoration(

color: Colors.white,

borderRadius: BorderRadius.circular(20),

),

  child: Row(
    children: [

      Expanded(
        child: Column(
          children: [

            const Icon(
              Icons.bloodtype,
              color: Color(0xffC62828),
              size: 30,
            ),

            const SizedBox(height: 8),

            Text(
              formatBloodGroup(donor?.bloodGroup),
              style: const TextStyle(
                fontSize: 22,
                fontWeight: FontWeight.bold,
              ),
            ),

            const SizedBox(height: 4),

            const Text(
              "Blood Group",
              style: TextStyle(
                color: Colors.grey,
              ),
            ),

          ],
        ),
      ),

      Container(
        width: 1,
        height: 70,
        color: Colors.grey.shade300,
      ),

      Expanded(
        child: Column(
          children: [

            Icon(
              donor?.available == true
                  ? Icons.check_circle
                  : Icons.cancel,
              color: donor?.available == true
                  ? Colors.green
                  : Colors.red,
              size: 30,
            ),

            const SizedBox(height: 8),

            Text(
              donor?.available == true
                  ? "Available"
                  : "Unavailable",
              style: const TextStyle(
                fontWeight: FontWeight.bold,
                fontSize: 16,
              ),
            ),

            const SizedBox(height: 4),

            const Text(
              "Status",
              style: TextStyle(
                color: Colors.grey,
              ),
            ),

          ],
        ),
      ),

      Container(
        width: 1,
        height: 70,
        color: Colors.grey.shade300,
      ),

      Expanded(
        child: Column(
          children: [

            const Icon(
              Icons.favorite,
              color: Colors.red,
              size: 30,
            ),

            const SizedBox(height: 8),

            Text(
              "${donor?.totalDonations ?? 0}".padLeft(2, '0'),
              style: const TextStyle(
                fontSize: 22,
                fontWeight: FontWeight.bold,
              ),
            ),

            const SizedBox(height: 4),

            const Text(
              "Donations",
              style: TextStyle(
                color: Colors.grey,
              ),
            ),

          ],
        ),
      ),

    ],
  ),

),

],

),

),

const SizedBox(height: 25),

const Padding(

padding: EdgeInsets.symmetric(horizontal: 18),

child: Align(

alignment: Alignment.centerLeft,

child: Text(

"Quick Actions",

style: TextStyle(

fontSize: 22,

fontWeight: FontWeight.bold,

),

),

),

),

const SizedBox(height: 20),

//========== QUICK ACTION GRID =========//

Padding(

padding: const EdgeInsets.symmetric(horizontal: 16),

child: GridView.count(

shrinkWrap: true,

physics: const NeverScrollableScrollPhysics(),

crossAxisCount: 2,

mainAxisSpacing: 15,

crossAxisSpacing: 15,

  childAspectRatio: 0.78,

children: [
  _actionCard(
    Icons.favorite,
    "Donate Blood",
    "Save Lives",
        () async {
      await Navigator.push(
        context,
        MaterialPageRoute(
          builder: (_) => const DonateBloodScreen(),
        ),
      );
    },
  ),

  _actionCard(

    Icons.warning,

    "Emergency",

    "Urgent Requests",

        () async {
      await Navigator.push(
        context,
        MaterialPageRoute(
          builder: (_) => const EmergencyRequestsScreen(),
        ),
      );
    },

  ),
  _actionCard(
    Icons.location_on,
    "Emergency Map",
    "Find Nearby Hospitals",
        () async {
      await Navigator.push(
        context,
        MaterialPageRoute(
          builder: (_) => const EmergencyMapScreen(),
        ),
      );
    },
  ),


_actionCard(

Icons.person,

"Profile",

"My Account",
      () async {
    await Navigator.push(
      context,
      MaterialPageRoute(
        builder: (_) => const DonorProfileScreen(),
      ),
    );
  },

),

],

),

),

const SizedBox(height: 30),
],
),
),
),

  bottomNavigationBar: const DonorBottomNavigation(
    currentIndex: 0,
  ),

);
}

//--------------------------------------------------
// QUICK ACTION CARD
//--------------------------------------------------

  Widget _actionCard(
      IconData icon,
      String title,
      String subtitle,
      Future<void> Function() onTap,
      ) {

  return InkWell(

    borderRadius: BorderRadius.circular(20),

    onTap: () async {
      await onTap();
    },

    child: Card(

      elevation: 4,

      shadowColor: Colors.black12,

      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(20),
      ),

      child: Padding(

        padding: const EdgeInsets.all(18),

        child: Column(

          mainAxisAlignment: MainAxisAlignment.center,

          children: [

            CircleAvatar(

              radius: 28,

              backgroundColor: const Color(0xffFDECEA),

              child: Icon(
                icon,
                color: const Color(0xffC62828),
                size: 30,
              ),

            ),

            const SizedBox(height: 12),

            Text(

              title,

              textAlign: TextAlign.center,

              style: const TextStyle(

                fontSize: 16,

                fontWeight: FontWeight.bold,

              ),

            ),

            const SizedBox(height: 8),

            Text(
              subtitle,
              textAlign: TextAlign.center,
              maxLines: 2,
              overflow: TextOverflow.ellipsis,
              style: const TextStyle(
                color: Colors.grey,
                fontSize: 13,
              ),
            ),

          ],

        ),

      ),

    ),

  );

}
}
