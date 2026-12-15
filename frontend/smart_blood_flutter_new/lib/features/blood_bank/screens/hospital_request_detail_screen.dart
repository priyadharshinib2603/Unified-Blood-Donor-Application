import 'package:flutter/material.dart';

import '../models/hospital_blood_request_model.dart';
import '../services/hospital_request_api_service.dart';

class HospitalRequestDetailScreen extends StatefulWidget {
  final int requestId;

  const HospitalRequestDetailScreen({
    super.key,
    required this.requestId,
  });

  @override
  State<HospitalRequestDetailScreen> createState() =>
      _HospitalRequestDetailScreenState();
}

class _HospitalRequestDetailScreenState
    extends State<HospitalRequestDetailScreen> {

  // ==========================================================
  // API SERVICE
  // ==========================================================

  final HospitalRequestApiService _apiService =
      HospitalRequestApiService.instance;

  // ==========================================================
  // STATE
  // ==========================================================

  HospitalBloodRequestModel? _request;

  bool _isLoading = true;

  bool _isProcessingAction = false;

  String? _errorMessage;

  // ==========================================================
  // INIT
  // ==========================================================

  @override
  void initState() {
    super.initState();

    _loadRequest();
  }

  // ==========================================================
  // LOAD REQUEST
  // ==========================================================

  Future<void> _loadRequest() async {
    if (!mounted) {
      return;
    }

    setState(() {
      _isLoading = true;
      _errorMessage = null;
    });

    try {
      final request =
      await _apiService.getBloodBankRequestById(
        widget.requestId,
      );

      if (!mounted) {
        return;
      }

      setState(() {
        _request = request;
        _isLoading = false;
      });
    } catch (e) {
      if (!mounted) {
        return;
      }

      setState(() {
        _isLoading = false;
        _errorMessage = _cleanErrorMessage(e);
      });
    }
  }

  // ==========================================================
  // APPROVE CONFIRMATION
  // ==========================================================

  Future<void> _confirmApprove() async {
    if (_request == null ||
        _request!.requestId == null) {
      return;
    }

    final request = _request!;

    if (request.status.toUpperCase() != "PENDING") {
      _showMessage(
        "Only pending requests can be approved.",
        isError: true,
      );
      return;
    }

    if (request.sufficientUnits != true) {
      _showMessage(
        "There are not enough blood units available.",
        isError: true,
      );
      return;
    }

    final bool? confirmed =
    await showDialog<bool>(
      context: context,
      builder: (dialogContext) {
        return AlertDialog(
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(18),
          ),
          title: const Row(
            children: [
              Icon(
                Icons.check_circle,
                color: Colors.green,
              ),
              SizedBox(width: 10),
              Text("Approve Request"),
            ],
          ),
          content: Text(
            "Are you sure you want to approve "
                "this request for "
                "${request.unitsRequired} unit(s) "
                "of ${request.bloodGroup} blood?",
          ),
          actions: [
            TextButton(
              onPressed: () {
                Navigator.of(dialogContext)
                    .pop(false);
              },
              child: const Text("Cancel"),
            ),
            ElevatedButton.icon(
              style: ElevatedButton.styleFrom(
                backgroundColor: Colors.green,
                foregroundColor: Colors.white,
              ),
              onPressed: () {
                Navigator.of(dialogContext)
                    .pop(true);
              },
              icon: const Icon(Icons.check),
              label: const Text("Approve"),
            ),
          ],
        );
      },
    );

    if (confirmed == true) {
      await _approveRequest();
    }
  }

  // ==========================================================
  // APPROVE REQUEST
  // ==========================================================

  Future<void> _approveRequest() async {
    if (_request?.requestId == null ||
        _isProcessingAction) {
      return;
    }

    setState(() {
      _isProcessingAction = true;
    });

    try {
      await _apiService.approveRequest(
        _request!.requestId!,
      );

      if (!mounted) {
        return;
      }

      _showMessage(
        "Blood request approved successfully.",
      );

      await _loadRequest();
    } catch (e) {
      if (!mounted) {
        return;
      }

      _showMessage(
        _cleanErrorMessage(e),
        isError: true,
      );
    } finally {
      if (!mounted) {
        return;
      }

      setState(() {
        _isProcessingAction = false;
      });
    }
  }

  // ==========================================================
  // REJECT CONFIRMATION
  // ==========================================================

  Future<void> _confirmReject() async {
    if (_request == null ||
        _request!.requestId == null) {
      return;
    }

    if (_request!.status.toUpperCase() != "PENDING") {
      _showMessage(
        "Only pending requests can be rejected.",
        isError: true,
      );
      return;
    }

    final bool? confirmed =
    await showDialog<bool>(
      context: context,
      builder: (dialogContext) {
        return AlertDialog(
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(18),
          ),
          title: const Row(
            children: [
              Icon(
                Icons.cancel,
                color: Colors.red,
              ),
              SizedBox(width: 10),
              Text("Reject Request"),
            ],
          ),
          content: const Text(
            "Are you sure you want to reject "
                "this blood request?",
          ),
          actions: [
            TextButton(
              onPressed: () {
                Navigator.of(dialogContext)
                    .pop(false);
              },
              child: const Text("Cancel"),
            ),
            ElevatedButton.icon(
              style: ElevatedButton.styleFrom(
                backgroundColor: Colors.red,
                foregroundColor: Colors.white,
              ),
              onPressed: () {
                Navigator.of(dialogContext)
                    .pop(true);
              },
              icon: const Icon(Icons.close),
              label: const Text("Reject"),
            ),
          ],
        );
      },
    );

    if (confirmed == true) {
      await _rejectRequest();
    }
  }

  // ==========================================================
  // REJECT REQUEST
  // ==========================================================

  Future<void> _rejectRequest() async {
    if (_request?.requestId == null ||
        _isProcessingAction) {
      return;
    }

    setState(() {
      _isProcessingAction = true;
    });

    try {
      await _apiService.rejectRequest(
        _request!.requestId!,
      );

      if (!mounted) {
        return;
      }

      _showMessage(
        "Blood request rejected.",
        isError: false,
      );

      await _loadRequest();
    } catch (e) {
      if (!mounted) {
        return;
      }

      _showMessage(
        _cleanErrorMessage(e),
        isError: true,
      );
    } finally {
      if (!mounted) {
        return;
      }

      setState(() {
        _isProcessingAction = false;
      });
    }
  }

  // ==========================================================
  // MESSAGE
  // ==========================================================

  void _showMessage(
      String message, {
        bool isError = false,
      }) {
    ScaffoldMessenger.of(context)
      ..hideCurrentSnackBar()
      ..showSnackBar(
        SnackBar(
          content: Text(message),
          backgroundColor:
          isError ? Colors.red : Colors.green,
          behavior: SnackBarBehavior.floating,
        ),
      );
  }

  // ==========================================================
  // ERROR MESSAGE
  // ==========================================================

  String _cleanErrorMessage(Object error) {
    final String message =
    error.toString().trim();

    if (message.startsWith("Exception: ")) {
      return message.substring(
        "Exception: ".length,
      );
    }

    if (message.isEmpty) {
      return "Something went wrong.";
    }

    return message;
  }

  // ==========================================================
  // STATUS COLOR
  // ==========================================================

  Color _statusColor(String? status) {
    switch (status?.toUpperCase()) {
      case "PENDING":
        return Colors.orange;

      case "APPROVED":
      case "ACCEPTED":
        return Colors.green;

      case "FULFILLED":
      case "COMPLETED":
        return Colors.blue;

      case "REJECTED":
      case "CANCELLED":
      case "EXPIRED":
        return Colors.red;

      default:
        return Colors.grey;
    }
  }

  // ==========================================================
  // BUILD
  // ==========================================================

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text(
          "Blood Request Details",
          style: TextStyle(
            fontWeight: FontWeight.bold,
          ),
        ),
        actions: [
          IconButton(
            onPressed:
            _isLoading || _isProcessingAction
                ? null
                : _loadRequest,
            icon: const Icon(Icons.refresh),
            tooltip: "Refresh",
          ),
        ],
      ),
      body: _buildBody(),
    );
  }

  // ==========================================================
  // BODY
  // ==========================================================

  Widget _buildBody() {
    if (_isLoading) {
      return const Center(
        child: CircularProgressIndicator(),
      );
    }

    if (_errorMessage != null) {
      return _buildErrorState();
    }

    if (_request == null) {
      return const Center(
        child: Text(
          "Blood request details not found.",
        ),
      );
    }

    return RefreshIndicator(
      onRefresh: _loadRequest,
      child: SingleChildScrollView(
        physics:
        const AlwaysScrollableScrollPhysics(),
        padding: const EdgeInsets.all(16),
        child: Column(
          children: [
            _buildRequestDetails(
              _request!,
            ),

            const SizedBox(height: 16),

            _buildActionSection(
              _request!,
            ),

            const SizedBox(height: 24),
          ],
        ),
      ),
    );
  }

  // ==========================================================
  // ERROR STATE
  // ==========================================================

  Widget _buildErrorState() {
    return Center(
      child: Padding(
        padding: const EdgeInsets.all(24),
        child: Column(
          mainAxisAlignment:
          MainAxisAlignment.center,
          children: [
            Icon(
              Icons.error_outline,
              size: 60,
              color: Colors.red.shade400,
            ),

            const SizedBox(height: 16),

            const Text(
              "Unable to load request details",
              textAlign: TextAlign.center,
              style: TextStyle(
                fontSize: 19,
                fontWeight: FontWeight.bold,
              ),
            ),

            const SizedBox(height: 8),

            Text(
              _errorMessage ??
                  "Something went wrong.",
              textAlign: TextAlign.center,
              style: TextStyle(
                color: Colors.grey.shade600,
              ),
            ),

            const SizedBox(height: 20),

            ElevatedButton.icon(
              onPressed: _loadRequest,
              icon: const Icon(Icons.refresh),
              label: const Text("Try Again"),
            ),
          ],
        ),
      ),
    );
  }

  // ==========================================================
  // REQUEST DETAILS
  // ==========================================================

  Widget _buildRequestDetails(
      HospitalBloodRequestModel request,
      ) {
    final String status =
    request.status.toUpperCase();

    return Column(
      crossAxisAlignment:
      CrossAxisAlignment.start,
      children: [

        // ======================================================
        // REQUEST HEADER
        // ======================================================

        Card(
          elevation: 2,
          shape: RoundedRectangleBorder(
            borderRadius:
            BorderRadius.circular(18),
          ),
          child: Padding(
            padding: const EdgeInsets.all(18),
            child: Column(
              children: [
                Row(
                  children: [
                    Container(
                      width: 58,
                      height: 58,
                      decoration: BoxDecoration(
                        color: Colors.red.shade50,
                        borderRadius:
                        BorderRadius.circular(15),
                      ),
                      child: Icon(
                        Icons.bloodtype,
                        size: 34,
                        color:
                        Colors.red.shade700,
                      ),
                    ),

                    const SizedBox(width: 14),

                    Expanded(
                      child: Column(
                        crossAxisAlignment:
                        CrossAxisAlignment.start,
                        children: [
                          const Text(
                            "Blood Request",
                            style: TextStyle(
                              fontSize: 20,
                              fontWeight:
                              FontWeight.bold,
                            ),
                          ),

                          const SizedBox(height: 5),

                          Text(
                            "Request ID: "
                                "#${request.requestId}",
                            style: TextStyle(
                              color:
                              Colors.grey.shade600,
                            ),
                          ),
                        ],
                      ),
                    ),
                  ],
                ),

                const SizedBox(height: 18),

                Container(
                  width: double.infinity,
                  padding:
                  const EdgeInsets.all(14),
                  decoration: BoxDecoration(
                    color: _statusColor(status)
                        .withValues(alpha: 0.08),
                    borderRadius:
                    BorderRadius.circular(14),
                  ),
                  child: Row(
                    children: [
                      Icon(
                        Icons.info_outline,
                        color:
                        _statusColor(status),
                      ),

                      const SizedBox(width: 10),

                      const Text(
                        "Current Status",
                        style: TextStyle(
                          fontWeight:
                          FontWeight.w600,
                        ),
                      ),

                      const Spacer(),

                      Text(
                        status,
                        style: TextStyle(
                          color:
                          _statusColor(status),
                          fontWeight:
                          FontWeight.bold,
                        ),
                      ),
                    ],
                  ),
                ),
              ],
            ),
          ),
        ),

        const SizedBox(height: 16),

        // ======================================================
        // AVAILABILITY - IMPORTANT
        // ======================================================

        _buildAvailabilityCard(request),

        const SizedBox(height: 16),

        _buildSectionCard(
          title: "Patient Information",
          icon: Icons.person,
          children: [
            _buildInfoRow(
              "Patient Name",
              request.patientName,
            ),
            _buildInfoRow(
              "Patient Age",
              "${request.patientAge}",
            ),
            _buildInfoRow(
              "Patient Mobile",
              request.patientContactMobile,
            ),
            _buildInfoRow(
              "Blood Group",
              request.bloodGroup,
              valueColor:
              Colors.red.shade700,
              valueBold: true,
            ),
            _buildInfoRow(
              "Units Required",
              "${request.unitsRequired} unit(s)",
            ),
            _buildInfoRow(
              "Reason",
              request.reason,
            ),
            _buildInfoRow(
              "Patient Condition",
              request.patientCondition,
            ),
            _buildInfoRow(
              "Required Date",
              request.requiredDate,
            ),
          ],
        ),

        const SizedBox(height: 16),

        _buildSectionCard(
          title: "Hospital Information",
          icon: Icons.local_hospital,
          children: [
            _buildInfoRow(
              "Hospital Name",
              request.hospitalName,
            ),
            _buildInfoRow(
              "Hospital Phone",
              request.hospitalPhoneNumber,
            ),
            _buildInfoRow(
              "Hospital City",
              request.hospitalCity,
            ),
            _buildInfoRow(
              "Hospital District",
              request.hospitalDistrict,
            ),
            _buildInfoRow(
              "Hospital Address",
              request.hospitalAddress,
            ),
          ],
        ),

        const SizedBox(height: 16),

        _buildSectionCard(
          title: "Contact Information",
          icon: Icons.contact_phone,
          children: [
            _buildInfoRow(
              "Contact Person",
              request.contactPersonName,
            ),
            _buildInfoRow(
              "Contact Mobile",
              request.contactPersonMobile,
            ),
          ],
        ),

        const SizedBox(height: 16),

        _buildSectionCard(
          title: "Request Information",
          icon: Icons.info_outline,
          children: [
            _buildInfoRow(
              "Request ID",
              "#${request.requestId}",
            ),
            _buildInfoRow(
              "Urgency Level",
              request.urgencyLevel,
            ),
            _buildInfoRow(
              "Required Before",
              request.requiredBefore,
            ),
            _buildInfoRow(
              "Search Radius",
              "${request.searchRadiusKm} km",
            ),
            _buildInfoRow(
              "Created At",
              request.createdAt,
            ),
            _buildInfoRow(
              "Updated At",
              request.updatedAt,
            ),
          ],
        ),

        const SizedBox(height: 16),

        _buildSectionCard(
          title: "AI Processing",
          icon: Icons.auto_awesome,
          children: [
            _buildInfoRow(
              "AI Priority Score",
              "${request.aiPriorityScore}",
            ),
            _buildInfoRow(
              "AI Processed",
              request.aiProcessed
                  ? "Yes"
                  : "No",
            ),
            _buildInfoRow(
              "AI Decision",
              request.aiDecision,
            ),
            _buildInfoRow(
              "Recommended Donors",
              "${request.recommendedDonors}",
            ),
          ],
        ),
      ],
    );
  }

  // ==========================================================
  // AVAILABILITY CARD
  // ==========================================================

  Widget _buildAvailabilityCard(
      HospitalBloodRequestModel request,
      ) {
    final bool sufficient =
        request.sufficientUnits == true;

    final bool available =
        request.bloodAvailable == true;

    final bool pending =
        request.status.toUpperCase() ==
            "PENDING";

    final Color color =
    sufficient
        ? Colors.green
        : Colors.orange;

    return Card(
      elevation: 2,
      shape: RoundedRectangleBorder(
        borderRadius:
        BorderRadius.circular(18),
      ),
      child: Padding(
        padding: const EdgeInsets.all(18),
        child: Column(
          crossAxisAlignment:
          CrossAxisAlignment.start,
          children: [
            Row(
              children: [
                Icon(
                  Icons.inventory_2_outlined,
                  color: color,
                ),

                const SizedBox(width: 10),

                const Text(
                  "Blood Availability",
                  style: TextStyle(
                    fontSize: 18,
                    fontWeight:
                    FontWeight.bold,
                  ),
                ),
              ],
            ),

            const SizedBox(height: 16),

            Row(
              children: [
                Expanded(
                  child: _buildAvailabilityValue(
                    "Required",
                    "${request.unitsRequired}",
                    Icons.bloodtype_outlined,
                  ),
                ),

                Expanded(
                  child: _buildAvailabilityValue(
                    "Available",
                    request.availableUnits
                        ?.toString() ??
                        "N/A",
                    Icons.inventory_2_outlined,
                  ),
                ),
              ],
            ),

            const SizedBox(height: 16),

            Container(
              width: double.infinity,
              padding:
              const EdgeInsets.all(12),
              decoration: BoxDecoration(
                color: color.withValues(
                  alpha: 0.08,
                ),
                borderRadius:
                BorderRadius.circular(12),
              ),
              child: Row(
                children: [
                  Icon(
                    sufficient
                        ? Icons.check_circle
                        : Icons.warning_amber,
                    color: color,
                  ),

                  const SizedBox(width: 10),

                  Expanded(
                    child: Text(
                      sufficient
                          ? "Required units are available."
                          : available
                          ? "Insufficient blood units."
                          : "Blood is not currently available.",
                      style: TextStyle(
                        color: color,
                        fontWeight:
                        FontWeight.w600,
                      ),
                    ),
                  ),
                ],
              ),
            ),

            const SizedBox(height: 10),

            _buildInfoRow(
              "Availability Status",
              request.availabilityStatus ??
                  "Not available",
            ),

            if (!pending) ...[
              const SizedBox(height: 4),
              Text(
                "Actions are unavailable because "
                    "this request is already ${request.status}.",
                style: TextStyle(
                  fontSize: 12,
                  color: Colors.grey.shade600,
                ),
              ),
            ],
          ],
        ),
      ),
    );
  }

  // ==========================================================
  // AVAILABILITY VALUE
  // ==========================================================

  Widget _buildAvailabilityValue(
      String title,
      String value,
      IconData icon,
      ) {
    return Column(
      children: [
        Icon(
          icon,
          color: Colors.red.shade700,
        ),

        const SizedBox(height: 6),

        Text(
          value,
          style: const TextStyle(
            fontSize: 24,
            fontWeight: FontWeight.bold,
          ),
        ),

        const SizedBox(height: 3),

        Text(
          title,
          style: TextStyle(
            fontSize: 12,
            color: Colors.grey.shade600,
          ),
        ),
      ],
    );
  }

  // ==========================================================
  // ACTION SECTION
  // ==========================================================

  Widget _buildActionSection(
      HospitalBloodRequestModel request,
      ) {
    final bool pending =
        request.status.toUpperCase() ==
            "PENDING";

    if (!pending) {
      return const SizedBox.shrink();
    }

    final bool canApprove =
        request.sufficientUnits == true;

    return Card(
      elevation: 2,
      shape: RoundedRectangleBorder(
        borderRadius:
        BorderRadius.circular(18),
      ),
      child: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          children: [
            const Text(
              "Request Action",
              style: TextStyle(
                fontSize: 18,
                fontWeight: FontWeight.bold,
              ),
            ),

            const SizedBox(height: 8),

            Text(
              canApprove
                  ? "You can approve or reject this request."
                  : "There are not enough units to approve "
                  "this request.",
              textAlign: TextAlign.center,
              style: TextStyle(
                color: Colors.grey.shade600,
              ),
            ),

            const SizedBox(height: 16),

            Row(
              children: [
                Expanded(
                  child: OutlinedButton.icon(
                    onPressed:
                    _isProcessingAction
                        ? null
                        : _confirmReject,
                    icon: const Icon(
                      Icons.close,
                    ),
                    label: const Text(
                      "REJECT",
                    ),
                    style:
                    OutlinedButton.styleFrom(
                      foregroundColor:
                      Colors.red,
                      side: const BorderSide(
                        color: Colors.red,
                      ),
                      padding:
                      const EdgeInsets
                          .symmetric(
                        vertical: 13,
                      ),
                    ),
                  ),
                ),

                const SizedBox(width: 12),

                Expanded(
                  child: ElevatedButton.icon(
                    onPressed:
                    !canApprove ||
                        _isProcessingAction
                        ? null
                        : _confirmApprove,
                    icon: _isProcessingAction
                        ? const SizedBox(
                      width: 18,
                      height: 18,
                      child:
                      CircularProgressIndicator(
                        strokeWidth: 2,
                        color: Colors.white,
                      ),
                    )
                        : const Icon(
                      Icons.check,
                    ),
                    label: Text(
                      _isProcessingAction
                          ? "PROCESSING..."
                          : "APPROVE",
                    ),
                    style:
                    ElevatedButton.styleFrom(
                      backgroundColor:
                      Colors.green,
                      foregroundColor:
                      Colors.white,
                      disabledBackgroundColor:
                      Colors.grey.shade300,
                      padding:
                      const EdgeInsets
                          .symmetric(
                        vertical: 13,
                      ),
                    ),
                  ),
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }

  // ==========================================================
  // SECTION CARD
  // ==========================================================

  Widget _buildSectionCard({
    required String title,
    required IconData icon,
    required List<Widget> children,
  }) {
    return Card(
      elevation: 2,
      shape: RoundedRectangleBorder(
        borderRadius:
        BorderRadius.circular(18),
      ),
      child: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment:
          CrossAxisAlignment.start,
          children: [
            Row(
              children: [
                Icon(
                  icon,
                  color: Colors.red.shade700,
                ),

                const SizedBox(width: 10),

                Text(
                  title,
                  style: const TextStyle(
                    fontSize: 17,
                    fontWeight:
                    FontWeight.bold,
                  ),
                ),
              ],
            ),

            const SizedBox(height: 12),

            const Divider(),

            const SizedBox(height: 4),

            ...children,
          ],
        ),
      ),
    );
  }

  // ==========================================================
  // INFO ROW
  // ==========================================================

  Widget _buildInfoRow(
      String label,
      String? value, {
        Color? valueColor,
        bool valueBold = false,
      }) {
    final String displayValue =
    value == null ||
        value.trim().isEmpty
        ? "Not available"
        : value;

    return Padding(
      padding:
      const EdgeInsets.symmetric(
        vertical: 8,
      ),
      child: Row(
        crossAxisAlignment:
        CrossAxisAlignment.start,
        children: [
          SizedBox(
            width: 125,
            child: Text(
              label,
              style: const TextStyle(
                color: Colors.grey,
                fontWeight:
                FontWeight.w500,
              ),
            ),
          ),

          const SizedBox(width: 12),

          Expanded(
            child: Text(
              displayValue,
              style: TextStyle(
                fontWeight: valueBold
                    ? FontWeight.bold
                    : FontWeight.w500,
                color: valueColor,
              ),
            ),
          ),
        ],
      ),
    );
  }
}