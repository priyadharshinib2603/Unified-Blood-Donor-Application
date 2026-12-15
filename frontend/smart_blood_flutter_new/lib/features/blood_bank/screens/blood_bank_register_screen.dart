import 'package:flutter/material.dart';

import '../../../core/theme/app_colors.dart';
import '../../../core/theme/app_text_styles.dart';

import '../models/blood_bank_register_request.dart';
import '../services/blood_bank_api_service.dart';

class BloodBankRegisterScreen extends StatefulWidget {
  const BloodBankRegisterScreen({super.key});

  @override
  State<BloodBankRegisterScreen> createState() =>
      _BloodBankRegisterScreenState();
}

class _BloodBankRegisterScreenState
    extends State<BloodBankRegisterScreen> {
  // ==========================================================
  // FORM
  // ==========================================================

  final GlobalKey<FormState> _formKey =
  GlobalKey<FormState>();

  final BloodBankApiService _apiService =
  BloodBankApiService();

  // ==========================================================
  // CONTROLLERS
  // ==========================================================

  final TextEditingController bloodBankNameController =
  TextEditingController();

  final TextEditingController licenseNumberController =
  TextEditingController();

  final TextEditingController emailController =
  TextEditingController();

  final TextEditingController phoneController =
  TextEditingController();

  final TextEditingController emergencyContactController =
  TextEditingController();

  final TextEditingController addressController =
  TextEditingController();

  final TextEditingController districtController =
  TextEditingController();

  final TextEditingController cityController =
  TextEditingController();

  final TextEditingController stateController =
  TextEditingController();

  final TextEditingController pincodeController =
  TextEditingController();

  final TextEditingController latitudeController =
  TextEditingController();

  final TextEditingController longitudeController =
  TextEditingController();

  final TextEditingController storageCapacityController =
  TextEditingController();

  final TextEditingController passwordController =
  TextEditingController();

  final TextEditingController confirmPasswordController =
  TextEditingController();

  // ==========================================================
  // STATE
  // ==========================================================

  String? selectedBloodBankType;

  bool componentSeparationAvailable = true;
  bool is24x7Available = true;

  bool isPasswordHidden = true;
  bool isConfirmPasswordHidden = true;

  bool isLoading = false;

  // ==========================================================
  // BLOOD BANK TYPES
  // Must exactly match Spring Boot enum
  // ==========================================================

  final List<String> bloodBankTypes = [
    "GOVERNMENT",
    "PRIVATE",
    "RED_CROSS",
    "CHARITABLE",
    "HOSPITAL_BASED",
  ];

  // ==========================================================
  // DISPOSE
  // ==========================================================

  @override
  void dispose() {
    bloodBankNameController.dispose();
    licenseNumberController.dispose();
    emailController.dispose();
    phoneController.dispose();
    emergencyContactController.dispose();
    addressController.dispose();
    districtController.dispose();
    cityController.dispose();
    stateController.dispose();
    pincodeController.dispose();
    latitudeController.dispose();
    longitudeController.dispose();
    storageCapacityController.dispose();
    passwordController.dispose();
    confirmPasswordController.dispose();

    super.dispose();
  }

  // ==========================================================
  // VALIDATION
  // ==========================================================

  String? validateRequired(
      String? value,
      String fieldName,
      ) {
    if (value == null || value.trim().isEmpty) {
      return "$fieldName is required";
    }

    return null;
  }

  String? validateEmail(String? value) {
    if (value == null || value.trim().isEmpty) {
      return "Email is required";
    }

    final emailRegex = RegExp(
      r'^[\w\.-]+@([\w-]+\.)+[\w-]{2,}$',
    );

    if (!emailRegex.hasMatch(value.trim())) {
      return "Enter a valid email address";
    }

    return null;
  }

  String? validatePhone(String? value) {
    if (value == null || value.trim().isEmpty) {
      return "Phone Number is required";
    }

    if (!RegExp(r'^[6-9]\d{9}$')
        .hasMatch(value.trim())) {
      return "Enter a valid 10-digit mobile number";
    }

    return null;
  }

  String? validateEmergencyContact(String? value) {
    if (value == null || value.trim().isEmpty) {
      return null;
    }

    if (!RegExp(r'^[6-9]\d{9}$')
        .hasMatch(value.trim())) {
      return "Enter a valid emergency contact number";
    }

    return null;
  }

  String? validatePincode(String? value) {
    if (value == null || value.trim().isEmpty) {
      return "Pincode is required";
    }

    if (!RegExp(r'^[1-9][0-9]{5}$')
        .hasMatch(value.trim())) {
      return "Enter a valid 6-digit pincode";
    }

    return null;
  }

  String? validateLatitude(String? value) {
    if (value == null || value.trim().isEmpty) {
      return "Latitude is required";
    }

    final latitude =
    double.tryParse(value.trim());

    if (latitude == null) {
      return "Enter a valid latitude";
    }

    if (latitude < -90 || latitude > 90) {
      return "Latitude must be between -90 and 90";
    }

    return null;
  }

  String? validateLongitude(String? value) {
    if (value == null || value.trim().isEmpty) {
      return "Longitude is required";
    }

    final longitude =
    double.tryParse(value.trim());

    if (longitude == null) {
      return "Enter a valid longitude";
    }

    if (longitude < -180 || longitude > 180) {
      return "Longitude must be between -180 and 180";
    }

    return null;
  }

  String? validateStorageCapacity(String? value) {
    if (value == null || value.trim().isEmpty) {
      return "Storage capacity is required";
    }

    final capacity =
    int.tryParse(value.trim());

    if (capacity == null) {
      return "Enter a valid storage capacity";
    }

    if (capacity < 0) {
      return "Storage capacity cannot be negative";
    }

    return null;
  }

  String? validatePassword(String? value) {
    if (value == null || value.isEmpty) {
      return "Password is required";
    }

    if (value.length < 8) {
      return "Password must be at least 8 characters";
    }

    return null;
  }

  String? validateConfirmPassword(String? value) {
    if (value == null || value.isEmpty) {
      return "Confirm Password is required";
    }

    if (value != passwordController.text) {
      return "Passwords do not match";
    }

    return null;
  }

  // ==========================================================
  // REGISTER BLOOD BANK
  // ==========================================================

  Future<void> registerBloodBank() async {
    FocusScope.of(context).unfocus();

    if (!_formKey.currentState!.validate()) {
      return;
    }

    if (selectedBloodBankType == null) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(
          content: Text(
            "Please select a Blood Bank Type",
          ),
          backgroundColor: Colors.red,
        ),
      );

      return;
    }

    final latitude = double.tryParse(
      latitudeController.text.trim(),
    );

    final longitude = double.tryParse(
      longitudeController.text.trim(),
    );

    final storageCapacity = int.tryParse(
      storageCapacityController.text.trim(),
    );

    if (latitude == null ||
        longitude == null ||
        storageCapacity == null) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(
          content: Text(
            "Please enter valid numeric values",
          ),
          backgroundColor: Colors.red,
        ),
      );

      return;
    }

    try {
      setState(() {
        isLoading = true;
      });

      // ========================================================
      // CREATE REQUEST
      // ========================================================

      final request = BloodBankRegisterRequest(
        bloodBankName:
        bloodBankNameController.text.trim(),

        bloodBankType:
        selectedBloodBankType!,

        licenseNumber:
        licenseNumberController.text.trim(),

        email:
        emailController.text.trim(),

        phoneNumber:
        phoneController.text.trim(),

        emergencyContact:
        emergencyContactController.text.trim(),

        address:
        addressController.text.trim(),

        district:
        districtController.text.trim(),

        city:
        cityController.text.trim(),

        state:
        stateController.text.trim(),

        pincode:
        pincodeController.text.trim(),

        latitude:
        latitude,

        longitude:
        longitude,

        componentSeparationAvailable:
        componentSeparationAvailable,

        is24x7Available:
        is24x7Available,

        totalStorageCapacity:
        storageCapacity,

        password:
        passwordController.text,

        confirmPassword:
        confirmPasswordController.text,
      );

      // ========================================================
      // API CALL
      // ========================================================

      final response =
      await _apiService.registerBloodBank(
        request,
      );

      if (!mounted) return;

      setState(() {
        isLoading = false;
      });

      // ========================================================
      // SUCCESS
      // ========================================================

      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(
          content: Text(
            response["message"]?.toString() ??
                "Blood Bank registered successfully.",
          ),
          backgroundColor: Colors.green,
        ),
      );

      // Give the user a moment to see the success message
      await Future.delayed(
        const Duration(milliseconds: 800),
      );

      if (!mounted) return;

      Navigator.pop(context);
    } catch (e) {
      if (!mounted) return;

      setState(() {
        isLoading = false;
      });

      String message = e.toString();

      if (message.startsWith("Exception:")) {
        message = message
            .replaceFirst("Exception:", "")
            .trim();
      }

      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(
          content: Text(message),
          backgroundColor: Colors.red,
          duration:
          const Duration(seconds: 4),
        ),
      );
    }
  }

  // ==========================================================
  // TEXT FIELD
  // ==========================================================

  Widget buildTextField({
    required TextEditingController controller,
    required String label,
    required IconData icon,
    String? hintText,
    TextInputType? keyboardType,
    String? Function(String?)? validator,
    bool obscureText = false,
    Widget? suffixIcon,
    int maxLines = 1,
  }) {
    return TextFormField(
      controller: controller,
      keyboardType: keyboardType,
      obscureText: obscureText,
      validator: validator,
      maxLines: maxLines,

      decoration: InputDecoration(
        labelText: label,
        hintText: hintText,
        prefixIcon: Icon(icon),
        suffixIcon: suffixIcon,

        border: OutlineInputBorder(
          borderRadius:
          BorderRadius.circular(12),
        ),

        enabledBorder: OutlineInputBorder(
          borderRadius:
          BorderRadius.circular(12),
        ),

        focusedBorder: OutlineInputBorder(
          borderRadius:
          BorderRadius.circular(12),
          borderSide: const BorderSide(
            color: AppColors.primary,
            width: 2,
          ),
        ),
      ),
    );
  }

  // ==========================================================
  // SECTION HEADER
  // ==========================================================

  Widget buildSectionHeader(
      String title,
      IconData icon,
      ) {
    return Padding(
      padding: const EdgeInsets.only(
        top: 24,
        bottom: 12,
      ),
      child: Row(
        children: [
          Icon(
            icon,
            color: AppColors.primary,
          ),

          const SizedBox(width: 10),

          Text(
            title,
            style: const TextStyle(
              fontSize: 18,
              fontWeight: FontWeight.bold,
              color: AppColors.primary,
            ),
          ),
        ],
      ),
    );
  }

  // ==========================================================
  // BUILD
  // ==========================================================

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor:
      AppColors.background,

      appBar: AppBar(
        title: const Text(
          "Blood Bank Registration",
        ),
        centerTitle: true,
        backgroundColor:
        AppColors.background,
        elevation: 0,
      ),

      body: SafeArea(
        child: SingleChildScrollView(
          padding:
          const EdgeInsets.symmetric(
            horizontal: 20,
            vertical: 10,
          ),

          child: Form(
            key: _formKey,

            child: Column(
              crossAxisAlignment:
              CrossAxisAlignment.start,

              children: [

                // ==================================================
                // HEADER
                // ==================================================

                Center(
                  child: Column(
                    children: [

                      Image.asset(
                        "assets/images/logo.png",
                        height: 90,

                        errorBuilder:
                            (context, error, stackTrace) {
                          return const Icon(
                            Icons.bloodtype,
                            size: 80,
                            color:
                            AppColors.primary,
                          );
                        },
                      ),

                      const SizedBox(height: 12),

                      Text(
                        "Register Blood Bank",
                        style:
                        AppTextStyles.heading,
                      ),

                      const SizedBox(height: 6),

                      Text(
                        "Create your Blood Bank account",
                        style:
                        AppTextStyles.caption,
                      ),
                    ],
                  ),
                ),

                // ==================================================
                // BASIC INFORMATION
                // ==================================================

                buildSectionHeader(
                  "Basic Information",
                  Icons.local_hospital_outlined,
                ),

                buildTextField(
                  controller:
                  bloodBankNameController,
                  label:
                  "Blood Bank Name",
                  icon:
                  Icons.local_hospital,
                  validator: (value) =>
                      validateRequired(
                        value,
                        "Blood Bank Name",
                      ),
                ),

                const SizedBox(height: 16),

                DropdownButtonFormField<String>(
                  value:
                  selectedBloodBankType,

                  decoration:
                  InputDecoration(
                    labelText:
                    "Blood Bank Type",

                    prefixIcon:
                    const Icon(
                      Icons.category_outlined,
                    ),

                    border:
                    OutlineInputBorder(
                      borderRadius:
                      BorderRadius.circular(
                        12,
                      ),
                    ),
                  ),

                  items:
                  bloodBankTypes.map(
                        (type) {
                      return DropdownMenuItem<
                          String>(
                        value: type,
                        child: Text(
                          type.replaceAll(
                            "_",
                            " ",
                          ),
                        ),
                      );
                    },
                  ).toList(),

                  onChanged: (value) {
                    setState(() {
                      selectedBloodBankType =
                          value;
                    });
                  },

                  validator: (value) {
                    if (value == null ||
                        value.isEmpty) {
                      return
                        "Blood Bank Type is required";
                    }

                    return null;
                  },
                ),

                const SizedBox(height: 16),

                buildTextField(
                  controller:
                  licenseNumberController,
                  label:
                  "License Number",
                  icon:
                  Icons.badge_outlined,
                  validator: (value) =>
                      validateRequired(
                        value,
                        "License Number",
                      ),
                ),

                // ==================================================
                // CONTACT INFORMATION
                // ==================================================

                buildSectionHeader(
                  "Contact Information",
                  Icons.contact_phone_outlined,
                ),

                buildTextField(
                  controller:
                  emailController,
                  label: "Email",
                  icon:
                  Icons.email_outlined,
                  keyboardType:
                  TextInputType.emailAddress,
                  validator:
                  validateEmail,
                ),

                const SizedBox(height: 16),

                buildTextField(
                  controller:
                  phoneController,
                  label:
                  "Phone Number",
                  icon:
                  Icons.phone_outlined,
                  keyboardType:
                  TextInputType.phone,
                  validator:
                  validatePhone,
                ),

                const SizedBox(height: 16),

                buildTextField(
                  controller:
                  emergencyContactController,
                  label:
                  "Emergency Contact",
                  icon:
                  Icons.emergency_outlined,
                  keyboardType:
                  TextInputType.phone,
                  validator:
                  validateEmergencyContact,
                ),

                // ==================================================
                // ADDRESS
                // ==================================================

                buildSectionHeader(
                  "Address Information",
                  Icons.location_on_outlined,
                ),

                buildTextField(
                  controller:
                  addressController,
                  label:
                  "Address",
                  icon:
                  Icons.home_outlined,
                  maxLines: 3,
                  validator: (value) =>
                      validateRequired(
                        value,
                        "Address",
                      ),
                ),

                const SizedBox(height: 16),

                buildTextField(
                  controller:
                  districtController,
                  label:
                  "District",
                  icon:
                  Icons.map_outlined,
                  validator: (value) =>
                      validateRequired(
                        value,
                        "District",
                      ),
                ),

                const SizedBox(height: 16),

                buildTextField(
                  controller:
                  cityController,
                  label: "City",
                  icon:
                  Icons.location_city_outlined,
                  validator: (value) =>
                      validateRequired(
                        value,
                        "City",
                      ),
                ),

                const SizedBox(height: 16),

                buildTextField(
                  controller:
                  stateController,
                  label: "State",
                  icon:
                  Icons.public,
                  validator: (value) =>
                      validateRequired(
                        value,
                        "State",
                      ),
                ),

                const SizedBox(height: 16),

                buildTextField(
                  controller:
                  pincodeController,
                  label: "Pincode",
                  icon:
                  Icons.pin_drop_outlined,
                  keyboardType:
                  TextInputType.number,
                  validator:
                  validatePincode,
                ),

                // ==================================================
                // GPS LOCATION
                // ==================================================

                buildSectionHeader(
                  "GPS Location",
                  Icons.gps_fixed,
                ),

                buildTextField(
                  controller:
                  latitudeController,
                  label: "Latitude",
                  hintText:
                  "Example: 9.9252",
                  icon:
                  Icons.location_searching,
                  keyboardType:
                  const TextInputType
                      .numberWithOptions(
                    decimal: true,
                    signed: true,
                  ),
                  validator:
                  validateLatitude,
                ),

                const SizedBox(height: 16),

                buildTextField(
                  controller:
                  longitudeController,
                  label:
                  "Longitude",
                  hintText:
                  "Example: 78.1198",
                  icon:
                  Icons.explore_outlined,
                  keyboardType:
                  const TextInputType
                      .numberWithOptions(
                    decimal: true,
                    signed: true,
                  ),
                  validator:
                  validateLongitude,
                ),

                // ==================================================
                // FACILITIES
                // ==================================================

                buildSectionHeader(
                  "Blood Bank Facilities",
                  Icons.medical_services_outlined,
                ),

                Card(
                  elevation: 0,

                  child:
                  SwitchListTile(
                    title:
                    const Text(
                      "Component Separation",
                    ),

                    subtitle:
                    const Text(
                      "Blood components can be separated",
                    ),

                    value:
                    componentSeparationAvailable,

                    activeColor:
                    AppColors.primary,

                    onChanged:
                        (value) {
                      setState(() {
                        componentSeparationAvailable =
                            value;
                      });
                    },
                  ),
                ),

                Card(
                  elevation: 0,

                  child:
                  SwitchListTile(
                    title:
                    const Text(
                      "24 × 7 Availability",
                    ),

                    subtitle:
                    const Text(
                      "Blood Bank operates 24 hours",
                    ),

                    value:
                    is24x7Available,

                    activeColor:
                    AppColors.primary,

                    onChanged:
                        (value) {
                      setState(() {
                        is24x7Available =
                            value;
                      });
                    },
                  ),
                ),

                // ==================================================
                // STORAGE
                // ==================================================

                buildSectionHeader(
                  "Storage Information",
                  Icons.inventory_2_outlined,
                ),

                buildTextField(
                  controller:
                  storageCapacityController,
                  label:
                  "Total Storage Capacity",
                  hintText:
                  "Enter capacity in units",
                  icon:
                  Icons.storage_outlined,
                  keyboardType:
                  TextInputType.number,
                  validator:
                  validateStorageCapacity,
                ),

                // ==================================================
                // ACCOUNT SECURITY
                // ==================================================

                buildSectionHeader(
                  "Account Security",
                  Icons.lock_outline,
                ),

                buildTextField(
                  controller:
                  passwordController,
                  label: "Password",
                  icon:
                  Icons.lock_outline,
                  obscureText:
                  isPasswordHidden,
                  validator:
                  validatePassword,

                  suffixIcon:
                  IconButton(
                    icon: Icon(
                      isPasswordHidden
                          ? Icons.visibility_off
                          : Icons.visibility,
                    ),

                    onPressed: () {
                      setState(() {
                        isPasswordHidden =
                        !isPasswordHidden;
                      });
                    },
                  ),
                ),

                const SizedBox(height: 16),

                buildTextField(
                  controller:
                  confirmPasswordController,
                  label:
                  "Confirm Password",
                  icon:
                  Icons.lock_reset_outlined,
                  obscureText:
                  isConfirmPasswordHidden,
                  validator:
                  validateConfirmPassword,

                  suffixIcon:
                  IconButton(
                    icon: Icon(
                      isConfirmPasswordHidden
                          ? Icons.visibility_off
                          : Icons.visibility,
                    ),

                    onPressed: () {
                      setState(() {
                        isConfirmPasswordHidden =
                        !isConfirmPasswordHidden;
                      });
                    },
                  ),
                ),

                const SizedBox(height: 30),

                // ==================================================
                // REGISTER BUTTON
                // ==================================================

                SizedBox(
                  width:
                  double.infinity,
                  height: 55,

                  child:
                  ElevatedButton(
                    onPressed:
                    isLoading
                        ? null
                        : registerBloodBank,

                    style:
                    ElevatedButton.styleFrom(
                      backgroundColor:
                      AppColors.primary,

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
                    isLoading
                        ? const SizedBox(
                      height: 24,
                      width: 24,

                      child:
                      CircularProgressIndicator(
                        color:
                        Colors.white,
                        strokeWidth:
                        2.5,
                      ),
                    )
                        : const Text(
                      "REGISTER BLOOD BANK",

                      style:
                      TextStyle(
                        fontSize: 16,
                        fontWeight:
                        FontWeight.bold,
                      ),
                    ),
                  ),
                ),

                const SizedBox(height: 20),

                // ==================================================
                // LOGIN
                // ==================================================

                Center(
                  child:
                  TextButton(
                    onPressed: () {
                      Navigator.pop(
                        context,
                      );
                    },

                    child:
                    const Text(
                      "Already registered? Login",

                      style:
                      TextStyle(
                        color:
                        AppColors.primary,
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
      ),
    );
  }
}