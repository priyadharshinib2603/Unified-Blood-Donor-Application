import 'package:flutter/material.dart';
import '../models/create_blood_request.dart';
import '../models/hospital_blood_request_response.dart';
import '../services/hospital_api_service.dart';
class CreateBloodRequestScreen extends StatefulWidget {
  const CreateBloodRequestScreen({
    super.key,
  });

  @override
  State<CreateBloodRequestScreen> createState() =>
      _CreateBloodRequestScreenState();
}

class _CreateBloodRequestScreenState
    extends State<CreateBloodRequestScreen> {
// ==========================================
// API SERVICE
// ==========================================

  final HospitalApiService _hospitalApiService =
  HospitalApiService();

// ==========================================
// SUBMITTING STATE
// ==========================================

  bool _isSubmitting = false;
  // ==========================================
// SUBMIT BLOOD REQUEST
// ==========================================

  Future<void> _submitBloodRequest() async {

    // ==========================================
    // Validate Form
    // ==========================================

    if (!_formKey.currentState!.validate()) {
      return;
    }

    // ==========================================
    // Validate Required Date
    // ==========================================

    if (_selectedRequiredDate == null) {

      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(
          content: Text(
            "Please select the required date.",
          ),
        ),
      );

      return;
    }

    // ==========================================
    // Validate Required Time
    // ==========================================

    if (_selectedRequiredTime == null) {

      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(
          content: Text(
            "Please select the required time.",
          ),
        ),
      );

      return;
    }

    // ==========================================
    // Prevent Multiple Submissions
    // ==========================================

    if (_isSubmitting) {
      return;
    }

    setState(() {
      _isSubmitting = true;
    });

    try {

      // ==========================================
      // Build Required Date
      // ==========================================

      final requiredDate =
      _formatDate(
        _selectedRequiredDate!,
      );

      // ==========================================
      // Build Required Before
      // ==========================================

      final requiredBefore =
      DateTime(
        _selectedRequiredDate!.year,
        _selectedRequiredDate!.month,
        _selectedRequiredDate!.day,
        _selectedRequiredTime!.hour,
        _selectedRequiredTime!.minute,
      ).toIso8601String();

      // ==========================================
      // Create Request Model
      // ==========================================

      final request =
      CreateBloodRequest(

        patientName:
        _patientNameController.text.trim(),

        patientAge:
        int.parse(
          _patientAgeController.text.trim(),
        ),

        patientContactMobile:
        _patientContactController.text.trim(),

        bloodGroup:
        _selectedBloodGroup!,

        unitsRequired:
        int.parse(
          _unitsController.text.trim(),
        ),

        reason:
        _reasonController.text.trim(),

        requiredDate:
        requiredDate,

        patientCondition:
        _selectedPatientCondition!,

        urgencyLevel:
        _selectedUrgencyLevel!,

        requiredBefore:
        requiredBefore,

        contactPersonName:
        _contactPersonNameController.text.trim(),

        contactPersonMobile:
        _contactPersonMobileController.text.trim(),
      );

      // ==========================================
      // SEND TO BACKEND
      // ==========================================

      final HospitalBloodRequestResponse response =
      await _hospitalApiService
          .createBloodRequest(
        request.toJson(),
      );

      // ==========================================
      // Check Widget
      // ==========================================

      if (!mounted) {
        return;
      }

      // ==========================================
      // Success Message
      // ==========================================

      // ==========================================
// SUCCESS MESSAGE
// ==========================================

      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(
          content: Text(
            "Blood request #${response.id} created successfully.",
          ),
        ),
      );

// ==========================================
// RETURN TO MY BLOOD REQUESTS
// ==========================================

      Navigator.pop(context);

    } catch (e) {

      // ==========================================
      // Check Widget
      // ==========================================

      if (!mounted) {
        return;
      }

      // ==========================================
      // Show Error
      // ==========================================

      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(
          content: Text(
            e.toString().replaceFirst(
              "Exception: ",
              "",
            ),
          ),
        ),
      );

    } finally {

      // ==========================================
      // Stop Loading
      // ==========================================

      if (mounted) {

        setState(() {
          _isSubmitting = false;
        });
      }
    }
  }
  // ==========================================
