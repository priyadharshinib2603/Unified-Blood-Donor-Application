
import 'package:flutter/material.dart';

import 'package:smart_blood_flutter_new/features/donors/models/donor_profile_model.dart';
import 'package:smart_blood_flutter_new/features/donors/models/update_donor_profile_request.dart';
import 'package:smart_blood_flutter_new/features/donors/services/donor_profile_api_service.dart';
import 'package:smart_blood_flutter_new/features/donors/screens/edit_donor_profile_screen.dart';

class EditDonorProfileScreen extends StatefulWidget {
final DonorProfileModel donor;

const EditDonorProfileScreen({
super.key,
required this.donor,
});

@override
State<EditDonorProfileScreen> createState() =>
_EditDonorProfileScreenState();
}

class _EditDonorProfileScreenState
extends State<EditDonorProfileScreen> {
final _formKey = GlobalKey<FormState>();

final DonorProfileApiService _profileService =
DonorProfileApiService();

bool isLoading = false;

// ===========================
// Text Editing Controllers
// ===========================

late TextEditingController fullNameController;
late TextEditingController phoneController;

late TextEditingController cityController;
late TextEditingController districtController;
late TextEditingController stateController;
late TextEditingController pincodeController;

late TextEditingController weightController;
late TextEditingController hemoglobinController;

bool available = false;

double latitude = 0.0;
double longitude = 0.0;

@override
void initState() {
super.initState();

final donor = widget.donor;

fullNameController =
TextEditingController(text: donor.fullName);

phoneController =
TextEditingController(text: donor.phoneNumber);

cityController =
TextEditingController(text: donor.city);

districtController =
TextEditingController(text: donor.district);

stateController =
TextEditingController(text: donor.state);

pincodeController =
TextEditingController(text: donor.pincode);

weightController =
TextEditingController(
text: donor.weight.toString(),
);

hemoglobinController =
TextEditingController(
text: donor.hemoglobinLevel.toString(),
);

available = donor.available;
}

@override
void dispose() {
fullNameController.dispose();
phoneController.dispose();

cityController.dispose();
districtController.dispose();
stateController.dispose();
pincodeController.dispose();

weightController.dispose();
hemoglobinController.dispose();

super.dispose();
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
"Edit Profile",
style: TextStyle(
color: Colors.white,
fontWeight: FontWeight.bold,
),
),
),

body: Form(
key: _formKey,
child: SingleChildScrollView(
padding: const EdgeInsets.all(16),
child: Column(
children: [

/// ==========================
/// PERSONAL INFORMATION
/// ==========================

_buildSectionCard(
title: "Personal Information",
icon: Icons.person,
child: Column(
children: [

TextFormField(
controller: fullNameController,
decoration: const InputDecoration(
labelText: "Full Name",
prefixIcon: Icon(Icons.person_outline),
),
validator: (value) =>
validateRequired(value, "Full Name"),
),

const SizedBox(height: 16),

TextFormField(
controller: phoneController,
keyboardType: TextInputType.phone,
decoration: const InputDecoration(
labelText: "Phone Number",
prefixIcon: Icon(Icons.phone),
),
validator: validatePhone,
),

],
),
),

const SizedBox(height: 20),

/// ==========================
/// ADDRESS
/// ==========================

_buildSectionCard(
title: "Address",
icon: Icons.location_on,
child: Column(
children: [

TextFormField(
controller: cityController,
decoration: const InputDecoration(
labelText: "City",
prefixIcon: Icon(Icons.location_city),
),
validator: (value) =>
validateRequired(value, "City"),
),

const SizedBox(height: 16),

TextFormField(
controller: districtController,
decoration: const InputDecoration(
labelText: "District",
prefixIcon: Icon(Icons.map),
),
validator: (value) =>
validateRequired(value, "District"),
),

const SizedBox(height: 16),

TextFormField(
controller: stateController,
decoration: const InputDecoration(
labelText: "State",
prefixIcon: Icon(Icons.public),
),
validator: (value) =>
validateRequired(value, "State"),
),

const SizedBox(height: 16),

TextFormField(
controller: pincodeController,
keyboardType: TextInputType.number,
decoration: const InputDecoration(
labelText: "Pincode",
prefixIcon: Icon(Icons.pin_drop),
),
validator: validatePincode,
),

],
),
),

const SizedBox(height: 20),

/// ==========================
/// MEDICAL INFORMATION
/// ==========================

_buildSectionCard(
title: "Medical Information",
icon: Icons.favorite,
child: Column(
children: [

TextFormField(
controller: weightController,
keyboardType: const TextInputType.numberWithOptions(
decimal: true,
),
decoration: const InputDecoration(
labelText: "Weight (kg)",
prefixIcon: Icon(Icons.monitor_weight),
),
validator: validateWeight,
),

const SizedBox(height: 16),

TextFormField(
controller: hemoglobinController,
keyboardType: const TextInputType.numberWithOptions(
decimal: true,
),
decoration: const InputDecoration(
labelText: "Hemoglobin Level",
prefixIcon: Icon(Icons.bloodtype),
),

// IMPORTANT:
// This validator prevents 0.0 from being
// sent to the backend.
validator: validateHemoglobin,
),

],
),
),

const SizedBox(height: 20),

/// ==========================
/// AVAILABILITY
/// ==========================

Container(
padding: const EdgeInsets.all(20),
decoration: BoxDecoration(
color: Colors.white,
borderRadius: BorderRadius.circular(18),
boxShadow: const [
BoxShadow(
color: Colors.black12,
blurRadius: 5,
),
],
),
child: SwitchListTile(
activeColor: const Color(0xffC62828),
value: available,
title: const Text(
"Available for Donation",
style: TextStyle(
fontWeight: FontWeight.bold,
),
),
subtitle: Text(
available
? "Currently Available"
    : "Currently Unavailable",
),
onChanged: (value) {
setState(() {
available = value;
});
},
),
),

const SizedBox(height: 30),

/// ==========================
/// BUTTONS
/// ==========================

SizedBox(
width: double.infinity,
height: 52,
child: ElevatedButton.icon(
style: ElevatedButton.styleFrom(
backgroundColor: const Color(0xffC62828),
),
onPressed: isLoading
? null
    : _saveProfile,
icon: isLoading
? const SizedBox(
width: 22,
height: 22,
child: CircularProgressIndicator(
strokeWidth: 2,
color: Colors.white,
),
)
    : const Icon(
Icons.save,
color: Colors.white,
),
label: Text(
isLoading
? "Saving..."
    : "Save Changes",
style: const TextStyle(
color: Colors.white,
fontSize: 16,
),
),
),
),

const SizedBox(height: 15),

SizedBox(
width: double.infinity,
height: 50,
child: OutlinedButton(
onPressed: () {
Navigator.pop(context);
},
child: const Text(
"Cancel",
),
),
),

],
),
),
),
);
}

