  import 'package:flutter/material.dart';
  import 'package:provider/provider.dart';
  import 'package:geolocator/geolocator.dart';

  import '../../auth/models/hospital_register_request.dart';
  import '../../auth/providers/auth_provider.dart';

  class HospitalRegisterScreen extends StatefulWidget {
    const HospitalRegisterScreen({super.key});

    @override
    State<HospitalRegisterScreen> createState() =>
        _HospitalRegisterScreenState();
  }

  class _HospitalRegisterScreenState
      extends State<HospitalRegisterScreen> {

  // ==========================================
  // Form Key
  // ==========================================

  final _formKey = GlobalKey<FormState>();

  // ==========================================
  // Loading States
  // ==========================================

  bool _isLoading = false;

  bool _isGettingLocation = false;

  // ==========================================
  // Basic Hospital Information
  // ==========================================

  final TextEditingController _hospitalNameController =
  TextEditingController();

  final TextEditingController _licenseNumberController =
  TextEditingController();

  String _hospitalType = "GOVERNMENT";

  // ==========================================
  // Contact Information
  // ==========================================

  final TextEditingController _emailController =
  TextEditingController();

  final TextEditingController _phoneController =
  TextEditingController();

  final TextEditingController _emergencyContactController =
  TextEditingController();

  // ==========================================
  // Address Information
  // ==========================================

  final TextEditingController _addressController =
  TextEditingController();

  final TextEditingController _districtController =
  TextEditingController();

  final TextEditingController _cityController =
  TextEditingController();

  final TextEditingController _stateController =
  TextEditingController();

  final TextEditingController _pincodeController =
  TextEditingController();

  // ==========================================
  // GPS Location
  // ==========================================

  double? _latitude;

  double? _longitude;

  bool _locationObtained = false;

  // ==========================================
  // Hospital Facilities
  // ==========================================

  bool _traumaCenter = false;

  bool _icuAvailable = false;

  bool _organDonationCenter = false;

  bool _acceptsEmergencyRequests = true;

  bool _is24x7Available = true;

  // ==========================================
  // Capacity Information
  // ==========================================

  final TextEditingController _totalBedsController =
  TextEditingController(text: "0");

  final TextEditingController _icuBedsController =
  TextEditingController(text: "0");

  // ==========================================
  // Authentication
  // ==========================================

  final TextEditingController _passwordController =
  TextEditingController();

  final TextEditingController _confirmPasswordController =
  TextEditingController();

  bool _obscurePassword = true;

  bool _obscureConfirmPassword = true;

  // ==========================================
  // Hospital Types
  // ==========================================

  final List<String> _hospitalTypes = [
  "GOVERNMENT",
  "PRIVATE",
  "TRUST",
  "MEDICAL_COLLEGE",
  "MULTISPECIALITY",
  "PRIMARY_HEALTH_CENTER",
  "COMMUNITY_HEALTH_CENTER",
  "DISTRICT_HOSPITAL",
  "SPECIALITY",
  "OTHER",
  ];

  // ==========================================
  // Dispose Controllers
  // ==========================================

  @override
  void dispose() {
  _hospitalNameController.dispose();
  _licenseNumberController.dispose();

  _emailController.dispose();
  _phoneController.dispose();
  _emergencyContactController.dispose();

  _addressController.dispose();
  _districtController.dispose();
  _cityController.dispose();
  _stateController.dispose();
  _pincodeController.dispose();

  _totalBedsController.dispose();
  _icuBedsController.dispose();

  _passwordController.dispose();
  _confirmPasswordController.dispose();

  super.dispose();
  }

  // ==========================================
  // Get Current GPS Location
  // ==========================================

  Future<void> _getCurrentLocation() async {
  setState(() {
  _isGettingLocation = true;
  });

  try {
  // ------------------------------------------
  // Check whether location service is enabled
  // ------------------------------------------

  bool serviceEnabled =
  await Geolocator.isLocationServiceEnabled();

  if (!serviceEnabled) {
  throw Exception(
  "Location services are disabled. "
  "Please turn on your device location.",
  );
  }

  // ------------------------------------------
  // Check location permission
  // ------------------------------------------

  LocationPermission permission =
  await Geolocator.checkPermission();

  if (permission == LocationPermission.denied) {
  permission =
  await Geolocator.requestPermission();

  if (permission == LocationPermission.denied) {
  throw Exception(
  "Location permission was denied.",
  );
  }
  }

  // ------------------------------------------
  // Permanently denied
  // ------------------------------------------

  if (permission ==
  LocationPermission.deniedForever) {
  throw Exception(
  "Location permission is permanently denied. "
  "Please enable it from app settings.",
  );
  }

  // ------------------------------------------
  // Get current position
  // ------------------------------------------

    final position = await Geolocator.getCurrentPosition(
      desiredAccuracy: LocationAccuracy.high,
    );

  // ------------------------------------------
  // Store coordinates
  // ------------------------------------------

  setState(() {
  _latitude = position.latitude;
  _longitude = position.longitude;

  _locationObtained = true;
  });

  if (!mounted) return;

  ScaffoldMessenger.of(context).showSnackBar(
  const SnackBar(
  content: Text(
  "Current hospital location obtained successfully.",
  ),
  backgroundColor: Colors.green,
  ),
  );
  } catch (e) {
  if (!mounted) return;

  ScaffoldMessenger.of(context).showSnackBar(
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
  if (mounted) {
  setState(() {
  _isGettingLocation = false;
  });
  }
  }
  }
  // ==========================================
  // Register Hospital
  // ==========================================

  Future<void> _registerHospital() async {
    print("========== REGISTER HOSPITAL BUTTON CLICKED ==========");
  // ------------------------------------------
  // Validate Form
  // ------------------------------------------

  if (!_formKey.currentState!.validate()) {
  return;
  }

  // ------------------------------------------
  // Check GPS Location
  // ------------------------------------------

  if (!_locationObtained ||
  _latitude == null ||
  _longitude == null) {
  ScaffoldMessenger.of(context).showSnackBar(
  const SnackBar(
  content: Text(
  "Please get the hospital's current location before registering.",
  ),
  backgroundColor: Colors.orange,
  ),
  );

  return;
  }

  // ------------------------------------------
  // Parse Capacity Values
  // ------------------------------------------

  final int? totalBeds =
  int.tryParse(_totalBedsController.text.trim());

  final int? icuBeds =
  int.tryParse(_icuBedsController.text.trim());

  if (totalBeds == null || totalBeds < 0) {
  ScaffoldMessenger.of(context).showSnackBar(
  const SnackBar(
  content: Text(
  "Please enter a valid total bed count.",
  ),
  backgroundColor: Colors.red,
  ),
  );

  return;
  }

  if (icuBeds == null || icuBeds < 0) {
  ScaffoldMessenger.of(context).showSnackBar(
  const SnackBar(
  content: Text(
  "Please enter a valid ICU bed count.",
  ),
  backgroundColor: Colors.red,
  ),
  );

  return;
  }

  // ------------------------------------------
  // Check ICU Beds
  // ------------------------------------------

  if (icuBeds > totalBeds) {
  ScaffoldMessenger.of(context).showSnackBar(
  const SnackBar(
  content: Text(
  "ICU beds cannot be greater than total beds.",
  ),
  backgroundColor: Colors.red,
  ),
  );

  return;
  }

  // ------------------------------------------
  // Start Loading
  // ------------------------------------------

  setState(() {
  _isLoading = true;
  });

  try {
  // ------------------------------------------
  // Create Hospital Registration Request
  // ------------------------------------------

  final request = HospitalRegisterRequest(

  // ==========================================
  // Basic Hospital Information
  // ==========================================

  hospitalName:
  _hospitalNameController.text.trim(),

  hospitalType:
  _hospitalType,

  licenseNumber:
  _licenseNumberController.text.trim(),

  // ==========================================
  // Contact Information
  // ==========================================

  email:
  _emailController.text.trim(),

  phoneNumber:
  _phoneController.text.trim(),

  emergencyContact:
  _emergencyContactController.text.trim(),

  // ==========================================
  // Address Information
  // ==========================================

  address:
  _addressController.text.trim(),

  district:
  _districtController.text.trim(),

  city:
  _cityController.text.trim(),

  state:
  _stateController.text.trim(),

  pincode:
  _pincodeController.text.trim(),

  // ==========================================
  // GPS Location
  // ==========================================

  latitude:
  _latitude!,

  longitude:
  _longitude!,

  // ==========================================
  // Hospital Facilities
  // ==========================================

  traumaCenter:
  _traumaCenter,

  icuAvailable:
  _icuAvailable,

  organDonationCenter:
  _organDonationCenter,

  acceptsEmergencyRequests:
  _acceptsEmergencyRequests,

  is24x7Available:
  _is24x7Available,

  // ==========================================
  // Capacity Information
  // ==========================================

  totalBeds:
  totalBeds,

  icuBeds:
  icuBeds,

  // ==========================================
  // Authentication
  // ==========================================

  password:
  _passwordController.text,

  confirmPassword:
  _confirmPasswordController.text,
  );

  // ------------------------------------------
  // Send Registration Request
  // ------------------------------------------
    print("========== SENDING HOSPITAL REGISTRATION ==========");
    print(request.toJson());
  await context
  .read<AuthProvider>()
  .registerHospital(request);

  // ------------------------------------------
  // Check Widget
  // ------------------------------------------

  if (!mounted) return;

  // ------------------------------------------
  // Success Message
  // ------------------------------------------

  ScaffoldMessenger.of(context).showSnackBar(
  const SnackBar(
  content: Text(
  "Hospital registered successfully.",
  ),
  backgroundColor: Colors.green,
  ),
  );

  // ------------------------------------------
  // Return to Previous Screen
  // ------------------------------------------

  Navigator.pop(context);

  } catch (e) {
  // ------------------------------------------
  // Registration Error
  // ------------------------------------------

  if (!mounted) return;

  ScaffoldMessenger.of(context).showSnackBar(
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
  // ------------------------------------------
  // Stop Loading
  // ------------------------------------------

  if (mounted) {
  setState(() {
  _isLoading = false;
  });
  }
  }
  }
  @override
  Widget build(BuildContext context) {
  return Scaffold(
  appBar: AppBar(
  title: const Text(
  "Hospital Registration",
  ),
  centerTitle: true,
  ),

  body: SafeArea(
  child: Form(
  key: _formKey,
  child: SingleChildScrollView(
  padding: const EdgeInsets.all(16),
  child: Column(
  crossAxisAlignment: CrossAxisAlignment.start,
  children: [

  // ==========================================
  // Page Introduction
  // ==========================================

  const Text(
  "Register Hospital",
  style: TextStyle(
  fontSize: 24,
  fontWeight: FontWeight.bold,
  ),
  ),

  const SizedBox(height: 8),

  Text(
  "Enter the hospital information below to create "
  "your hospital account.",
  style: TextStyle(
  fontSize: 14,
  color: Colors.grey.shade700,
  ),
  ),

  const SizedBox(height: 25),

  // ==========================================
  // Basic Hospital Information
  // ==========================================

  const Text(
  "Basic Hospital Information",
  style: TextStyle(
  fontSize: 18,
  fontWeight: FontWeight.bold,
  ),
  ),

  const SizedBox(height: 15),

  // Hospital Name
  TextFormField(
  controller: _hospitalNameController,
  textInputAction: TextInputAction.next,
  decoration: const InputDecoration(
  labelText: "Hospital Name",
  hintText: "Enter hospital name",
  prefixIcon: Icon(
  Icons.local_hospital,
  ),
  border: OutlineInputBorder(),
  ),
  validator: (value) {
  if (value == null ||
  value.trim().isEmpty) {
  return "Hospital name is required";
  }

  return null;
  },
  ),

  const SizedBox(height: 15),

  // Hospital Type
  DropdownButtonFormField<String>(
  value: _hospitalType,
  decoration: const InputDecoration(
  labelText: "Hospital Type",
  prefixIcon: Icon(
  Icons.category,
  ),
  border: OutlineInputBorder(),
  ),
  items: _hospitalTypes.map(
  (type) {
  return DropdownMenuItem<String>(
  value: type,
  child: Text(
  type.replaceAll("_", " "),
  ),
  );
  },
  ).toList(),
  onChanged: (value) {
  if (value == null) return;

  setState(() {
  _hospitalType = value;
  });
  },
  ),

  const SizedBox(height: 15),

  // License Number
  TextFormField(
  controller: _licenseNumberController,
  textInputAction: TextInputAction.next,
  decoration: const InputDecoration(
  labelText: "License Number",
  hintText: "Enter hospital license number",
  prefixIcon: Icon(
  Icons.badge_outlined,
  ),
  border: OutlineInputBorder(),
  ),
  validator: (value) {
  if (value == null ||
  value.trim().isEmpty) {
  return "License number is required";
  }

  return null;
  },
  ),

  const SizedBox(height: 25),

  // ==========================================
  // Contact Information
  // ==========================================

  const Text(
  "Contact Information",
  style: TextStyle(
  fontSize: 18,
  fontWeight: FontWeight.bold,
  ),
  ),

  const SizedBox(height: 15),

  // Email
  TextFormField(
  controller: _emailController,
  keyboardType:
  TextInputType.emailAddress,
  textInputAction: TextInputAction.next,
  decoration: const InputDecoration(
  labelText: "Email",
  hintText: "Enter hospital email",
  prefixIcon: Icon(
  Icons.email_outlined,
  ),
  border: OutlineInputBorder(),
  ),
  validator: (value) {
  if (value == null ||
  value.trim().isEmpty) {
  return "Email is required";
  }

  final emailRegex = RegExp(
  r'^[^@\s]+@[^@\s]+\.[^@\s]+$',
  );

  if (!emailRegex.hasMatch(
  value.trim(),
  )) {
  return "Enter a valid email address";
  }

  return null;
  },
  ),

  const SizedBox(height: 15),

  // Phone Number
  TextFormField(
  controller: _phoneController,
  keyboardType: TextInputType.phone,
  textInputAction: TextInputAction.next,
  maxLength: 10,
  decoration: const InputDecoration(
  labelText: "Phone Number",
  hintText: "Enter 10-digit phone number",
  prefixIcon: Icon(
  Icons.phone_outlined,
  ),
  border: OutlineInputBorder(),
  counterText: "",
  ),
  validator: (value) {
  if (value == null ||
  value.trim().isEmpty) {
  return "Phone number is required";
  }

  if (!RegExp(
  r'^[6-9][0-9]{9}$',
  ).hasMatch(value.trim())) {
  return "Enter a valid 10-digit mobile number";
  }

  return null;
  },
  ),

  const SizedBox(height: 15),

  // Emergency Contact
  TextFormField(
  controller:
  _emergencyContactController,
  keyboardType: TextInputType.phone,
  textInputAction: TextInputAction.next,
  maxLength: 10,
  decoration: const InputDecoration(
  labelText: "Emergency Contact",
  hintText:
  "Enter emergency contact number",
  prefixIcon: Icon(
  Icons.emergency_outlined,
  ),
  border: OutlineInputBorder(),
  counterText: "",
  ),
    validator: (value) {
      final emergencyContact = value?.trim() ?? "";

      // Optional field
      if (emergencyContact.isEmpty) {
        return null;
      }

      if (!RegExp(
        r'^[6-9][0-9]{9}$',
      ).hasMatch(emergencyContact)) {
        return "Enter a valid 10-digit mobile number";
      }

      return null;
    },
  ),

  const SizedBox(height: 25),

  // ==========================================
  // Address Information
  // ==========================================

  const Text(
  "Address Information",
  style: TextStyle(
  fontSize: 18,
  fontWeight: FontWeight.bold,
  ),
  ),

  const SizedBox(height: 15),

  // Address
  TextFormField(
  controller: _addressController,
  textInputAction: TextInputAction.next,
  maxLines: 2,
  decoration: const InputDecoration(
  labelText: "Address",
  hintText: "Enter complete hospital address",
  prefixIcon: Icon(
  Icons.location_on_outlined,
  ),
  border: OutlineInputBorder(),
  ),
  validator: (value) {
  if (value == null ||
  value.trim().isEmpty) {
  return "Address is required";
  }

  return null;
  },
  ),

  const SizedBox(height: 15),

  // District
  TextFormField(
  controller: _districtController,
  textInputAction: TextInputAction.next,
  decoration: const InputDecoration(
  labelText: "District",
  hintText: "Enter district",
  prefixIcon: Icon(
  Icons.map_outlined,
  ),
  border: OutlineInputBorder(),
  ),
  validator: (value) {
  if (value == null ||
  value.trim().isEmpty) {
  return "District is required";
  }

  return null;
  },
  ),

  const SizedBox(height: 15),

  // City
  TextFormField(
  controller: _cityController,
  textInputAction: TextInputAction.next,
  decoration: const InputDecoration(
  labelText: "City",
  hintText: "Enter city",
  prefixIcon: Icon(
  Icons.location_city_outlined,
  ),
  border: OutlineInputBorder(),
  ),
  validator: (value) {
  if (value == null ||
  value.trim().isEmpty) {
  return "City is required";
  }

  return null;
  },
  ),

  const SizedBox(height: 15),

  // State
  TextFormField(
  controller: _stateController,
  textInputAction: TextInputAction.next,
  decoration: const InputDecoration(
  labelText: "State",
  hintText: "Enter state",
  prefixIcon: Icon(
  Icons.public,
  ),
  border: OutlineInputBorder(),
  ),
  validator: (value) {
  if (value == null ||
  value.trim().isEmpty) {
  return "State is required";
  }

  return null;
  },
  ),

  const SizedBox(height: 15),

  // Pincode
  TextFormField(
  controller: _pincodeController,
  keyboardType: TextInputType.number,
  textInputAction: TextInputAction.next,
  maxLength: 6,
  decoration: const InputDecoration(
  labelText: "Pincode",
  hintText: "Enter 6-digit pincode",
  prefixIcon: Icon(
  Icons.pin_drop_outlined,
  ),
  border: OutlineInputBorder(),
  counterText: "",
  ),
  validator: (value) {
  if (value == null ||
  value.trim().isEmpty) {
  return "Pincode is required";
  }

  if (!RegExp(
  r'^[1-9][0-9]{5}$',
  ).hasMatch(value.trim())) {
  return "Enter a valid 6-digit pincode";
  }

  return null;
  },
  ),

  const SizedBox(height: 25),

  // ==========================================
  // Automatic GPS Location
  // ==========================================

  const Text(
  "Hospital Location",
  style: TextStyle(
  fontSize: 18,
  fontWeight: FontWeight.bold,
  ),
  ),

  const SizedBox(height: 8),

  Text(
  "Your hospital's current location will be "
  "automatically detected using GPS.",
  style: TextStyle(
  fontSize: 14,
  color: Colors.grey.shade700,
  ),
  ),

  const SizedBox(height: 15),

  Container(
  width: double.infinity,
  padding: const EdgeInsets.all(16),
  decoration: BoxDecoration(
  color: _locationObtained
  ? Colors.green.shade50
  : Colors.grey.shade100,
  borderRadius:
  BorderRadius.circular(12),
  border: Border.all(
  color: _locationObtained
  ? Colors.green
  : Colors.grey.shade300,
  ),
  ),
  child: Column(
  children: [

  Icon(
  _locationObtained
  ? Icons.location_on
  : Icons.location_off,
  size: 40,
  color: _locationObtained
  ? Colors.green
  : Colors.grey,
  ),

  const SizedBox(height: 10),

  Text(
  _locationObtained
  ? "Location detected"
  : "Location not detected",
  style: TextStyle(
  fontSize: 16,
  fontWeight:
  FontWeight.bold,
  color: _locationObtained
  ? Colors.green.shade700
  : Colors.grey.shade700,
  ),
  ),

  if (_locationObtained) ...[
  const SizedBox(height: 8),

  Text(
  "Latitude: ${_latitude!.toStringAsFixed(6)}",
  style: const TextStyle(
  fontSize: 13,
  ),
  ),

  Text(
  "Longitude: ${_longitude!.toStringAsFixed(6)}",
  style: const TextStyle(
  fontSize: 13,
  ),
  ),
  ],

  const SizedBox(height: 15),

  SizedBox(
  width: double.infinity,
  child: ElevatedButton.icon(
  onPressed:
  _isGettingLocation
  ? null
  : _getCurrentLocation,
  icon: _isGettingLocation
  ? const SizedBox(
  width: 20,
  height: 20,
  child:
  CircularProgressIndicator(
  strokeWidth: 2,
  color: Colors.white,
  ),
  )
  : const Icon(
  Icons.my_location,
  ),
  label: Text(
  _isGettingLocation
  ? "Getting Location..."
  : _locationObtained
  ? "Update Current Location"
  : "Get Current Location",
  ),
  ),
  ),
  ],
  ),
  ),

  const SizedBox(height: 25),

  // ==========================================
  // Hospital Capacity
  // ==========================================

  const Text(
  "Hospital Capacity",
  style: TextStyle(
  fontSize: 18,
  fontWeight: FontWeight.bold,
  ),
  ),

  const SizedBox(height: 8),

  Text(
  "Enter the current bed capacity of the hospital.",
  style: TextStyle(
  fontSize: 14,
  color: Colors.grey.shade700,
  ),
  ),

  const SizedBox(height: 15),

  // Total Beds
  TextFormField(
  controller: _totalBedsController,
  keyboardType: TextInputType.number,
  textInputAction: TextInputAction.next,
  decoration: const InputDecoration(
  labelText: "Total Beds",
  hintText: "Enter total number of beds",
  prefixIcon: Icon(
  Icons.bed,
  ),
  border: OutlineInputBorder(),
  ),
  validator: (value) {
  if (value == null ||
  value.trim().isEmpty) {
  return "Total beds is required";
  }

  final beds =
  int.tryParse(value.trim());

  if (beds == null || beds < 0) {
  return "Enter a valid bed count";
  }

  return null;
  },
  ),

  const SizedBox(height: 15),

  // ICU Beds
  TextFormField(
  controller: _icuBedsController,
  keyboardType: TextInputType.number,
  textInputAction: TextInputAction.next,
  decoration: const InputDecoration(
  labelText: "ICU Beds",
  hintText: "Enter number of ICU beds",
  prefixIcon: Icon(
  Icons.monitor_heart,
  ),
  border: OutlineInputBorder(),
  ),
  validator: (value) {
  if (value == null ||
  value.trim().isEmpty) {
  return "ICU beds is required";
  }

  final beds =
  int.tryParse(value.trim());

  if (beds == null || beds < 0) {
  return "Enter a valid ICU bed count";
  }

  return null;
  },
  ),

  const SizedBox(height: 25),
  // ==========================================
  // Hospital Facilities
  // ==========================================

  const Text(
  "Hospital Facilities",
  style: TextStyle(
  fontSize: 18,
  fontWeight: FontWeight.bold,
  ),
  ),

  const SizedBox(height: 15),

  // Trauma Center
  _buildSwitchTile(
  title: "Trauma Center",
  subtitle:
  "Does the hospital have a trauma center?",
  icon: Icons.emergency,
  value: _traumaCenter,
  onChanged: (value) {
  setState(() {
  _traumaCenter = value;
  });
  },
  ),

  const SizedBox(height: 10),

  // ICU
  _buildSwitchTile(
  title: "ICU Available",
  subtitle:
  "Does the hospital have ICU facilities?",
  icon: Icons.monitor_heart,
  value: _icuAvailable,
  onChanged: (value) {
  setState(() {
  _icuAvailable = value;
  });
  },
  ),

  const SizedBox(height: 10),

  // Organ Donation
  _buildSwitchTile(
  title: "Organ Donation Center",
  subtitle:
  "Does the hospital support organ donation?",
  icon: Icons.volunteer_activism,
  value: _organDonationCenter,
  onChanged: (value) {
  setState(() {
  _organDonationCenter = value;
  });
  },
  ),

  const SizedBox(height: 10),

  // Emergency Requests
  _buildSwitchTile(
  title: "Accept Emergency Requests",
  subtitle:
  "Can the hospital receive emergency blood requests?",
  icon: Icons.priority_high,
  value: _acceptsEmergencyRequests,
  onChanged: (value) {
  setState(() {
  _acceptsEmergencyRequests = value;
  });
  },
  ),

  const SizedBox(height: 10),

  // 24x7 Availability
  _buildSwitchTile(
  title: "24 × 7 Availability",
  subtitle:
  "Is the hospital available 24 hours a day?",
  icon: Icons.access_time,
  value: _is24x7Available,
  onChanged: (value) {
  setState(() {
  _is24x7Available = value;
  });
  },
  ),

  const SizedBox(height: 25),
  // ==========================================
  // Authentication Information
  // ==========================================

  const Text(
  "Account Security",
  style: TextStyle(
  fontSize: 18,
  fontWeight: FontWeight.bold,
  ),
  ),

  const SizedBox(height: 15),

  // Password
  TextFormField(
  controller: _passwordController,
  obscureText: _obscurePassword,
  textInputAction: TextInputAction.next,
  decoration: InputDecoration(
  labelText: "Password",
  hintText: "Enter password",
  prefixIcon: const Icon(
  Icons.lock_outline,
  ),
  suffixIcon: IconButton(
  onPressed: () {
  setState(() {
  _obscurePassword =
  !_obscurePassword;
  });
  },
  icon: Icon(
  _obscurePassword
  ? Icons.visibility
  : Icons.visibility_off,
  ),
  ),
  border: const OutlineInputBorder(),
  ),
  validator: (value) {
  if (value == null ||
  value.isEmpty) {
  return "Password is required";
  }

  if (value.length < 8) {
  return "Password must be at least 8 characters";
  }

  return null;
  },
  ),

  const SizedBox(height: 15),

  // Confirm Password
  TextFormField(
  controller:
  _confirmPasswordController,
  obscureText: _obscureConfirmPassword,
  textInputAction:
  TextInputAction.done,
  decoration: InputDecoration(
  labelText: "Confirm Password",
  hintText: "Re-enter password",
  prefixIcon: const Icon(
  Icons.lock_reset_outlined,
  ),
  suffixIcon: IconButton(
  onPressed: () {
  setState(() {
  _obscureConfirmPassword =
  !_obscureConfirmPassword;
  });
  },
  icon: Icon(
  _obscureConfirmPassword
  ? Icons.visibility
  : Icons.visibility_off,
  ),
  ),
  border: const OutlineInputBorder(),
  ),
  validator: (value) {
  if (value == null ||
  value.isEmpty) {
  return "Confirm password is required";
  }

  if (value !=
  _passwordController.text) {
  return "Passwords do not match";
  }

  return null;
  },
  ),

  const SizedBox(height: 30),

  // ==========================================
  // Register Hospital Button
  // ==========================================

  SizedBox(
  width: double.infinity,
  height: 55,
  child: ElevatedButton(
  onPressed:
  _isLoading
  ? null
  : _registerHospital,
  style: ElevatedButton.styleFrom(
  backgroundColor:
  const Color(0xffC62828),
  foregroundColor: Colors.white,
  disabledBackgroundColor:
  Colors.grey.shade400,
  shape:
  RoundedRectangleBorder(
  borderRadius:
  BorderRadius.circular(14),
  ),
  ),
  child: _isLoading
  ? const SizedBox(
  width: 24,
  height: 24,
  child:
  CircularProgressIndicator(
  strokeWidth: 2.5,
  color: Colors.white,
  ),
  )
  : const Row(
  mainAxisAlignment:
  MainAxisAlignment.center,
  children: [
  Icon(
  Icons
  .local_hospital_outlined,
  ),
  SizedBox(width: 10),
  Text(
  "Register Hospital",
  style: TextStyle(
  fontSize: 16,
  fontWeight:
  FontWeight.bold,
  ),
  ),
  ],
  ),
  ),
  ),

  const SizedBox(height: 30),

  // ==========================================
  // Registration Note
  // ==========================================

  Center(
  child: Text(
  "By registering, the hospital agrees to provide "
  "accurate information.",
  textAlign: TextAlign.center,
  style: TextStyle(
  fontSize: 12,
  color: Colors.grey.shade600,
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
  // ==========================================
  // Facility Switch Tile
  // ==========================================

  Widget _buildSwitchTile({
  required String title,
  required String subtitle,
  required IconData icon,
  required bool value,
  required ValueChanged<bool> onChanged,
  }) {
  return Card(
  elevation: 1,
  shape: RoundedRectangleBorder(
  borderRadius: BorderRadius.circular(12),
  ),
  child: SwitchListTile(
  value: value,
  onChanged: onChanged,

  secondary: Icon(
  icon,
  color: const Color(0xffC62828),
  ),

  title: Text(
  title,
  style: const TextStyle(
  fontWeight: FontWeight.w600,
  ),
  ),

  subtitle: Text(
  subtitle,
  style: TextStyle(
  fontSize: 12,
  color: Colors.grey.shade700,
  ),
  ),
    activeThumbColor: const Color(0xffC62828),
  ),
  );
  }
