import 'package:flutter/material.dart';

import '../models/hospital_blood_request_model.dart';
import '../services/hospital_request_api_service.dart';
import 'hospital_request_detail_screen.dart';

class HospitalRequestsScreen extends StatefulWidget {
  const HospitalRequestsScreen({
    super.key,
  });

  @override
  State<HospitalRequestsScreen> createState() =>
      _HospitalRequestsScreenState();
}

class _HospitalRequestsScreenState
    extends State<HospitalRequestsScreen> {

  // ==========================================================
  // API SERVICE
  // ==========================================================

  final HospitalRequestApiService _apiService =
      HospitalRequestApiService.instance;

  // ==========================================================
  // STATE
  // ==========================================================

  List<HospitalBloodRequestModel> _requests = [];

  bool _isLoading = true;

  String? _errorMessage;

  String _selectedFilter = "ALL";

  // ==========================================================
  // INIT
  // ==========================================================

  @override
  void initState() {
    super.initState();

    _loadRequests();
  }

  // ==========================================================
  // LOAD REQUESTS
  // ==========================================================

  Future<void> _loadRequests() async {
    if (!mounted) {
      return;
    }

    setState(() {
      _isLoading = true;
      _errorMessage = null;
    });

    try {
      late List<HospitalBloodRequestModel> requests;

      // ------------------------------------------------------
      // ALL REQUESTS
      // ------------------------------------------------------

      if (_selectedFilter == "ALL") {
        requests = await _apiService.getMyRequests();
      }

      // ------------------------------------------------------
      // PENDING REQUESTS
      // ------------------------------------------------------

      else if (_selectedFilter == "PENDING") {
        requests = await _apiService.getPendingRequests();
      }

      // ------------------------------------------------------
      // REQUESTS BY STATUS
      // ------------------------------------------------------

      else {
        requests = await _apiService.getRequestsByStatus(
          _selectedFilter,
        );
      }

      if (!mounted) {
        return;
      }

      setState(() {
        _requests = requests;
        _isLoading = false;
        _errorMessage = null;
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
  // REFRESH
  // ==========================================================

  Future<void> _refreshRequests() async {
    await _loadRequests();
  }

  // ==========================================================
  // OPEN REQUEST DETAILS
  // ==========================================================
  Future<void> _openRequestDetails(
      HospitalBloodRequestModel request,
      ) async {
    final int? requestId = request.requestId;

    if (requestId == null) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(
          content: Text(
            "Request ID is not available.",
          ),
        ),
      );

      return;
    }

    final bool? changed = await Navigator.push<bool>(
      context,
      MaterialPageRoute(
        builder: (context) =>
            HospitalRequestDetailScreen(
              requestId: requestId,
            ),
      ),
    );

    if (!mounted) {
      return;
    }

    // Refresh after returning from details.
    if (changed == true) {
      await _loadRequests();
    }
  }

  // ==========================================================
  // STATUS COLOR
  // ==========================================================

  Color _getStatusColor(String? status) {
    switch (status?.toUpperCase()) {
      case "PENDING":
        return Colors.orange;

      case "APPROVED":
      case "ACCEPTED":
        return Colors.green;

      case "REJECTED":
      case "CANCELLED":
        return Colors.red;

      case "COMPLETED":
        return Colors.blue;

      default:
        return Colors.grey;
    }
  }

  // ==========================================================
  // STATUS TEXT
  // ==========================================================

  String _getStatusText(String? status) {
    if (status == null || status.trim().isEmpty) {
      return "UNKNOWN";
    }

    return status
        .replaceAll("_", " ")
        .toUpperCase();
  }

  // ==========================================================
  // REQUEST CARD
  // ==========================================================

  Widget _buildRequestCard(
      HospitalBloodRequestModel request,
      ) {
    final Color statusColor =
    _getStatusColor(request.status);

    return Card(
      margin: const EdgeInsets.only(
        left: 16,
        right: 16,
        bottom: 12,
      ),
      elevation: 2,
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(14),
      ),
      child: InkWell(
        borderRadius: BorderRadius.circular(14),
        onTap: () {
          _openRequestDetails(request);
        },
        child: Padding(
          padding: const EdgeInsets.all(16),
          child: Column(
            crossAxisAlignment:
            CrossAxisAlignment.start,
            children: [

              // ==================================================
              // TOP ROW
              // ==================================================

              Row(
                children: [

                  // ------------------------------------------------
                  // BLOOD GROUP
                  // ------------------------------------------------

                  Container(
                    padding:
                    const EdgeInsets.symmetric(
                      horizontal: 12,
                      vertical: 8,
                    ),
                    decoration: BoxDecoration(
                      color: Colors.red.shade50,
                      borderRadius:
                      BorderRadius.circular(10),
                    ),
                    child: Text(
                      request.bloodGroup,
                      style: TextStyle(
                        color: Colors.red.shade700,
                        fontSize: 16,
                        fontWeight:
                        FontWeight.bold,
                      ),
                    ),
                  ),

                  const SizedBox(width: 12),

                  // ------------------------------------------------
                  // PATIENT NAME
                  // ------------------------------------------------

                  Expanded(
                    child: Text(
                      request.patientName,
                      maxLines: 1,
                      overflow:
                      TextOverflow.ellipsis,
                      style: const TextStyle(
                        fontSize: 17,
                        fontWeight:
                        FontWeight.bold,
                      ),
                    ),
                  ),

                  const SizedBox(width: 8),

                  // ------------------------------------------------
                  // STATUS
                  // ------------------------------------------------

                  Container(
                    padding:
                    const EdgeInsets.symmetric(
                      horizontal: 8,
                      vertical: 5,
                    ),
                    decoration: BoxDecoration(
                      color:
                      statusColor.withValues(
                        alpha: 0.12,
                      ),
                      borderRadius:
                      BorderRadius.circular(8),
                    ),
                    child: Text(
                      _getStatusText(
                        request.status,
                      ),
                      style: TextStyle(
                        color: statusColor,
                        fontSize: 11,
                        fontWeight:
                        FontWeight.bold,
                      ),
                    ),
                  ),
                ],
              ),

              const SizedBox(height: 14),

              // ==================================================
              // HOSPITAL
              // ==================================================

              Row(
                crossAxisAlignment:
                CrossAxisAlignment.start,
                children: [

                  const Icon(
                    Icons.local_hospital_outlined,
                    size: 20,
                    color: Colors.grey,
                  ),

                  const SizedBox(width: 8),

                  Expanded(
                    child: Text(
                      request.hospitalName,
                      maxLines: 2,
                      overflow:
                      TextOverflow.ellipsis,
                      style: const TextStyle(
                        fontSize: 14,
                        fontWeight:
                        FontWeight.w600,
                      ),
                    ),
                  ),
                ],
              ),

              const SizedBox(height: 8),

              // ==================================================
              // UNITS REQUIRED
              // ==================================================

              Row(
                children: [

                  const Icon(
                    Icons.bloodtype_outlined,
                    size: 20,
                    color: Colors.red,
                  ),

                  const SizedBox(width: 8),

                  Text(
                    "${request.unitsRequired} unit(s) required",
                    style: const TextStyle(
                      fontSize: 14,
                    ),
                  ),
                ],
              ),

              const SizedBox(height: 8),

              // ==================================================
              // REQUIRED DATE
              // ==================================================

              Row(
                children: [

                  const Icon(
                    Icons.calendar_today_outlined,
                    size: 18,
                    color: Colors.grey,
                  ),

                  const SizedBox(width: 8),

                  Expanded(
                    child: Text(
                      "Required: ${request.requiredDate}",
                      maxLines: 1,
                      overflow:
                      TextOverflow.ellipsis,
                      style: const TextStyle(
                        fontSize: 13,
                      ),
                    ),
                  ),
                ],
              ),

              const SizedBox(height: 12),

              const Divider(),

              const SizedBox(height: 4),

              // ==================================================
              // VIEW DETAILS
              // ==================================================

              Align(
                alignment:
                Alignment.centerRight,
                child: Row(
                  mainAxisSize:
                  MainAxisSize.min,
                  children: [

                    Text(
                      "View Details",
                      style: TextStyle(
                        color:
                        Colors.red.shade700,
                        fontWeight:
                        FontWeight.w600,
                      ),
                    ),

                    const SizedBox(width: 6),

                    Icon(
                      Icons.arrow_forward_ios,
                      size: 14,
                      color:
                      Colors.red.shade700,
                    ),
                  ],
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }

  // ==========================================================
  // EMPTY STATE
  // ==========================================================

  Widget _buildEmptyState() {
    return ListView(
      physics:
      const AlwaysScrollableScrollPhysics(),
      children: [
        SizedBox(
          height: MediaQuery.of(context).size.height * 0.55,
          child: Center(
            child: Padding(
              padding: const EdgeInsets.all(30),
              child: Column(
                mainAxisAlignment:
                MainAxisAlignment.center,
                children: [

                  Icon(
                    Icons.bloodtype_outlined,
                    size: 70,
                    color: Colors.grey.shade400,
                  ),

                  const SizedBox(height: 16),

                  const Text(
                    "No Blood Requests",
                    style: TextStyle(
                      fontSize: 20,
                      fontWeight:
                      FontWeight.bold,
                    ),
                  ),

                  const SizedBox(height: 8),

                  Text(
                    "There are no blood requests available.",
                    textAlign: TextAlign.center,
                    style: TextStyle(
                      color:
                      Colors.grey.shade600,
                    ),
                  ),

                  const SizedBox(height: 20),

                  ElevatedButton.icon(
                    onPressed: _loadRequests,
                    icon: const Icon(
                      Icons.refresh,
                    ),
                    label: const Text(
                      "Refresh",
                    ),
                  ),
                ],
              ),
            ),
          ),
        ),
      ],
    );
  }

  // ==========================================================
  // ERROR STATE
  // ==========================================================

  Widget _buildErrorState() {
    return ListView(
      physics:
      const AlwaysScrollableScrollPhysics(),
      children: [
        SizedBox(
          height: MediaQuery.of(context).size.height * 0.65,
          child: Center(
            child: Padding(
              padding: const EdgeInsets.all(24),
              child: Column(
                mainAxisAlignment:
                MainAxisAlignment.center,
                children: [

                  Icon(
                    Icons.error_outline,
                    size: 60,
                    color:
                    Colors.red.shade400,
                  ),

                  const SizedBox(height: 16),

                  const Text(
                    "Unable to Load Requests",
                    textAlign: TextAlign.center,
                    style: TextStyle(
                      fontSize: 19,
                      fontWeight:
                      FontWeight.bold,
                    ),
                  ),

                  const SizedBox(height: 8),

                  Text(
                    _errorMessage ??
                        "Something went wrong.",
                    textAlign:
                    TextAlign.center,
                    style: TextStyle(
                      color:
                      Colors.grey.shade600,
                    ),
                  ),

                  const SizedBox(height: 20),

                  ElevatedButton.icon(
                    onPressed: _loadRequests,
                    icon: const Icon(
                      Icons.refresh,
                    ),
                    label: const Text(
                      "Try Again",
                    ),
                  ),
                ],
              ),
            ),
          ),
        ),
      ],
    );
  }

  // ==========================================================
  // FILTER
  // ==========================================================

  Widget _buildFilter() {
    return Padding(
      padding: const EdgeInsets.fromLTRB(
        16,
        12,
        16,
        12,
      ),
      child: DropdownButtonFormField<String>(
        initialValue: _selectedFilter,
        decoration: InputDecoration(
          labelText: "Filter Requests",
          border: OutlineInputBorder(
            borderRadius:
            BorderRadius.circular(12),
          ),
          prefixIcon:
          const Icon(Icons.filter_list),
        ),
        items: const [

          DropdownMenuItem(
            value: "ALL",
            child: Text("All Requests"),
          ),

          DropdownMenuItem(
            value: "PENDING",
            child: Text("Pending"),
          ),

          DropdownMenuItem(
            value: "APPROVED",
            child: Text("Approved"),
          ),

          DropdownMenuItem(
            value: "REJECTED",
            child: Text("Rejected"),
          ),

          DropdownMenuItem(
            value: "COMPLETED",
            child: Text("Completed"),
          ),
        ],
        onChanged: (value) {
          if (value == null ||
              value == _selectedFilter) {
            return;
          }

          setState(() {
            _selectedFilter = value;
          });

          _loadRequests();
        },
      ),
    );
  }

  // ==========================================================
  // ERROR MESSAGE CLEANER
  // ==========================================================

  String _cleanErrorMessage(Object error) {
    final String message = error.toString().trim();

    if (message.startsWith("Exception: ")) {
      final String cleaned =
      message.substring(
        "Exception: ".length,
      );

      if (cleaned.isNotEmpty) {
        return cleaned;
      }
    }

    if (message.isEmpty) {
      return "Something went wrong while loading requests.";
    }

    return message;
  }

  // ==========================================================
  // BUILD
  // ==========================================================

  @override
  Widget build(BuildContext context) {
    return Scaffold(

      // ========================================================
      // APP BAR
      // ========================================================

      appBar: AppBar(
        title: const Text(
          "Hospital Blood Requests",
        ),
        actions: [

          IconButton(
            onPressed:
            _isLoading
                ? null
                : _loadRequests,
            icon: const Icon(
              Icons.refresh,
            ),
            tooltip: "Refresh",
          ),
        ],
      ),

      // ========================================================
      // BODY
      // ========================================================

      body: RefreshIndicator(
        onRefresh: _refreshRequests,

        child: _isLoading

        // --------------------------------------------------
        // LOADING
        // --------------------------------------------------

            ? const Center(
          child:
          CircularProgressIndicator(),
        )

        // --------------------------------------------------
        // ERROR
        // --------------------------------------------------

            : _errorMessage != null

            ? _buildErrorState()

        // --------------------------------------------------
        // CONTENT
        // --------------------------------------------------

            : Column(
          children: [

            // ------------------------------
            // FILTER
            // ------------------------------

            _buildFilter(),

            // ------------------------------
            // REQUEST LIST
            // ------------------------------

            Expanded(
              child: _requests.isEmpty
                  ? _buildEmptyState()
                  : ListView.builder(
                physics:
                const AlwaysScrollableScrollPhysics(),
                padding:
                const EdgeInsets.only(
                  top: 4,
                  bottom: 16,
                ),
                itemCount:
                _requests.length,
                itemBuilder:
                    (context, index) {
                  return _buildRequestCard(
                    _requests[index],
                  );
                },
              ),
            ),
          ],
        ),
      ),
    );
  }
}