// CLEAR FORM
// ==========================================

  void _clearForm() {

    _patientNameController.clear();
    _patientAgeController.clear();
    _patientContactController.clear();

    _unitsController.clear();
    _reasonController.clear();

    _contactPersonNameController.clear();
    _contactPersonMobileController.clear();

    setState(() {

      _selectedBloodGroup = null;

      _selectedPatientCondition = null;

      _selectedUrgencyLevel = null;

      _selectedRequiredDate = null;

      _selectedRequiredTime = null;
    });
  }
  // ==========================================
  // FORM KEY
  // ==========================================

  final _formKey = GlobalKey<FormState>();

  // ==========================================
  // PATIENT INFORMATION
  // ==========================================

  final TextEditingController _patientNameController =
  TextEditingController();

  final TextEditingController _patientAgeController =
  TextEditingController();

  final TextEditingController _patientContactController =
  TextEditingController();

  // ==========================================
  // BLOOD REQUIREMENT
  // ==========================================

  final TextEditingController _unitsController =
  TextEditingController();

  final TextEditingController _reasonController =
  TextEditingController();

  String? _selectedBloodGroup;

  // ==========================================
  // URGENCY INFORMATION
  // ==========================================

  String? _selectedPatientCondition;

  String? _selectedUrgencyLevel;

  DateTime? _selectedRequiredDate;

  TimeOfDay? _selectedRequiredTime;

  // ==========================================
  // CONTACT INFORMATION
  // ==========================================

  final TextEditingController _contactPersonNameController =
  TextEditingController();

  final TextEditingController _contactPersonMobileController =
  TextEditingController();

  // ==========================================
  // DISPOSE
  // ==========================================

  @override
  void dispose() {
    _patientNameController.dispose();
    _patientAgeController.dispose();
    _patientContactController.dispose();

    _unitsController.dispose();
    _reasonController.dispose();

    _contactPersonNameController.dispose();
    _contactPersonMobileController.dispose();

    super.dispose();
  }

  // ==========================================
  // BUILD
  // ==========================================

  @override
  Widget build(BuildContext context) {

    return Scaffold(

      // ==========================================
      // APP BAR
      // ==========================================

      appBar: AppBar(
        title: const Text(
          "Create Blood Request",
        ),
        centerTitle: true,
      ),

      // ==========================================
      // BODY
      // ==========================================

      body: Form(
        key: _formKey,

        child: SingleChildScrollView(

          padding: const EdgeInsets.all(16),

          child: Column(
            crossAxisAlignment:
            CrossAxisAlignment.start,

            children: [

              // ==========================================
              // PATIENT INFORMATION
              // ==========================================

              _buildSectionTitle(
                "Patient Information",
              ),

              const SizedBox(height: 12),

              _buildTextField(
                controller:
                _patientNameController,
                label:
                "Patient Name",
                icon:
                Icons.person_outline,
              ),

              const SizedBox(height: 12),

              _buildTextField(
                controller:
                _patientAgeController,
                label:
                "Patient Age",
                icon:
                Icons.cake_outlined,
                keyboardType:
                TextInputType.number,
              ),

              const SizedBox(height: 12),

              _buildTextField(
                controller:
                _patientContactController,
                label:
                "Patient Contact Number",
                icon:
                Icons.phone_outlined,
                keyboardType:
                TextInputType.phone,
              ),

              const SizedBox(height: 24),

              // ==========================================
              // BLOOD REQUIREMENT
              // ==========================================

              _buildSectionTitle(
                "Blood Requirement",
              ),

              const SizedBox(height: 12),

              _buildBloodGroupDropdown(),

              const SizedBox(height: 12),

              _buildTextField(
                controller:
                _unitsController,
                label:
                "Units Required",
                icon:
                Icons.bloodtype_outlined,
                keyboardType:
                TextInputType.number,
              ),

              const SizedBox(height: 12),

              _buildTextField(
                controller:
                _reasonController,
                label:
                "Reason for Blood Requirement",
                icon:
                Icons.description_outlined,
                maxLines: 3,
              ),

              const SizedBox(height: 24),

              // ==========================================
              // URGENCY INFORMATION
              // ==========================================

              _buildSectionTitle(
                "Urgency Information",
              ),

              const SizedBox(height: 12),

              _buildPatientConditionDropdown(),

              const SizedBox(height: 12),

              _buildUrgencyDropdown(),

              const SizedBox(height: 12),

              _buildRequiredDateField(),

              const SizedBox(height: 12),

              _buildRequiredTimeField(),

              const SizedBox(height: 24),

              // ==========================================
              // CONTACT INFORMATION
              // ==========================================

              _buildSectionTitle(
                "Contact Information",
              ),

              const SizedBox(height: 12),

              _buildTextField(
                controller:
                _contactPersonNameController,
                label:
                "Contact Person Name",
                icon:
                Icons.contact_phone_outlined,
              ),

              const SizedBox(height: 12),

              _buildTextField(
                controller:
                _contactPersonMobileController,
                label:
                "Contact Person Mobile",
                icon:
                Icons.phone_outlined,
                keyboardType:
                TextInputType.phone,
              ),

              const SizedBox(height: 30),

              // ==========================================
              // SUBMIT BUTTON
              // ==========================================

              SizedBox(
                width: double.infinity,

                height: 52,

                child: ElevatedButton(
                  onPressed: _isSubmitting
                      ? null
                      : _submitBloodRequest,

                  child: _isSubmitting
                      ? const SizedBox(
                    height: 22,
                    width: 22,
                    child: CircularProgressIndicator(
                      strokeWidth: 2,
                    ),
                  )
                      : const Text(
                    "Submit Blood Request",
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

  // ==========================================
  // SECTION TITLE
  // ==========================================

  Widget _buildSectionTitle(
      String title,
      ) {
    return Text(
      title,

      style: const TextStyle(
        fontSize: 18,
        fontWeight: FontWeight.bold,
      ),
    );
  }

  // ==========================================
  // TEXT FIELD
  // ==========================================

  Widget _buildTextField({
    required TextEditingController controller,
    required String label,
    required IconData icon,
    TextInputType? keyboardType,
    int maxLines = 1,
  }) {

    return TextFormField(
      controller: controller,

      keyboardType:
      keyboardType,

      maxLines:
      maxLines,

      decoration: InputDecoration(
        labelText: label,
        prefixIcon: Icon(icon),

        border:
        const OutlineInputBorder(),
      ),

      validator: (value) {

        if (value == null ||
            value.trim().isEmpty) {

          return "$label is required";
        }

        return null;
      },
    );
  }

  // ==========================================
  // BLOOD GROUP DROPDOWN
  // ==========================================

  Widget _buildBloodGroupDropdown() {

    const bloodGroups = [
      "A_POSITIVE",
      "A_NEGATIVE",
      "B_POSITIVE",
      "B_NEGATIVE",
      "AB_POSITIVE",
      "AB_NEGATIVE",
      "O_POSITIVE",
      "O_NEGATIVE",
    ];

    return DropdownButtonFormField<String>(
      initialValue:
      _selectedBloodGroup,

      decoration: const InputDecoration(
        labelText: "Blood Group",
        prefixIcon:
        Icon(Icons.bloodtype_outlined),
        border:
        OutlineInputBorder(),
      ),

      items: bloodGroups
          .map(
            (group) =>
            DropdownMenuItem<String>(
              value: group,
              child: Text(group),
            ),
      )
          .toList(),

      onChanged: (value) {
        setState(() {
          _selectedBloodGroup = value;
        });
      },

      validator: (value) {

        if (value == null ||
            value.isEmpty) {

          return "Blood Group is required";
        }

        return null;
      },
    );
  }

  // ==========================================
  // PATIENT CONDITION DROPDOWN
  // ==========================================

  Widget _buildPatientConditionDropdown() {

    const conditions = [
      "CRITICAL",
      "SERIOUS",
      "STABLE",
    ];

    return DropdownButtonFormField<String>(
      initialValue:
      _selectedPatientCondition,

      decoration: const InputDecoration(
        labelText: "Patient Condition",
        prefixIcon:
        Icon(Icons.monitor_heart_outlined),
        border:
        OutlineInputBorder(),
      ),

      items: conditions
          .map(
            (condition) =>
            DropdownMenuItem<String>(
              value: condition,
              child: Text(condition),
            ),
      )
          .toList(),

      onChanged: (value) {
        setState(() {
          _selectedPatientCondition =
              value;
        });
      },

      validator: (value) {

        if (value == null ||
            value.isEmpty) {

          return "Patient Condition is required";
        }

        return null;
      },
    );
  }

  // ==========================================
  // URGENCY DROPDOWN
  // ==========================================

  Widget _buildUrgencyDropdown() {

    const urgencyLevels = [
      "CRITICAL",
      "HIGH",
      "MEDIUM",
      "LOW",
    ];

    return DropdownButtonFormField<String>(
      initialValue:
      _selectedUrgencyLevel,

      decoration: const InputDecoration(
        labelText: "Urgency Level",
        prefixIcon:
        Icon(Icons.warning_amber_outlined),
        border:
        OutlineInputBorder(),
      ),

      items: urgencyLevels
          .map(
            (level) =>
            DropdownMenuItem<String>(
              value: level,
              child: Text(level),
            ),
      )
          .toList(),

      onChanged: (value) {
        setState(() {
          _selectedUrgencyLevel =
              value;
        });
      },

      validator: (value) {

        if (value == null ||
            value.isEmpty) {

          return "Urgency Level is required";
        }

        return null;
      },
    );
  }

  // ==========================================
  // REQUIRED DATE
  // ==========================================

  Widget _buildRequiredDateField() {

    return InkWell(
      onTap: _selectRequiredDate,

      child: InputDecorator(
        decoration: const InputDecoration(
          labelText: "Required Date",
          prefixIcon:
          Icon(Icons.calendar_today),
          border:
          OutlineInputBorder(),
        ),

        child: Text(
          _selectedRequiredDate == null
              ? "Select required date"
              : _formatDate(
            _selectedRequiredDate!,
          ),
        ),
      ),
    );
  }

  // ==========================================
  // REQUIRED TIME
  // ==========================================

  Widget _buildRequiredTimeField() {

    return InkWell(
      onTap: _selectRequiredTime,

      child: InputDecorator(
        decoration: const InputDecoration(
          labelText: "Required Before",
          prefixIcon:
          Icon(Icons.access_time),
          border:
          OutlineInputBorder(),
        ),

        child: Text(
          _selectedRequiredTime == null
              ? "Select required time"
              : _selectedRequiredTime!
              .format(context),
        ),
      ),
    );
  }

  // ==========================================
  // SELECT DATE
  // ==========================================

  Future<void> _selectRequiredDate() async {

    final now = DateTime.now();

    final selected =
    await showDatePicker(
      context: context,

      initialDate: now,

      firstDate: now,

      lastDate: DateTime(
        now.year + 1,
      ),
    );

    if (selected == null) return;

    setState(() {
      _selectedRequiredDate =
          selected;
    });
  }

  // ==========================================
  // SELECT TIME
  // ==========================================

  Future<void> _selectRequiredTime() async {

    final selected =
    await showTimePicker(
      context: context,

      initialTime:
      TimeOfDay.now(),
    );

    if (selected == null) return;

    setState(() {
      _selectedRequiredTime =
          selected;
    });
  }

  // ==========================================
  // FORMAT DATE
  // ==========================================

  String _formatDate(
      DateTime date,
      ) {

    final month =
    date.month
        .toString()
        .padLeft(2, "0");

    final day =
    date.day
        .toString()
        .padLeft(2, "0");

    return "${date.year}-$month-$day";
  }
}