// ==========================
// Save Profile
// ==========================

Future<void> _saveProfile() async {
if (!_formKey.currentState!.validate()) {
return;
}

setState(() {
isLoading = true;
});

try {
final request = UpdateDonorProfileRequest(
fullName: fullNameController.text.trim(),
phoneNumber: phoneController.text.trim(),
city: cityController.text.trim(),
district: districtController.text.trim(),
state: stateController.text.trim(),
pincode: pincodeController.text.trim(),
weight: double.parse(weightController.text.trim()),
hemoglobinLevel:
double.parse(hemoglobinController.text.trim()),
available: available,
latitude: latitude,
longitude: longitude,
);

await _profileService.updateProfile(request);

if (!mounted) return;

ScaffoldMessenger.of(context).showSnackBar(
const SnackBar(
backgroundColor: Colors.green,
content: Text(
"Profile updated successfully.",
),
),
);

Navigator.pop(context, true);
} catch (e) {
if (!mounted) return;

ScaffoldMessenger.of(context).showSnackBar(
SnackBar(
backgroundColor: Colors.red,
content: Text(
e.toString(),
),
),
);
} finally {
if (mounted) {
setState(() {
isLoading = false;
});
}
}
}

// ==========================
// Section Card
// ==========================

Widget _buildSectionCard({
required String title,
required IconData icon,
required Widget child,
}) {
return Container(
width: double.infinity,
padding: const EdgeInsets.all(20),
decoration: BoxDecoration(
color: Colors.white,
borderRadius: BorderRadius.circular(18),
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

Row(
children: [

Icon(
icon,
color: const Color(0xffC62828),
),

const SizedBox(width: 10),

Text(
title,
style: const TextStyle(
fontSize: 18,
fontWeight: FontWeight.bold,
),
),

],
),

const SizedBox(height: 20),

child,

],
),
);
}

// ==========================
// Validators
// ==========================

String? validateRequired(
String? value,
String fieldName,
) {
if (value == null || value.trim().isEmpty) {
return "$fieldName is required";
}

return null;
}

String? validatePhone(String? value) {
if (value == null || value.trim().isEmpty) {
return "Phone Number is required";
}

if (!RegExp(r'^[0-9]{10}$').hasMatch(value.trim())) {
return "Enter a valid 10-digit phone number";
}

return null;
}

String? validatePincode(String? value) {
if (value == null || value.trim().isEmpty) {
return "Pincode is required";
}

if (!RegExp(r'^[0-9]{6}$').hasMatch(value.trim())) {
return "Enter a valid 6-digit pincode";
}

return null;
}

String? validateWeight(String? value) {
if (value == null || value.trim().isEmpty) {
return "Weight is required";
}

final weight = double.tryParse(value.trim());

if (weight == null || weight < 50) {
return "Weight must be at least 50 kg";
}

return null;
}

String? validateHemoglobin(String? value) {
if (value == null || value.trim().isEmpty) {
return "Hemoglobin Level is required";
}

final hb = double.tryParse(value.trim());

if (hb == null) {
return "Enter a valid hemoglobin level";
}

if (hb < 0.1) {
return "Hemoglobin Level must be at least 0.1";
}

return null;
}
}