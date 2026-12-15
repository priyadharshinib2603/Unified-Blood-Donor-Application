import 'package:flutter/material.dart';
import 'package:geolocator/geolocator.dart';
import 'package:provider/provider.dart';
import '../providers/auth_provider.dart';
import '../../../core/theme/app_colors.dart';
import '../../../core/theme/app_text_styles.dart';
import '../../../core/widgets/custom_date_picker.dart';
import '../../../core/widgets/custom_dropdown.dart';
import '../../../core/widgets/custom_text_field.dart';
import '../../../core/widgets/section_title.dart';
import 'dart:convert';
import '../../maps/services/location_service.dart';

import '../models/donor_register_request.dart';

// Updated API Service
class DonorRegisterScreen extends StatefulWidget {
  const DonorRegisterScreen({super.key});

  @override
  State<DonorRegisterScreen> createState() => _DonorRegisterScreenState();
}
class _DonorRegisterScreenState extends State<DonorRegisterScreen> {

  final _formKey = GlobalKey<FormState>();

  final nameController = TextEditingController();
  final emailController = TextEditingController();
  final phoneController = TextEditingController();
  final dobController = TextEditingController();
  final weightController = TextEditingController();
  final lastDonationController = TextEditingController();
  final cityController = TextEditingController();
  final pincodeController = TextEditingController();
  final passwordController = TextEditingController();
  final confirmPasswordController = TextEditingController();
  final LocationService locationService = LocationService();

  Position? currentPosition;

  String latitude = "";

  String longitude = "";
  bool obscurePassword = true;
  bool obscureConfirmPassword = true;
  bool willingToDonate = true;
  bool acceptTerms = false;
  String passwordStrength = "";
  Color passwordStrengthColor = Colors.grey;
  String? selectedBloodGroup;
  String? selectedGender;
  String? selectedState;
  String? selectedDistrict;
  List<String> currentDistricts = [];
  final List<String> bloodGroups = [
    "A+",
    "A-",
    "B+",
    "B-",
    "AB+",
    "AB-",
    "O+",
    "O-",
  ];
  String _convertBloodGroup(String value) {
    switch (value) {
      case "A+":
        return "A_POSITIVE";
      case "A-":
        return "A_NEGATIVE";
      case "B+":
        return "B_POSITIVE";
      case "B-":
        return "B_NEGATIVE";
      case "AB+":
        return "AB_POSITIVE";
      case "AB-":
        return "AB_NEGATIVE";
      case "O+":
        return "O_POSITIVE";
      case "O-":
        return "O_NEGATIVE";
      default:
        return value;
    }
  }
  final List<String> genders = [
    "Male",
    "Female",
    "Other",
  ];
  final List<String> states = [
    "Tamil Nadu",
    "Kerala",
    "Karnataka",
    "Andhra Pradesh",
    "Telangana",
  ];
  final Map<String, List<String>> districtMap = {
    "Tamil Nadu": [
      "Madurai",
      "Chennai",
      "Coimbatore",
      "Salem",
      "Trichy",
    ],

    "Kerala": [
      "Kochi",
      "Thrissur",
      "Kozhikode",
      "Kannur",
      "Kollam",
    ],

    "Karnataka": [
      "Bengaluru",
      "Mysuru",
      "Mangaluru",
      "Hubli",
      "Belagavi",
    ],

    "Andhra Pradesh": [
      "Visakhapatnam",
      "Vijayawada",
      "Guntur",
      "Tirupati",
      "Kurnool",
    ],

    "Telangana": [
      "Hyderabad",
      "Warangal",
      "Nizamabad",
      "Karimnagar",
      "Khammam",
    ],
  };

  Future<void> _selectDOB() async {

    DateTime? pickedDate = await showDatePicker(
      context: context,
      initialDate: DateTime(2000),
      firstDate: DateTime(1950),
      lastDate: DateTime.now(),
    );

    if (pickedDate != null) {
      setState(() {
        dobController.text =
        "${pickedDate.day}/${pickedDate.month}/${pickedDate.year}";
      });
    }
  }

