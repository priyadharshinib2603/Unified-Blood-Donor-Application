import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

import '../providers/hospital_profile_provider.dart';

class EditHospitalProfileScreen extends StatefulWidget {
  const EditHospitalProfileScreen({super.key});

  @override
  State<EditHospitalProfileScreen> createState() =>
      _EditHospitalProfileScreenState();
}

class _EditHospitalProfileScreenState
    extends State<EditHospitalProfileScreen> {

  final _formKey = GlobalKey<FormState>();

  // ==========================================
  // Controllers
  // ==========================================

  final TextEditingController _hospitalNameController =
  TextEditingController();

  final TextEditingController _licenseNumberController =
  TextEditingController();

  final TextEditingController _emailController =
  TextEditingController();

  final TextEditingController _phoneController =
  TextEditingController();

  final TextEditingController _emergencyContactController =
  TextEditingController();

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

  final TextEditingController _latitudeController =
  TextEditingController();

  final TextEditingController _longitudeController =
  TextEditingController();

  final TextEditingController _totalBedsController =
  TextEditingController();

  final TextEditingController _icuBedsController =
  TextEditingController();

  // ==========================================
  // Hospital Type
  // ==========================================

  String? _hospitalType;

  // ==========================================
  // Facilities
  // ==========================================

  bool _traumaCenter = false;
  bool _icuAvailable = false;
  bool _organDonationCenter = false;
  bool _acceptsEmergencyRequests = true;
  bool _is24x7Available = true;

  bool _initialized = false;

  // ==========================================
  // Colors
  // ==========================================

  static const Color primaryRed =
  Color(0xffC62828);

  static const Color backgroundColor =
  Color(0xffF7F7F7);

  // ==========================================
  // Initialize
  // ==========================================

  @override
  void initState() {
    super.initState();

    WidgetsBinding.instance.addPostFrameCallback((_) {
      _loadProfile();
    });
  }

  // ==========================================
  // Load Profile
  // ==========================================

  Future<void> _loadProfile() async {

    final provider =
    context.read<HospitalProfileProvider>();

    if (provider.profile == null) {
      await provider.loadProfile();
    }

    if (!mounted) return;

    _fillProfileData(provider);

    setState(() {
      _initialized = true;
    });
  }

  // ==========================================
  // Fill Existing Data
  // ==========================================

  void _fillProfileData(
      HospitalProfileProvider provider) {

    final profile = provider.profile;

    if (profile == null) {
      return;
    }

    _hospitalNameController.text =
        profile.hospitalName;

    _licenseNumberController.text =
        profile.licenseNumber ?? "";

    _emailController.text =
        profile.email;

    _phoneController.text =
        profile.phoneNumber;

    _emergencyContactController.text =
        profile.emergencyContact ?? "";

    _addressController.text =
        profile.address;

    _districtController.text =
        profile.district;

    _cityController.text =
        profile.city;

    _stateController.text =
        profile.state;

    _pincodeController.text =
        profile.pincode;

    _latitudeController.text =
        profile.latitude.toString();

    _longitudeController.text =
        profile.longitude.toString();

    _totalBedsController.text =
        profile.totalBeds.toString();

    _icuBedsController.text =
        profile.icuBeds.toString();

    _hospitalType =
        profile.hospitalType;

    _traumaCenter =
        profile.traumaCenter;

    _icuAvailable =
        profile.icuAvailable;

    _organDonationCenter =
        profile.organDonationCenter;

    _acceptsEmergencyRequests =
        profile.acceptsEmergencyRequests;

    _is24x7Available =
        profile.is24x7Available;
  }

  // ==========================================
  // Dispose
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
    _latitudeController.dispose();
    _longitudeController.dispose();
    _totalBedsController.dispose();
    _icuBedsController.dispose();

    super.dispose();
  }

  // ==========================================
  // Update Profile
  // ==========================================

  Future<void> _updateProfile() async {

    if (!_formKey.currentState!.validate()) {
      return;
    }

    if (_hospitalType == null) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(
          content: Text(
            "Please select hospital type.",
          ),
        ),
      );

      return;
    }

    final provider =
    context.read<HospitalProfileProvider>();

    final Map<String, dynamic> data = {

      "hospitalName":
      _hospitalNameController.text.trim(),

      "hospitalType":
      _hospitalType,

      "licenseNumber":
      _licenseNumberController.text.trim(),

      "email":
      _emailController.text.trim(),

      "phoneNumber":
      _phoneController.text.trim(),

      "emergencyContact":
      _emergencyContactController.text.trim(),

      "address":
      _addressController.text.trim(),

      "district":
      _districtController.text.trim(),

      "city":
      _cityController.text.trim(),

      "state":
      _stateController.text.trim(),

      "pincode":
      _pincodeController.text.trim(),

      "latitude":
      double.tryParse(
        _latitudeController.text.trim(),
      ),

      "longitude":
      double.tryParse(
        _longitudeController.text.trim(),
      ),

      "traumaCenter":
      _traumaCenter,

      "icuAvailable":
      _icuAvailable,

      "organDonationCenter":
      _organDonationCenter,

      "acceptsEmergencyRequests":
      _acceptsEmergencyRequests,

      "is24x7Available":
      _is24x7Available,

      "totalBeds":
      int.tryParse(
        _totalBedsController.text.trim(),
      ) ?? 0,

      "icuBeds":
      int.tryParse(
        _icuBedsController.text.trim(),
      ) ?? 0,
    };

    final success =
    await provider.updateProfile(data);

    if (!mounted) return;

    if (success) {

      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(
          content: Text(
            "Hospital profile updated successfully.",
          ),
          backgroundColor: Colors.green,
        ),
      );

      Navigator.pop(context);

    } else {

      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(
          content: Text(
            provider.error ??
                "Failed to update hospital profile.",
          ),
          backgroundColor: Colors.red,
        ),
      );
    }
  }

  // ==========================================
  // Build
  // ==========================================

  @override
  Widget build(BuildContext context) {

    final provider =
    context.watch<HospitalProfileProvider>();

    return Scaffold(

      backgroundColor: backgroundColor,

      appBar: AppBar(
        backgroundColor: primaryRed,
        foregroundColor: Colors.white,
        centerTitle: true,
        title: const Text(
          "Edit Hospital Profile",
          style: TextStyle(
            fontWeight: FontWeight.bold,
          ),
        ),
      ),

      body: !_initialized || provider.isLoading
          ? const Center(
        child: CircularProgressIndicator(),
      )
          : Form(
        key: _formKey,

        child: SingleChildScrollView(
          padding: const EdgeInsets.all(16),

          child: Column(
            crossAxisAlignment:
            CrossAxisAlignment.start,

            children: [

              // ==================================
              // Basic Information
              // ==================================

              _sectionTitle(
                "Basic Information",
              ),

              _textField(
                controller:
                _hospitalNameController,
                label: "Hospital Name",
                icon: Icons.local_hospital,
                required: true,
              ),

              _hospitalTypeDropdown(),

              _textField(
                controller:
                _licenseNumberController,
                label: "License Number",
                icon: Icons.badge,
              ),

              // ==================================
              // Contact Information
              // ==================================

              _sectionTitle(
                "Contact Information",
              ),

              _textField(
                controller: _emailController,
                label: "Email",
                icon: Icons.email,
                keyboardType:
                TextInputType.emailAddress,
                required: true,
              ),

              _textField(
                controller: _phoneController,
                label: "Phone Number",
                icon: Icons.phone,
                keyboardType:
                TextInputType.phone,
                required: true,
              ),

              _textField(
                controller:
                _emergencyContactController,
                label: "Emergency Contact",
                icon: Icons.emergency,
                keyboardType:
                TextInputType.phone,
              ),

              // ==================================
              // Address
              // ==================================

              _sectionTitle(
                "Address Information",
              ),

              _textField(
                controller: _addressController,
                label: "Address",
                icon: Icons.location_on,
                required: true,
                maxLines: 2,
              ),

              _textField(
                controller: _districtController,
                label: "District",
                icon: Icons.location_city,
                required: true,
              ),

              _textField(
                controller: _cityController,
                label: "City",
                icon: Icons.location_city,
                required: true,
              ),

              _textField(
                controller: _stateController,
                label: "State",
                icon: Icons.map,
                required: true,
              ),

              _textField(
                controller: _pincodeController,
                label: "Pincode",
                icon: Icons.pin_drop,
                keyboardType:
                TextInputType.number,
                required: true,
              ),

              // ==================================
              // GPS Location
              // ==================================

              _sectionTitle(
                "GPS Location",
              ),

              _textField(
                controller:
                _latitudeController,
                label: "Latitude",
                icon: Icons.my_location,
                keyboardType:
                const TextInputType.numberWithOptions(
                  decimal: true,
                ),
                required: true,
              ),

              _textField(
                controller:
                _longitudeController,
                label: "Longitude",
                icon: Icons.my_location,
                keyboardType:
                const TextInputType.numberWithOptions(
                  decimal: true,
                ),
                required: true,
              ),

              // ==================================
              // Hospital Facilities
              // ==================================

              _sectionTitle(
                "Hospital Facilities",
              ),

              _switchTile(
                title: "Trauma Center",
                value: _traumaCenter,
                onChanged: (value) {
                  setState(() {
                    _traumaCenter = value;
                  });
                },
              ),

              _switchTile(
                title: "ICU Available",
                value: _icuAvailable,
                onChanged: (value) {
                  setState(() {
                    _icuAvailable = value;
                  });
                },
              ),

              _switchTile(
                title: "Organ Donation Center",
                value:
                _organDonationCenter,
                onChanged: (value) {
                  setState(() {
                    _organDonationCenter =
                        value;
                  });
                },
              ),

              _switchTile(
                title:
                "Accepts Emergency Requests",
                value:
                _acceptsEmergencyRequests,
                onChanged: (value) {
                  setState(() {
                    _acceptsEmergencyRequests =
                        value;
                  });
                },
              ),

              _switchTile(
                title: "24x7 Available",
                value:
                _is24x7Available,
                onChanged: (value) {
                  setState(() {
                    _is24x7Available = value;
                  });
                },
              ),

              // ==================================
              // Capacity
              // ==================================

              _sectionTitle(
                "Hospital Capacity",
              ),

              _textField(
                controller:
                _totalBedsController,
                label: "Total Beds",
                icon: Icons.bed,
                keyboardType:
                TextInputType.number,
                required: true,
              ),

              _textField(
                controller:
                _icuBedsController,
                label: "ICU Beds",
                icon: Icons.local_hospital,
                keyboardType:
                TextInputType.number,
                required: true,
              ),

              const SizedBox(height: 25),

              // ==================================
              // Save Button
              // ==================================

              SizedBox(
                width: double.infinity,
                height: 52,

                child: ElevatedButton(
                  onPressed:
                  provider.isLoading
                      ? null
                      : _updateProfile,

                  style:
                  ElevatedButton.styleFrom(
                    backgroundColor:
                    primaryRed,
                    foregroundColor:
                    Colors.white,
                    shape:
                    RoundedRectangleBorder(
                      borderRadius:
                      BorderRadius.circular(
                        12,
                      ),
                    ),
                  ),

                  child:
                  provider.isLoading
                      ? const SizedBox(
                    height: 24,
                    width: 24,
                    child:
                    CircularProgressIndicator(
                      color:
                      Colors.white,
                      strokeWidth: 2,
                    ),
                  )
                      : const Text(
                    "Save Changes",
                    style: TextStyle(
                      fontSize: 17,
                      fontWeight:
                      FontWeight.bold,
                    ),
                  ),
                ),
              ),

              const SizedBox(height: 30),
            ],
          ),
        ),
      ),
    );
  }

  // ==========================================
  // Section Title
  // ==========================================

  Widget _sectionTitle(String title) {

    return Padding(
      padding: const EdgeInsets.only(
        top: 12,
        bottom: 12,
      ),

      child: Text(
        title,
        style: const TextStyle(
          fontSize: 19,
          fontWeight: FontWeight.bold,
          color: primaryRed,
        ),
      ),
    );
  }

  // ==========================================
  // Text Field
  // ==========================================

  Widget _textField({
    required TextEditingController controller,
    required String label,
    required IconData icon,
    bool required = false,
    TextInputType? keyboardType,
    int maxLines = 1,
  }) {

    return Padding(
      padding: const EdgeInsets.only(
        bottom: 14,
      ),

      child: TextFormField(
        controller: controller,
        keyboardType: keyboardType,
        maxLines: maxLines,

        decoration: InputDecoration(
          labelText: label,
          prefixIcon: Icon(
            icon,
            color: primaryRed,
          ),
          border: OutlineInputBorder(
            borderRadius:
            BorderRadius.circular(12),
          ),
          enabledBorder: OutlineInputBorder(
            borderRadius:
            BorderRadius.circular(12),
            borderSide:
            const BorderSide(
              color: Colors.grey,
            ),
          ),
          focusedBorder: OutlineInputBorder(
            borderRadius:
            BorderRadius.circular(12),
            borderSide:
            const BorderSide(
              color: primaryRed,
              width: 2,
            ),
          ),
        ),

        validator: required
            ? (value) {
          if (value == null ||
              value.trim().isEmpty) {
            return "$label is required";
          }

          return null;
        }
            : null,
      ),
    );
  }

  // ==========================================
  // Hospital Type Dropdown
  // ==========================================

  Widget _hospitalTypeDropdown() {

    const hospitalTypes = [
      "COMMUNITY_HEALTH_CENTER",
      "DISTRICT_HOSPITAL",
      "GOVERNMENT",
      "MEDICAL_COLLEGE",
      "MULTISPECIALITY",
      "PRIMARY_HEALTH_CENTER",
      "PRIVATE",
      "TRAUMA_CENTER",
    ];

    return Padding(
      padding: const EdgeInsets.only(
        bottom: 14,
      ),

      child: DropdownButtonFormField<String>(
        initialValue: _hospitalType,

        decoration: InputDecoration(
          labelText: "Hospital Type",
          prefixIcon: const Icon(
            Icons.local_hospital,
            color: primaryRed,
          ),
          border: OutlineInputBorder(
            borderRadius:
            BorderRadius.circular(12),
          ),
        ),

        items: hospitalTypes
            .map(
              (type) =>
              DropdownMenuItem<String>(
                value: type,
                child: Text(
                  type.replaceAll("_", " "),
                ),
              ),
        )
            .toList(),

        onChanged: (value) {
          setState(() {
            _hospitalType = value;
          });
        },

        validator: (value) {
          if (value == null ||
              value.isEmpty) {
            return "Hospital Type is required";
          }

          return null;
        },
      ),
    );
  }

  // ==========================================
  // Switch Tile
  // ==========================================

  Widget _switchTile({
    required String title,
    required bool value,
    required ValueChanged<bool> onChanged,
  }) {

    return Card(
      margin: const EdgeInsets.only(
        bottom: 8,
      ),

      child: SwitchListTile(
        title: Text(title),

        value: value,

        activeThumbColor:
        primaryRed,

        onChanged: onChanged,
      ),
    );
  }
}