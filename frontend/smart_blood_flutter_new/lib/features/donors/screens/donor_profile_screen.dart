import 'package:flutter/material.dart';

import 'package:smart_blood_flutter_new/features/donors/models/donor_profile_model.dart';
import 'package:smart_blood_flutter_new/features/donors/services/donor_profile_api_service.dart';
import 'package:smart_blood_flutter_new/features/donors/widgets/donor_bottom_navigation.dart';
import 'package:smart_blood_flutter_new/features/donors/screens/edit_donor_profile_screen.dart';
import 'package:smart_blood_flutter_new/features/donors/models/availability_update_request.dart';
class DonorProfileScreen extends StatefulWidget {
  const DonorProfileScreen({super.key});  

  @override
  State<DonorProfileScreen> createState() => _DonorProfileScreenState();
}

class _DonorProfileScreenState extends State<DonorProfileScreen> {
final DonorProfileApiService _profileService = DonorProfileApiService();

DonorProfileModel? donor;

bool isLoading = true;
bool isUpdatingAvailability = false;
@override
void initState() {
super.initState();
loadProfile();
}

Future<void> loadProfile() async {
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
Future<void> _toggleAvailability(bool value) async {

  if (donor == null) return;

  setState(() {
    isUpdatingAvailability = true;
  });

  try {

    final updatedDonor =
    await _profileService.updateAvailability(
      AvailabilityUpdateRequest(
        available: value,
      ),
    );

    setState(() {
      donor = updatedDonor;
    });

    if (mounted) {
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(
          content: Text(
            value
                ? "You are now available to donate."
                : "You are now unavailable.",
          ),
          backgroundColor: Colors.green,
        ),
      );
    }

  } catch (e) {

    if (mounted) {
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(
          content: Text(e.toString()),
          backgroundColor: Colors.red,
        ),
      );
    }

  } finally {

    if (mounted) {
      setState(() {
        isUpdatingAvailability = false;
      });
    }

  }
}
@override
Widget build(BuildContext context) {
return Scaffold(
backgroundColor: const Color(0xffF7F7F7),

appBar: AppBar(
elevation: 0,
backgroundColor: const Color(0xffC62828),
centerTitle: true,
title: const Text(
"My Profile",
style: TextStyle(
color: Colors.white,
fontWeight: FontWeight.bold,
),
),
),

body: isLoading
? const Center(
child: CircularProgressIndicator(
color: Color(0xffC62828),
),
)
: SingleChildScrollView(
padding: const EdgeInsets.all(16),
child: Column(
children: [

/// =========================
/// PROFILE HEADER
/// =========================

Container(
width: double.infinity,
padding: const EdgeInsets.all(20),
decoration: BoxDecoration(
color: Colors.white,
borderRadius: BorderRadius.circular(20),
boxShadow: const [
BoxShadow(
color: Colors.black12,
blurRadius: 6,
offset: Offset(0, 2),
)
],
),
child: Column(
children: [
const CircleAvatar(
radius: 50,
backgroundColor: Color(0xffFDECEA),
child: Icon(
Icons.person,
size: 60,
color: Color(0xffC62828),
),
),

const SizedBox(height: 15),

Text(
donor?.fullName ?? "",
style: const TextStyle(
fontSize: 24,
fontWeight: FontWeight.bold,
),
),

const SizedBox(height: 8),

Text(
"Donor ID : DNR${donor?.id ?? ""}",
style: const TextStyle(
color: Colors.grey,
),
),

const SizedBox(height: 15),

Row(
mainAxisAlignment: MainAxisAlignment.center,
children: [

Container(
padding: const EdgeInsets.symmetric(
horizontal: 14,
vertical: 8,
),
decoration: BoxDecoration(
color: const Color(0xffFDECEA),
borderRadius: BorderRadius.circular(30),
),
child: Text(
"🩸 ${donor?.bloodGroup.replaceAll("_", " ") ?? ""}",
style: const TextStyle(
fontWeight: FontWeight.bold,
),
),
),

const SizedBox(width: 15),

Container(
padding: const EdgeInsets.symmetric(
horizontal: 14,
vertical: 8,
),
decoration: BoxDecoration(
color: donor?.available == true
? Colors.green.shade100
: Colors.red.shade100,
borderRadius: BorderRadius.circular(30),
),
child: Text(
donor?.available == true
? "🟢 Available"
: "🔴 Unavailable",
style: const TextStyle(
fontWeight: FontWeight.bold,
),
),
),
],
),

const SizedBox(height: 20),

SizedBox(
width: double.infinity,
child: ElevatedButton.icon(
style: ElevatedButton.styleFrom(
backgroundColor: const Color(0xffC62828),
padding: const EdgeInsets.symmetric(
vertical: 14,
),
),
  onPressed: () async {
    final updated = await Navigator.push(
      context,
      MaterialPageRoute(
        builder: (_) => EditDonorProfileScreen(
          donor: donor!,
        ),
      ),
    );

    if (updated == true) {
      await loadProfile();
    }
  },
icon: const Icon(
Icons.edit,
color: Colors.white,
),
label: const Text(
"Edit Profile",
style: TextStyle(
color: Colors.white,
),
),
),
),
],
),
),

const SizedBox(height: 20),

// Donation Reminder
Container(
width: double.infinity,
padding: const EdgeInsets.all(20),
decoration: BoxDecoration(
color: Colors.white,
borderRadius: BorderRadius.circular(20),
boxShadow: const [
BoxShadow(
color: Colors.black12,
blurRadius: 5,
),
],
),
child: Column(
crossAxisAlignment: CrossAxisAlignment.start,
children: [
const Row(
children: [
Icon(
Icons.person,
color: Color(0xffC62828),
),
SizedBox(width: 10),
Text(
"Personal Information",
style: TextStyle(
fontSize: 18,
fontWeight: FontWeight.bold,
),
),
],
),

const SizedBox(height: 20),

ListTile(
leading: const Icon(
Icons.person_outline,
color: Color(0xffC62828),
),
title: const Text("Full Name"),
subtitle: Text(donor?.fullName ?? ""),
),

const Divider(),

ListTile(
leading: const Icon(
Icons.email_outlined,
color: Color(0xffC62828),
),
title: const Text("Email"),
subtitle: Text(donor?.email ?? ""),
),

const Divider(),

ListTile(
leading: const Icon(
Icons.phone_outlined,
color: Color(0xffC62828),
),
title: const Text("Phone Number"),
    subtitle: Text(
      donor?.phoneNumber.isNotEmpty == true
          ? donor!.phoneNumber
          : "Not Provided",
    )
),

const Divider(),

ListTile(
leading: const Icon(
Icons.cake_outlined,
color: Color(0xffC62828),
),
title: const Text("Age"),
subtitle: Text("${donor?.age ?? 0} Years"),
),

const Divider(),

ListTile(
leading: const Icon(
Icons.female_outlined,
color: Color(0xffC62828),
),
title: const Text("Gender"),
subtitle: Text(donor?.gender ?? ""),
),

const Divider(),

ListTile(
leading: const Icon(
Icons.location_on_outlined,
color: Color(0xffC62828),
),
title: const Text("Address"),
subtitle: Text(
"${donor?.city ?? ""}, ${donor?.district ?? ""}, ${donor?.state ?? ""} - ${donor?.pincode ?? ""}",
),
),
],
),
),
  const SizedBox(height: 20),
Container(
width: double.infinity,
padding: const EdgeInsets.all(20),
decoration: BoxDecoration(
color: Colors.white,
borderRadius: BorderRadius.circular(20),
boxShadow: const [
BoxShadow(
color: Colors.black12,
blurRadius: 5,
),
],
),
child: Column(
crossAxisAlignment: CrossAxisAlignment.start,
children: [

const Row(
children: [

Icon(
Icons.bloodtype,
color: Color(0xffC62828),
),

SizedBox(width: 10),

Text(
"Medical Information",
style: TextStyle(
fontSize: 18,
fontWeight: FontWeight.bold,
),
),

],
),

const SizedBox(height: 20),

ListTile(
leading: const Icon(
Icons.bloodtype_outlined,
color: Color(0xffC62828),
),
title: const Text("Blood Group"),
subtitle: Text(
donor?.bloodGroup.replaceAll("_", " ") ?? "",
),
),

const Divider(),

ListTile(
leading: const Icon(
Icons.monitor_weight_outlined,
color: Color(0xffC62828),
),
title: const Text("Weight"),
subtitle: Text(
"${donor?.weight ?? 0} kg",
),
),

const Divider(),

ListTile(
leading: const Icon(
Icons.favorite,
color: Color(0xffC62828),
),
title: const Text("Hemoglobin Level"),
subtitle: Text(
"${donor?.hemoglobinLevel ?? 0} g/dL",
),
),

const Divider(),

ListTile(
leading: Icon(
donor?.eligible == true
? Icons.check_circle
: Icons.cancel,
color: donor?.eligible == true
? Colors.green
: Colors.red,
),
title: const Text("Eligibility Status"),
subtitle: Text(
donor?.eligible == true
? "Eligible to Donate"
: (donor?.eligibilityReason ??
"Currently Not Eligible"),
),
),

const Divider(),

  ListTile(
    leading: Icon(
      donor?.available == true
          ? Icons.toggle_on
          : Icons.toggle_off,
      color: donor?.available == true
          ? Colors.green
          : Colors.red,
      size: 32,
    ),
    title: const Text("Availability"),
    subtitle: Text(
      donor?.available == true
          ? "Available"
          : "Unavailable",
    ),
    trailing: isUpdatingAvailability
        ? const SizedBox(
      width: 24,
      height: 24,
      child: CircularProgressIndicator(
        strokeWidth: 2,
      ),
    )
        : Switch(
      value: donor?.available ?? false,
      activeColor: Colors.green,
      onChanged: _toggleAvailability,
    ),
  ),

],
),
),
  const SizedBox(height: 20),
Container(
width: double.infinity,
padding: const EdgeInsets.all(20),
decoration: BoxDecoration(
color: Colors.white,
borderRadius: BorderRadius.circular(20),
boxShadow: const [
BoxShadow(
color: Colors.black12,
blurRadius: 5,
),
],
),
child: Column(
crossAxisAlignment: CrossAxisAlignment.start,
children: [

const Row(
children: [

Icon(
Icons.bar_chart,
color: Color(0xffC62828),
),

SizedBox(width: 10),

Text(
"Donation Statistics",
style: TextStyle(
fontSize: 18,
fontWeight: FontWeight.bold,
),
),

],
),

const SizedBox(height: 20),

Row(
children: [

Expanded(
child: _statCard(
Icons.favorite,
"${donor?.totalDonations ?? 0}",
"Total Donations",
Colors.red,
),
),

const SizedBox(width: 12),

Expanded(
child: _statCard(
Icons.volunteer_activism,
"${donor?.successfulDonations ?? 0}",
"Successful Donations",
Colors.green,
),
),

],
),

const SizedBox(height: 15),

SizedBox(
width: double.infinity,
child: _statCard(
donor?.available == true
? Icons.check_circle
: Icons.cancel,
donor?.available == true
? "Available"
: "Unavailable",
"Current Status",
donor?.available == true
? Colors.green
: Colors.red,
),
),

],
),
),
],
),
),

  bottomNavigationBar: const DonorBottomNavigation(
    currentIndex: 3,
  ),
);
}

Widget _statCard(
    IconData icon,
    String value,
    String label,
    Color color,
    ) {
  return Container(
    padding: const EdgeInsets.all(16),
    decoration: BoxDecoration(
      color: color.withOpacity(0.08),
      borderRadius: BorderRadius.circular(15),
    ),
    child: Column(
      children: [
        Icon(
          icon,
          color: color,
          size: 32,
        ),
        const SizedBox(height: 10),
        Text(
          value,
          style: TextStyle(
            color: color,
            fontSize: 22,
            fontWeight: FontWeight.bold,
          ),
        ),
        const SizedBox(height: 5),
        Text(
          label,
          textAlign: TextAlign.center,
          style: const TextStyle(
            color: Colors.black54,
            fontSize: 13,
          ),
        ),
      ],
    ),
  );
}
}