  Future<void> _selectLastDonationDate() async {

    DateTime? pickedDate = await showDatePicker(
      context: context,
      initialDate: DateTime.now(),
      firstDate: DateTime(2000),
      lastDate: DateTime.now(),
    );

    if (pickedDate != null) {
      setState(() {
        lastDonationController.text =
        "${pickedDate.day}/${pickedDate.month}/${pickedDate.year}";
      });
    }
  }
  String _formatDateOfBirth() {

    if (dobController.text.isEmpty) {
      return "";
    }

    final parts = dobController.text.split('/');

    return "${parts[2]}-${parts[1].padLeft(2, '0')}-${parts[0].padLeft(2, '0')}";
  }
  String? _formatLastDonationDate() {

    if (lastDonationController.text.isEmpty) {
      return null;
    }

    final parts = lastDonationController.text.split('/');

    return "${parts[2]}-${parts[1].padLeft(2, '0')}-${parts[0].padLeft(2, '0')}";

  }
  void _showSnackBar(String message) {
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        content: Text(message),
        backgroundColor: AppColors.primary,
      ),
    );

  }
  void _showSuccessDialog() {

    showDialog(
      context: context,
      barrierDismissible: false,

      builder: (context) {

        return AlertDialog(

          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(20),
          ),

          title: const Column(

            children: [

              CircleAvatar(
                radius: 30,
                backgroundColor: Colors.green,

                child: Icon(
                  Icons.check,
                  color: Colors.white,
                  size: 35,
                ),
              ),

              SizedBox(height: 15),

              Text(
                "Registration Successful",
                textAlign: TextAlign.center,
              ),

            ],
          ),

          content: const Text(
            "Your account has been created successfully.",
            textAlign: TextAlign.center,
          ),

          actions: [

            SizedBox(

              width: double.infinity,

              child: ElevatedButton(

                onPressed: () {

                  Navigator.pop(context);

                  Navigator.pop(context);

                },

                child: const Text(
                  "Go to Login",
                ),

              ),

            ),

          ],

        );

      },

    );

  }
