import 'package:flutter/material.dart';
import '../models/blood_request_model.dart';
import '../services/blood_request_service.dart';

class BloodRequestScreen extends StatefulWidget {
  const BloodRequestScreen({super.key});

  @override
  State<BloodRequestScreen> createState() =>
      _BloodRequestScreenState();
}

class _BloodRequestScreenState
    extends State<BloodRequestScreen> {

  //==========================================
  // Form Key
  //==========================================

  final GlobalKey<FormState> _formKey =
  GlobalKey<FormState>();

  //==========================================
  // Text Controllers
  //==========================================

  final TextEditingController patientNameController =
  TextEditingController();

  final TextEditingController unitsController =
  TextEditingController();

  final TextEditingController hospitalNameController =
  TextEditingController();

  final TextEditingController hospitalAddressController =
  TextEditingController();

  final TextEditingController reasonController =
  TextEditingController();

  final TextEditingController requiredDateController =
  TextEditingController();

  final TextEditingController contactPersonController =
  TextEditingController();

  final TextEditingController contactMobileController =
  TextEditingController();

  final TextEditingController guardianNameController =
  TextEditingController();

  final TextEditingController guardianMobileController =
  TextEditingController();

  //==========================================
  // Service
  //==========================================

  final BloodRequestService bloodRequestService =
  BloodRequestService();

  //==========================================
  // Variables
  //==========================================

  bool isLoading = false;

  String selectedBloodGroup = "A+";
  final Map<String, String> bloodGroupMap = {
    "A+": "A_POSITIVE",
    "A-": "A_NEGATIVE",
    "B+": "B_POSITIVE",
    "B-": "B_NEGATIVE",
    "AB+": "AB_POSITIVE",
    "AB-": "AB_NEGATIVE",
    "O+": "O_POSITIVE",
    "O-": "O_NEGATIVE",
  };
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

  //==========================================
  // Date Picker
  //==========================================

  Future<void> selectDate() async {

    DateTime? pickedDate =
    await showDatePicker(

      context: context,

      initialDate: DateTime.now(),

      firstDate: DateTime.now(),

      lastDate: DateTime(2035),

    );

    if (pickedDate != null) {

      requiredDateController.text =
          pickedDate
              .toIso8601String()
              .split("T")
              .first;
    }
  }

  //==========================================
  // Dispose Controllers
  //==========================================

  @override
  void dispose() {

    patientNameController.dispose();

    unitsController.dispose();

    hospitalNameController.dispose();

    hospitalAddressController.dispose();

    reasonController.dispose();

    requiredDateController.dispose();

    contactPersonController.dispose();

    contactMobileController.dispose();

    guardianNameController.dispose();

    guardianMobileController.dispose();

    super.dispose();
  }
//==========================================
// Submit Blood Request
//==========================================

  Future<void> submitRequest() async {
    print("submitRequest() called");

    if (!_formKey.currentState!.validate()) {
      return;
    }
    setState(() {
      isLoading = true;
    });
    BloodRequestModel request = BloodRequestModel(

      patientName: patientNameController.text,

      bloodGroup: bloodGroupMap[selectedBloodGroup]!,

      unitsRequired: int.parse(unitsController.text),

      hospitalName: hospitalNameController.text,

      hospitalAddress: hospitalAddressController.text,

      reason: reasonController.text,

      requiredDate: requiredDateController.text,

      contactPersonName: contactPersonController.text,

      contactPersonMobile: contactMobileController.text,

      guardianName: guardianNameController.text,

      guardianMobile: guardianMobileController.text,
    );
    print("Calling BloodRequestService...");
    bool success =
    await bloodRequestService.createBloodRequest(request);
    print("Returned from BloodRequestService");
    print("API Success = $success");
    setState(() {
      isLoading = false;
    });
    if (success) {

      if (!mounted) return;

      ScaffoldMessenger.of(context).showSnackBar(

        const SnackBar(
          backgroundColor: Colors.green,
          content: Text(
            "Blood Request Submitted Successfully",
          ),
        ),

      );
      patientNameController.clear();

      unitsController.clear();

      hospitalNameController.clear();

      hospitalAddressController.clear();

      reasonController.clear();

      requiredDateController.clear();

      contactPersonController.clear();

      contactMobileController.clear();

      guardianNameController.clear();

      guardianMobileController.clear();

      setState(() {
        selectedBloodGroup = "A+";
      });
    } else {

      if (!mounted) return;

      ScaffoldMessenger.of(context).showSnackBar(

        const SnackBar(
          backgroundColor: Colors.red,
          content: Text(
            "Failed to Submit Blood Request",
          ),
        ),

      );

    }
  }
  @override
  Widget build(BuildContext context) {

    return Scaffold(

      appBar: AppBar(

        title: const Text(
          "Request Blood",
        ),

        centerTitle: true,

        backgroundColor: Colors.red,

      ),

      body: SingleChildScrollView(

        padding: const EdgeInsets.all(16),

        child: Form(

          key: _formKey,

          child: Column(

            crossAxisAlignment: CrossAxisAlignment.start,

            children: [

              //==========================================
              // Patient Name
              //==========================================

              TextFormField(

                controller: patientNameController,

                decoration: const InputDecoration(

                  labelText: "Patient Name",

                  prefixIcon: Icon(Icons.person),

                  border: OutlineInputBorder(),

                ),

                validator: (value) {

                  if (value == null || value.isEmpty) {

                    return "Enter Patient Name";

                  }

                  return null;

                },

              ),

              const SizedBox(height: 18),

              //==========================================
              // Blood Group Dropdown
              //==========================================

              DropdownButtonFormField<String>(

                value: selectedBloodGroup,

                decoration: const InputDecoration(

                  labelText: "Blood Group",

                  prefixIcon: Icon(Icons.bloodtype),

                  border: OutlineInputBorder(),

                ),

                items: bloodGroups.map(

                      (group) {

                    return DropdownMenuItem(

                      value: group,

                      child: Text(group),

                    );

                  },

                ).toList(),

                onChanged: (value) {

                  setState(() {

                    selectedBloodGroup = value!;

                  });

                },

              ),

              const SizedBox(height: 18),

              //==========================================
              // Units Required
              //==========================================

              TextFormField(

                controller: unitsController,

                keyboardType: TextInputType.number,

                decoration: const InputDecoration(

                  labelText: "Units Required",

                  prefixIcon: Icon(Icons.water_drop),

                  border: OutlineInputBorder(),

                ),

                validator: (value) {

                  if (value == null || value.isEmpty) {

                    return "Enter Units Required";

                  }

                  return null;

                },

              ),

              const SizedBox(height: 18),

              //==========================================
              // Hospital Name
              //==========================================

              TextFormField(

                controller: hospitalNameController,

                decoration: const InputDecoration(

                  labelText: "Hospital Name",

                  prefixIcon: Icon(Icons.local_hospital),

                  border: OutlineInputBorder(),

                ),

                validator: (value) {

                  if (value == null || value.isEmpty) {

                    return "Enter Hospital Name";

                  }

                  return null;

                },

              ),

              const SizedBox(height: 18),

              //==========================================
              // Hospital Address
              //==========================================

              TextFormField(

                controller: hospitalAddressController,

                maxLines: 2,

                decoration: const InputDecoration(

                  labelText: "Hospital Address",

                  prefixIcon: Icon(Icons.location_on),

                  border: OutlineInputBorder(),

                ),

                validator: (value) {

                  if (value == null || value.isEmpty) {

                    return "Enter Hospital Address";

                  }

                  return null;

                },

              ),
              const SizedBox(height: 18),
              //==========================================
// Reason
//==========================================

              TextFormField(

                controller: reasonController,

                maxLines: 3,

                decoration: const InputDecoration(

                  labelText: "Reason",

                  prefixIcon: Icon(Icons.description),

                  border: OutlineInputBorder(),

                ),

                validator: (value) {

                  if (value == null || value.isEmpty) {

                    return "Enter Reason";

                  }

                  return null;

                },

              ),

              const SizedBox(height: 18),

//==========================================
// Required Date
//==========================================

              TextFormField(

                controller: requiredDateController,

                readOnly: true,

                onTap: selectDate,

                decoration: const InputDecoration(

                  labelText: "Required Date",

                  prefixIcon: Icon(Icons.calendar_month),

                  suffixIcon: Icon(Icons.arrow_drop_down),

                  border: OutlineInputBorder(),

                ),

                validator: (value) {

                  if (value == null || value.isEmpty) {

                    return "Select Required Date";

                  }

                  return null;

                },

              ),

              const SizedBox(height: 18),

//==========================================
// Contact Person Name
//==========================================

              TextFormField(

                controller: contactPersonController,

                decoration: const InputDecoration(

                  labelText: "Contact Person Name",

                  prefixIcon: Icon(Icons.person_outline),

                  border: OutlineInputBorder(),

                ),

                validator: (value) {

                  if (value == null || value.isEmpty) {

                    return "Enter Contact Person Name";

                  }

                  return null;

                },

              ),

              const SizedBox(height: 18),

//==========================================
// Contact Person Mobile
//==========================================

              TextFormField(

                controller: contactMobileController,

                keyboardType: TextInputType.phone,

                decoration: const InputDecoration(

                  labelText: "Contact Person Mobile",

                  prefixIcon: Icon(Icons.phone),

                  border: OutlineInputBorder(),

                ),

                validator: (value) {

                  if (value == null || value.length != 10) {

                    return "Enter Valid Mobile Number";

                  }

                  return null;

                },

              ),

              const SizedBox(height: 18),

//==========================================
// Guardian Name
//==========================================

              TextFormField(

                controller: guardianNameController,

                decoration: const InputDecoration(

                  labelText: "Guardian Name",

                  prefixIcon: Icon(Icons.family_restroom),

                  border: OutlineInputBorder(),

                ),

                validator: (value) {

                  if (value == null || value.isEmpty) {

                    return "Enter Guardian Name";

                  }

                  return null;

                },

              ),

              const SizedBox(height: 18),

//==========================================
// Guardian Mobile
//==========================================

              TextFormField(

                controller: guardianMobileController,

                keyboardType: TextInputType.phone,

                decoration: const InputDecoration(

                  labelText: "Guardian Mobile",

                  prefixIcon: Icon(Icons.call),

                  border: OutlineInputBorder(),

                ),

                validator: (value) {

                  if (value == null || value.length != 10) {

                    return "Enter Valid Guardian Mobile";

                  }

                  return null;

                },

              ),

              const SizedBox(height: 30),
              SizedBox(
                width: double.infinity,
                height: 55,
                child: ElevatedButton(
                  onPressed: isLoading
                      ? null
                      : submitRequest,

                  style: ElevatedButton.styleFrom(
                    backgroundColor: Colors.red,
                    foregroundColor: Colors.white,

                    shape: RoundedRectangleBorder(

                      borderRadius: BorderRadius.circular(12),
                  ),
                  ),
                  child: const Text(
                    "Submit Blood Request",
                    style: TextStyle(
                      fontSize: 18,
                      color: Colors.white,
                    ),
                  ),


                ),
              ),

              const SizedBox(height: 20),

            ],

          ),

        ),

      ),

    );
  }
}