void _checkPasswordStrength(String password) {
  setState(() {
    if (password.isEmpty) {
      passwordStrength = "";
      passwordStrengthColor = Colors.grey;
    }

    else if (password.length < 6) {
      passwordStrength = "Weak";
      passwordStrengthColor = Colors.red;
    }

    else if (password.length < 8) {
      passwordStrength = "Medium";
      passwordStrengthColor = Colors.orange;
    }

    else if (!RegExp(r'[A-Z]').hasMatch(password) ||
        !RegExp(r'[0-9]').hasMatch(password) ||
        !RegExp(r'[!@#\$%^&*(),.?":{}|<>]').hasMatch(password)) {
      passwordStrength = "Medium";
      passwordStrengthColor = Colors.orange;
    }

    else {
      passwordStrength = "Strong";
      passwordStrengthColor = Colors.green;
    }
  });
}
  Future<void> _getCurrentLocation() async {

    currentPosition = await locationService.getCurrentLocation();

    if (currentPosition != null) {

      print("Latitude : ${currentPosition!.latitude}");
      print("Longitude : ${currentPosition!.longitude}");

      setState(() {
        latitude = currentPosition!.latitude.toString();
        longitude = currentPosition!.longitude.toString();
      });

    } else {

      print("Location not available");

      _showSnackBar("Location permission denied.");

    }

  }
  @override
  void initState() {

    super.initState();

    _getCurrentLocation();

  }
  @override
  void dispose() {
    nameController.dispose();
    emailController.dispose();
    phoneController.dispose();
    dobController.dispose();
    weightController.dispose();
    lastDonationController.dispose();
    cityController.dispose();
    pincodeController.dispose();
    passwordController.dispose();
    confirmPasswordController.dispose();
    super.dispose();
  }
  @override
  Widget build(BuildContext context) {
    final authProvider =
    Provider.of<AuthProvider>(context);
    return Scaffold(
      backgroundColor: AppColors.background,

      appBar: AppBar(
        elevation: 0,
        backgroundColor: AppColors.background,
      ),

      body: SafeArea(
        child: Scrollbar(
          thumbVisibility: true,
          child: SingleChildScrollView(
            padding: const EdgeInsets.all(24),
            child: Form(
              key: _formKey,
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [

              Center(
              child: Image.asset(
              "assets/images/logo.png",
                width: 90,
              ),
            ),

            const SizedBox(height: 20),

            Center(
              child: Text(
                "Create Account",
                style: AppTextStyles.display,
              ),
            ),

            const SizedBox(height: 8),

            Center(
              child: Text(
                "Become a blood donor today.",
                style: AppTextStyles.caption,
              ),
            ),

            const SizedBox(height: 30),

            const SectionTitle(
              title: "Personal Information",
            ),


                const SizedBox(height: 30),

            CustomTextField(
              controller: nameController,
              hintText: "Full Name",
              prefixIcon: Icons.person,

              validator: (value) {

                if (value == null || value.trim().isEmpty) {
                  return "Full Name is required";
                }

                if (value.trim().length < 3) {
                  return "Minimum 3 characters required";
                }

                return null;
              },

            ),

                  const SizedBox(height: 18),

            CustomTextField(
              controller: emailController,
              hintText: "Email Address",
              prefixIcon: Icons.email_outlined,
              keyboardType: TextInputType.emailAddress,

              validator: (value) {

                if (value == null || value.trim().isEmpty) {
                  return "Email is required";
                }

                if (!RegExp(
                  r'^[\w-.]+@([\w-]+\.)+[\w-]{2,4}$',
                ).hasMatch(value.trim())) {
                  return "Enter a valid email address";
                }

                return null;
              },

            ),

                  const SizedBox(height: 18),

            CustomTextField(
              controller: phoneController,
              hintText: "Mobile Number",
              prefixIcon: Icons.phone,
              keyboardType: TextInputType.phone,

              validator: (value) {

                if (value == null || value.trim().isEmpty) {
                  return "Mobile Number is required";
                }

                if (!RegExp(r'^[0-9]{10}$').hasMatch(value.trim())) {
                  return "Enter a valid 10-digit mobile number";
                }

                return null;
              },

            ),

                  const SizedBox(height: 18),

                  CustomDropdown(
                    hint: "Gender",
                    value: selectedGender,
                    items: genders,
                    onChanged: (value) {
                      setState(() {
                        selectedGender = value;
                      });
                    },
                  ),

                  const SizedBox(height: 18),

                  CustomDropdown(
                    hint: "Blood Group",
                    value: selectedBloodGroup,
                    items: bloodGroups,
                    onChanged: (value) {
                      setState(() {
                        selectedBloodGroup = value;
                      });
                    },
                  ),

                  const SizedBox(height: 18),

            CustomDatePicker(
              hint: "Date of Birth",
              controller: dobController,
              onTap: _selectDOB,
            ),

            const SizedBox(height: 5),

            Builder(
              builder: (context) {

                if (dobController.text.isEmpty) {
                  return const SizedBox();
                }

                final parts = dobController.text.split('/');

                if (parts.length != 3) {
                  return const SizedBox();
                }

                final dob = DateTime(
                  int.parse(parts[2]),
                  int.parse(parts[1]),
                  int.parse(parts[0]),
                );

                final today = DateTime.now();

                int age = today.year - dob.year;

                if (today.month < dob.month ||
                    (today.month == dob.month &&
                        today.day < dob.day)) {
                  age--;
                }

                if (age < 18) {
                  return const Padding(
                    padding: EdgeInsets.only(top: 5),
                    child: Text(
                      "Donor must be at least 18 years old",
                      style: TextStyle(
                        color: Colors.red,
                        fontSize: 12,
                      ),
                    ),
                  );
                }

                if (age > 65) {
                  return const Padding(
                    padding: EdgeInsets.only(top: 5),
                    child: Text(
                      "Maximum donor age is 65 years",
                      style: TextStyle(
                        color: Colors.red,
                        fontSize: 12,
                      ),
                    ),
                  );
                }

                return const SizedBox();

              },
            ),

                  const SizedBox(height: 30),

                  const SectionTitle(
                    title: "Donor Information",
                  ),

                  CustomTextField(
                    controller: weightController,
                    hintText: "Weight (kg)",
                    prefixIcon: Icons.monitor_weight,
                    keyboardType: TextInputType.number,

                    validator: (value) {

                      if (value == null || value.trim().isEmpty) {
                        return "Weight is required";
                      }

                      final weight = int.tryParse(value.trim());

                      if (weight == null) {
                        return "Enter a valid weight";
                      }

                      if (weight < 50) {
                        return "Weight should be at least 50 kg";
                      }

                      return null;
                    },

                  ),

                  const SizedBox(height: 18),

                  CustomDatePicker(
                    hint: "Last Blood Donation Date",
                    controller: lastDonationController,
                    onTap: _selectLastDonationDate,
                  ),
            const SizedBox(height: 5),

            Builder(
              builder: (context) {

                if (lastDonationController.text.isEmpty) {
                  return const SizedBox();
                }

                final parts = lastDonationController.text.split('/');

                if (parts.length != 3) {
                  return const SizedBox();
                }

                final donationDate = DateTime(
                  int.parse(parts[2]),
                  int.parse(parts[1]),
                  int.parse(parts[0]),
                );

                final today = DateTime.now();

                if (donationDate.isAfter(today)) {
                  return const Padding(
                    padding: EdgeInsets.only(top: 5),
                    child: Text(
                      "Future dates are not allowed",
                      style: TextStyle(
                        color: Colors.red,
                        fontSize: 12,
                      ),
                    ),
                  );
                }

                final difference = today.difference(donationDate).inDays;

                if (difference < 90) {
                  return Padding(
                    padding: const EdgeInsets.only(top: 5),
                    child: Text(
                      "You can donate again after ${90 - difference} days",
                      style: const TextStyle(
                        color: Colors.red,
                        fontSize: 12,
                      ),
                    ),
                  );
                }

                return const SizedBox();

              },
            ),
                  const SizedBox(height: 10),

                  Card(
                    elevation: 0,
                    color: Colors.white,
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(14),
                    ),
                    child: SwitchListTile(
                      value: willingToDonate,
                      activeThumbColor: AppColors.primary,
                      title: const Text("Available to Donate"),
                      subtitle: const Text(
                        "Turn off if you're temporarily unavailable.",
                      ),
                      onChanged: (value) {
                        setState(() {
                          willingToDonate = value;
                        });
                      },
                    ),
                  ),

                  const SizedBox(height: 25),
                  const SectionTitle(
                    title: "Address Information",
                  ),
                  const SizedBox(height: 15),

                  Card(
                    elevation: 0,
                    color: Colors.white,
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(12),
                    ),
                    child: Padding(
                      padding: const EdgeInsets.all(16),
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [

                          const Text(
                            "Current GPS Location",
                            style: TextStyle(
                              fontWeight: FontWeight.bold,
                              fontSize: 16,
                            ),
                          ),

                          const SizedBox(height: 10),

                          Text(
                            latitude.isEmpty
                                ? "Latitude : Loading..."
                                : "Latitude : $latitude",
                          ),

                          const SizedBox(height: 5),

                          Text(
                            longitude.isEmpty
                                ? "Longitude : Loading..."
                                : "Longitude : $longitude",
                          ),

                        ],
                      ),
                    ),
                  ),

                  const SizedBox(height: 18),

                  CustomDropdown(
                    hint: "State",
                    value: selectedState,
                    items: states,
                    onChanged: (value) {

                      setState(() {

                        selectedState = value;

                        selectedDistrict = null;

                        currentDistricts = districtMap[value] ?? [];

                      });

                    },
                  ),
                  const SizedBox(height: 18),

                  CustomDropdown(
                    hint: "District",
                    value: selectedDistrict,
                    items: currentDistricts,
                    onChanged: (value) {
                      setState(() {
                        selectedDistrict = value;
                      });
                    },
                  ),

                  const SizedBox(height: 18),

                  CustomTextField(
                    controller: cityController,
                    hintText: "City",
                    prefixIcon: Icons.location_on,

                    validator: (value) {

                      if (value == null || value.trim().isEmpty) {
                        return "City is required";
                      }

                      return null;
                    },

                  ),
                  const SizedBox(height: 18),

                  CustomTextField(
                    controller: pincodeController,
                    hintText: "Pincode",
                    prefixIcon: Icons.pin_drop,
                    keyboardType: TextInputType.number,

                    validator: (value) {

                      if (value == null || value.trim().isEmpty) {
                        return "Pincode is required";
                      }

                      if (!RegExp(r'^[0-9]{6}$').hasMatch(value.trim())) {
                        return "Enter a valid 6-digit pincode";
                      }

                      return null;
                    },

                  ),

                  const SizedBox(height: 25),

            CustomTextField(
              controller: passwordController,
              onChanged: _checkPasswordStrength,
              hintText: "Password",
              prefixIcon: Icons.lock,
              obscureText: obscurePassword,

              validator: (value) {

                if (value == null || value.isEmpty) {
                  return "Password is required";
                }

                if (value.length < 8) {
                  return "Password must be at least 8 characters";
                }

                if (!RegExp(r'[A-Z]').hasMatch(value)) {
                  return "Include at least one uppercase letter";
                }

                if (!RegExp(r'[a-z]').hasMatch(value)) {
                  return "Include at least one lowercase letter";
                }

                if (!RegExp(r'[0-9]').hasMatch(value)) {
                  return "Include at least one number";
                }

                if (!RegExp(r'[!@#\$%^&*(),.?":{}|<>]').hasMatch(value)) {
                  return "Include at least one special character";
                }

                return null;
              },

              suffixIcon: IconButton(
                icon: Icon(
                  obscurePassword
                      ? Icons.visibility_off
                      : Icons.visibility,
                ),
                onPressed: () {
                  setState(() {
                    obscurePassword = !obscurePassword;
                  });
                },

              ),

            ),

                  const SizedBox(height: 8),

                  Text(
                    "Password Strength: $passwordStrength",
                    style: TextStyle(
                      color: passwordStrengthColor,
                      fontWeight: FontWeight.bold,
                      fontSize: 14,
                    ),
                  ),

                  const SizedBox(height: 18),
            CustomTextField(
              controller: confirmPasswordController,
              hintText: "Confirm Password",
              prefixIcon: Icons.lock_outline,
              obscureText: obscureConfirmPassword,

              validator: (value) {

                if (value == null || value.isEmpty) {
                  return "Please confirm your password";
                }

                if (value != passwordController.text) {
                  return "Passwords do not match";
                }

                return null;
              },

              suffixIcon: IconButton(
                icon: Icon(
                  obscureConfirmPassword
                      ? Icons.visibility_off
                      : Icons.visibility,
                ),
                onPressed: () {
                  setState(() {
                    obscureConfirmPassword =
                    !obscureConfirmPassword;
                  });
                },
              ),
            ),

                  const SizedBox(height: 35),
                  Row(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [

                      Checkbox(
                        value: acceptTerms,
                        activeColor: AppColors.primary,
                        onChanged: (value) {
                          setState(() {
                            acceptTerms = value!;
                          });
                        },
                      ),

                      Expanded(
                        child: Padding(
                          padding: const EdgeInsets.only(top: 12),
                          child: RichText(
                            text: const TextSpan(
                              style: TextStyle(
                                color: Colors.black87,
                                fontSize: 14,
                              ),
                              children: [

                                TextSpan(
                                  text: "I agree to the ",
                                ),

                                TextSpan(
                                  text: "Terms & Conditions",
                                  style: TextStyle(
                                    color: AppColors.primary,
                                    fontWeight: FontWeight.bold,
                                  ),
                                ),

                                TextSpan(
                                  text: " and ",
                                ),

                                TextSpan(
                                  text: "Privacy Policy",
                                  style: TextStyle(
                                    color: AppColors.primary,
                                    fontWeight: FontWeight.bold,
                                  ),
                                ),

                              ],
                            ),
                          ),
                        ),
                      ),

                    ],
                  ),

                  const SizedBox(height: 20),
                  SizedBox(
                    width: double.infinity,
                    height: 55,
                    child: ElevatedButton(
                      onPressed: authProvider.isLoading
                          ? null
                          : () async {
                        print("STEP 1: Register button clicked");
                        if (!_formKey.currentState!.validate()) {
                          return;
                        }
                        if (!acceptTerms) {
                          _showSnackBar("Please accept Terms & Conditions");
                          return;
                        }
                        if (selectedGender == null) {
                          _showSnackBar("Please select Gender");
                          return;
                        }

                        if (selectedBloodGroup == null) {
                          _showSnackBar("Please select Blood Group");
                          return;
                        }

                        if (selectedState == null) {
                          _showSnackBar("Please select State");
                          return;
                        }

                        if (selectedDistrict == null) {
                          _showSnackBar("Please select District");
                          return;
                        }

                        if (dobController.text.isEmpty) {
                          _showSnackBar("Please select Date of Birth");
                          return;
                        }

                        if (currentPosition == null) {
                          _showSnackBar("Waiting for GPS location...");
                          return;
                        }
                        DonorRegisterRequest donor = DonorRegisterRequest(

                          // ==========================
                          // Personal Information
                          // ==========================

                          fullName: nameController.text.trim(),

                          email: emailController.text.trim(),

                          phoneNumber: phoneController.text.trim(),

                          gender: selectedGender!,

                          bloodGroup: _convertBloodGroup(selectedBloodGroup!),

                          dateOfBirth: _formatDateOfBirth(),

                          // ==========================
                          // Donor Information
                          // ==========================

                          weight: double.parse(
                            weightController.text.trim(),
                          ),

                          lastDonationDate: _formatLastDonationDate(),

                          available: willingToDonate,

                          // ==========================
                          // Address Information
                          // ==========================

                          state: selectedState!,

                          district: selectedDistrict!,

                          city: cityController.text.trim(),

                          pincode: pincodeController.text.trim(),

                          // ==========================
                          // GPS
                          // ==========================

                          latitude: currentPosition!.latitude,

                          longitude: currentPosition!.longitude,

                          // ==========================
                          // Authentication
                          // ==========================

                          password: passwordController.text.trim(),

                          confirmPassword: confirmPasswordController.text.trim(),

                        );

                        try {

                          print("========== REQUEST ==========");
                          print(jsonEncode(donor.toJson()));
                          print("=============================");

                          await authProvider.register(donor);

                          if (!mounted) return;

                          _showSuccessDialog();

                        } catch (e) {

                          if (!mounted) return;

                          _showSnackBar(e.toString());

                        }


                      },


                      child: authProvider.isLoading
                          ? const SizedBox(
                        height: 24,
                        width: 24,
                        child: CircularProgressIndicator(
                          strokeWidth: 2.5,
                          color: Colors.white,
                        ),
                      )
                          : const Text(
                        "Register",
                      ),
                    ),
                  ),
                  const SizedBox(height: 25),

                  Row(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [

                      const Text(
                        "Already have an account?",
                      ),

                      TextButton(
                        onPressed: () {
                          Navigator.pop(context);
                        },
                        child: const Text(
                          "Login",
                          style: TextStyle(
                            color: AppColors.primary,
                          ),
                        ),
                      ),
                    ],
                  ),
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }
}