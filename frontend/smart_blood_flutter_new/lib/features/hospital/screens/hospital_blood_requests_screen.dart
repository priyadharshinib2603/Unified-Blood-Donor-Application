import 'package:flutter/material.dart';

import '../models/hospital_blood_request_response.dart';
import '../services/hospital_api_service.dart';

import 'create_blood_request_screen.dart';
import 'hospital_blood_request_details_screen.dart';

class HospitalBloodRequestsScreen extends StatefulWidget {
  const HospitalBloodRequestsScreen({
    super.key,
  });

  @override
  State<HospitalBloodRequestsScreen> createState() =>
      _HospitalBloodRequestsScreenState();
}

class _HospitalBloodRequestsScreenState
    extends State<HospitalBloodRequestsScreen> {

  // ==========================================
  // COLORS
  // ==========================================

  static const Color primaryRed =
  Color(0xFFC62828);

  static const Color darkRed =
  Color(0xFFB71C1C);

  static const Color softRed =
  Color(0xFFFDECEA);

  static const Color backgroundColor =
  Color(0xFFF7F7F7);

  static const Color textDark =
  Color(0xFF333333);

  static const Color textGrey =
  Color(0xFF777777);

  // ==========================================
  // API SERVICE
  // ==========================================

  final HospitalApiService _hospitalApiService =
  HospitalApiService();

  // ==========================================
  // BLOOD REQUESTS
  // ==========================================

  List<HospitalBloodRequestResponse> _requests = [];

  // ==========================================
  // LOADING STATE
  // ==========================================

  bool _isLoading = true;

  // ==========================================
  // ERROR MESSAGE
  // ==========================================

  String? _errorMessage;

  // ==========================================
  // INIT STATE
  // ==========================================

  @override
  void initState() {
    super.initState();

    _loadBloodRequests();
  }

  // ==========================================
  // LOAD MY BLOOD REQUESTS
  // ==========================================

  Future<void> _loadBloodRequests() async {

    if (mounted) {
      setState(() {
        _isLoading = true;
        _errorMessage = null;
      });
    }

    try {

      final requests =
      await _hospitalApiService
          .getMyBloodRequests();

      if (!mounted) return;

      setState(() {
        _requests = requests;
        _isLoading = false;
      });

    } catch (e) {

      if (!mounted) return;

      setState(() {
        _isLoading = false;

        _errorMessage = e
            .toString()
            .replaceFirst(
          "Exception: ",
          "",
        );
      });
    }
  }

  // ==========================================
  // OPEN CREATE BLOOD REQUEST
  // ==========================================

  Future<void> _openCreateBloodRequest() async {

    await Navigator.push(
      context,

      MaterialPageRoute(
        builder: (_) =>
        const CreateBloodRequestScreen(),
      ),
    );

    if (!mounted) return;

    // ==========================================
    // REFRESH AFTER CREATE
    // ==========================================

    await _loadBloodRequests();
  }

  // ==========================================
  // OPEN REQUEST DETAILS
  // ==========================================
  //
  // The details screen returns the updated
  // request after Fulfill / Complete.
  //
  // The updated request is then replaced
  // inside the current list immediately.
  //
  // ==========================================

  Future<void> _openRequestDetails(
      HospitalBloodRequestResponse request) async {

    final updatedRequest =
    await Navigator.push<HospitalBloodRequestResponse>(
      context,

      MaterialPageRoute(
        builder: (_) =>
            HospitalBloodRequestDetailsScreen(
              request: request,
            ),
      ),
    );

    // ==========================================
    // CHECK MOUNTED
    // ==========================================

    if (!mounted) return;

    // ==========================================
    // NO UPDATED REQUEST
    // ==========================================

    if (updatedRequest == null) {
      return;
    }

    // ==========================================
    // FIND REQUEST IN LIST
    // ==========================================

    final index = _requests.indexWhere(
          (item) =>
      item.id == updatedRequest.id,
    );

    // ==========================================
    // UPDATE REQUEST
    // ==========================================

    if (index != -1) {

      setState(() {

        _requests[index] =
            updatedRequest;
      });

      // ==========================================
      // SUCCESS MESSAGE
      // ==========================================

      ScaffoldMessenger.of(context)
          .showSnackBar(
        SnackBar(
          content: Text(
            "Request #${updatedRequest.id} "
                "updated to ${updatedRequest.status}.",
          ),

          backgroundColor:
          Colors.green,

          behavior:
          SnackBarBehavior.floating,
        ),
      );
    }
  }

  // ==========================================
  // BUILD
  // ==========================================

  @override
  Widget build(BuildContext context) {

    return Scaffold(

      backgroundColor:
      backgroundColor,

      // ==========================================
      // APP BAR
      // ==========================================

      appBar: AppBar(

        backgroundColor:
        primaryRed,

        foregroundColor:
        Colors.white,

        elevation: 0,

        centerTitle: true,

        title: const Text(
          "My Blood Requests",

          style: TextStyle(
            fontWeight:
            FontWeight.bold,
          ),
        ),

        actions: [

          IconButton(
            tooltip:
            "Refresh",

            icon: const Icon(
              Icons.refresh,
            ),

            onPressed:
            _isLoading
                ? null
                : _loadBloodRequests,
          ),
        ],
      ),

      // ==========================================
      // BODY
      // ==========================================

      body: _buildBody(),

      // ==========================================
      // NEW REQUEST BUTTON
      // ==========================================

      floatingActionButton:
      FloatingActionButton.extended(

        backgroundColor:
        primaryRed,

        foregroundColor:
        Colors.white,

        elevation: 5,

        onPressed:
        _openCreateBloodRequest,

        icon: const Icon(
          Icons.add,
        ),

        label: const Text(
          "New Request",

          style: TextStyle(
            fontWeight:
            FontWeight.bold,
          ),
        ),
      ),
    );
  }

  // ==========================================
  // BUILD BODY
  // ==========================================

  Widget _buildBody() {

    // ==========================================
    // LOADING
    // ==========================================

    if (_isLoading) {

      return const Center(
        child:
        CircularProgressIndicator(
          color:
          primaryRed,
        ),
      );
    }

    // ==========================================
    // ERROR
    // ==========================================

    if (_errorMessage != null) {

      return _buildErrorState();
    }

    // ==========================================
    // EMPTY
    // ==========================================

    if (_requests.isEmpty) {

      return _buildEmptyState();
    }

    // ==========================================
    // REQUEST LIST
    // ==========================================

    return RefreshIndicator(

      color:
      primaryRed,

      onRefresh:
      _loadBloodRequests,

      child: ListView.builder(

        physics:
        const AlwaysScrollableScrollPhysics(),

        padding:
        const EdgeInsets.fromLTRB(
          16,
          16,
          16,
          100,
        ),

        itemCount:
        _requests.length,

        itemBuilder:
            (context, index) {

          final request =
          _requests[index];

          return _buildRequestCard(
            request,
          );
        },
      ),
    );
  }

  // ==========================================
  // ERROR STATE
  // ==========================================

  Widget _buildErrorState() {

    return RefreshIndicator(

      color:
      primaryRed,

      onRefresh:
      _loadBloodRequests,

      child: ListView(

        physics:
        const AlwaysScrollableScrollPhysics(),

        children: [

          const SizedBox(
            height: 150,
          ),

          const Icon(
            Icons.error_outline,
            size: 64,
            color: primaryRed,
          ),

          const SizedBox(
            height: 16,
          ),

          const Text(
            "Unable to load blood requests",

            textAlign:
            TextAlign.center,

            style: TextStyle(
              fontSize: 18,
              fontWeight:
              FontWeight.bold,
              color:
              textDark,
            ),
          ),

          const SizedBox(
            height: 8,
          ),

          Padding(
            padding:
            const EdgeInsets.symmetric(
              horizontal: 30,
            ),

            child: Text(
              _errorMessage ??
                  "Something went wrong.",

              textAlign:
              TextAlign.center,

              style:
              const TextStyle(
                color:
                textGrey,
              ),
            ),
          ),

          const SizedBox(
            height: 20,
          ),

          Center(
            child:
            ElevatedButton.icon(

              style:
              ElevatedButton.styleFrom(
                backgroundColor:
                primaryRed,

                foregroundColor:
                Colors.white,
              ),

              onPressed:
              _loadBloodRequests,

              icon: const Icon(
                Icons.refresh,
              ),

              label: const Text(
                "Try Again",
              ),
            ),
          ),
        ],
      ),
    );
  }

  // ==========================================
  // EMPTY STATE
  // ==========================================

  Widget _buildEmptyState() {

    return RefreshIndicator(

      color:
      primaryRed,

      onRefresh:
      _loadBloodRequests,

      child: ListView(

        physics:
        const AlwaysScrollableScrollPhysics(),

        children: [

          const SizedBox(
            height: 120,
          ),

          Container(
            width: 90,
            height: 90,

            margin:
            const EdgeInsets.symmetric(
              horizontal: 140,
            ),

            decoration:
            BoxDecoration(
              color:
              softRed,

              shape:
              BoxShape.circle,
            ),

            child: const Icon(
              Icons.bloodtype_outlined,

              color:
              primaryRed,

              size: 48,
            ),
          ),

          const SizedBox(
            height: 22,
          ),

          const Text(
            "No Blood Requests",

            textAlign:
            TextAlign.center,

            style: TextStyle(
              fontSize: 21,
              fontWeight:
              FontWeight.bold,
              color:
              textDark,
            ),
          ),

          const SizedBox(
            height: 8,
          ),

          const Padding(
            padding:
            EdgeInsets.symmetric(
              horizontal: 40,
            ),

            child: Text(
              "You have not created any blood requests yet.",

              textAlign:
              TextAlign.center,

              style: TextStyle(
                fontSize: 14,
                color:
                textGrey,
              ),
            ),
          ),

          const SizedBox(
            height: 24,
          ),

          Center(
            child:
            ElevatedButton.icon(

              style:
              ElevatedButton.styleFrom(
                backgroundColor:
                primaryRed,

                foregroundColor:
                Colors.white,

                padding:
                const EdgeInsets.symmetric(
                  horizontal: 20,
                  vertical: 13,
                ),
              ),

              onPressed:
              _openCreateBloodRequest,

              icon: const Icon(
                Icons.add,
              ),

              label: const Text(
                "Create Blood Request",
              ),
            ),
          ),
        ],
      ),
    );
  }

  // ==========================================
  // REQUEST CARD
  // ==========================================

  Widget _buildRequestCard(
      HospitalBloodRequestResponse request) {

    final Color statusColor =
    _getStatusColor(
      request.status,
    );

    final bool isCritical =
        request.patientCondition
            .toUpperCase() ==
            "CRITICAL";

    return Card(

      elevation: 3,

      margin:
      const EdgeInsets.only(
        bottom: 16,
      ),

      shape:
      RoundedRectangleBorder(
        borderRadius:
        BorderRadius.circular(18),
      ),

      child: InkWell(

        borderRadius:
        BorderRadius.circular(18),

        onTap: () {
          _openRequestDetails(
            request,
          );
        },

        child: Padding(

          padding:
          const EdgeInsets.all(18),

          child: Column(

            crossAxisAlignment:
            CrossAxisAlignment.start,

            children: [

              // ==========================================
              // HEADER
              // ==========================================

              Row(

                crossAxisAlignment:
                CrossAxisAlignment.start,

                children: [

                  Container(
                    width: 50,
                    height: 50,

                    decoration:
                    BoxDecoration(
                      color:
                      softRed,

                      borderRadius:
                      BorderRadius.circular(
                        14,
                      ),
                    ),

                    child: const Icon(
                      Icons.person_outline,

                      color:
                      primaryRed,

                      size: 28,
                    ),
                  ),

                  const SizedBox(
                    width: 12,
                  ),

                  Expanded(
                    child: Column(

                      crossAxisAlignment:
                      CrossAxisAlignment.start,

                      children: [

                        Text(
                          request.patientName,

                          maxLines: 1,

                          overflow:
                          TextOverflow.ellipsis,

                          style:
                          const TextStyle(
                            fontSize: 18,
                            fontWeight:
                            FontWeight.bold,
                            color:
                            textDark,
                          ),
                        ),

                        const SizedBox(
                          height: 4,
                        ),

                        Text(
                          "Request #${request.id}",

                          style:
                          const TextStyle(
                            fontSize: 12,
                            color:
                            textGrey,
                          ),
                        ),
                      ],
                    ),
                  ),

                  _buildStatusChip(
                    request.status,
                    statusColor,
                  ),
                ],
              ),

              const SizedBox(
                height: 18,
              ),

              // ==========================================
              // BLOOD REQUIREMENT
              // ==========================================

              Container(

                padding:
                const EdgeInsets.symmetric(
                  horizontal: 14,
                  vertical: 12,
                ),

                decoration:
                BoxDecoration(
                  color:
                  softRed,

                  borderRadius:
                  BorderRadius.circular(
                    14,
                  ),
                ),

                child: Row(

                  children: [

                    const Icon(
                      Icons.bloodtype,

                      color:
                      primaryRed,

                      size: 27,
                    ),

                    const SizedBox(
                      width: 10,
                    ),

                    Expanded(
                      child: Column(

                        crossAxisAlignment:
                        CrossAxisAlignment.start,

                        children: [

                          Text(
                            request.bloodGroup,

                            style:
                            const TextStyle(
                              fontSize: 16,
                              fontWeight:
                              FontWeight.bold,
                              color:
                              darkRed,
                            ),
                          ),

                          const SizedBox(
                            height: 2,
                          ),

                          Text(
                            "${request.unitsRequired} units required",

                            style:
                            const TextStyle(
                              fontSize: 12,
                              color:
                              textGrey,
                            ),
                          ),
                        ],
                      ),
                    ),

                    if (isCritical)
                      Container(

                        padding:
                        const EdgeInsets.symmetric(
                          horizontal: 9,
                          vertical: 5,
                        ),

                        decoration:
                        BoxDecoration(
                          color:
                          Colors.red.shade100,

                          borderRadius:
                          BorderRadius.circular(
                            20,
                          ),
                        ),

                        child:
                        const Text(
                          "CRITICAL",

                          style:
                          TextStyle(
                            color:
                            darkRed,
                            fontSize:
                            10,
                            fontWeight:
                            FontWeight.bold,
                          ),
                        ),
                      ),
                  ],
                ),
              ),

              const SizedBox(
                height: 16,
              ),

              // ==========================================
              // CONDITION + URGENCY
              // ==========================================

              Row(

                children: [

                  Expanded(
                    child:
                    _buildSmallInfo(
                      icon:
                      Icons.health_and_safety_outlined,

                      label:
                      "Condition",

                      value:
                      request.patientCondition,

                      isCritical:
                      isCritical,
                    ),
                  ),

                  const SizedBox(
                    width: 10,
                  ),

                  Expanded(
                    child:
                    _buildSmallInfo(
                      icon:
                      Icons.warning_amber_outlined,

                      label:
                      "Urgency",

                      value:
                      request.urgencyLevel,

                      isCritical:
                      request.urgencyLevel
                          .toUpperCase() ==
                          "CRITICAL",
                    ),
                  ),
                ],
              ),

              const SizedBox(
                height: 14,
              ),

              // ==========================================
              // REQUIRED DATE
              // ==========================================

              Row(

                children: [

                  const Icon(
                    Icons.calendar_today_outlined,

                    size: 18,

                    color:
                    textGrey,
                  ),

                  const SizedBox(
                    width: 8,
                  ),

                  const Text(
                    "Required Date:",

                    style:
                    TextStyle(
                      fontSize: 13,
                      color:
                      textGrey,
                    ),
                  ),

                  const SizedBox(
                    width: 6,
                  ),

                  Expanded(
                    child: Text(
                      request.requiredDate,

                      style:
                      const TextStyle(
                        fontSize: 13,
                        fontWeight:
                        FontWeight.w600,
                        color:
                        textDark,
                      ),
                    ),
                  ),
                ],
              ),

              const SizedBox(
                height: 10,
              ),

              // ==========================================
              // PATIENT CONTACT
              // ==========================================

              Row(

                children: [

                  const Icon(
                    Icons.phone_outlined,

                    size: 18,

                    color:
                    textGrey,
                  ),

                  const SizedBox(
                    width: 8,
                  ),

                  Expanded(
                    child: Text(
                      request.patientContactMobile,

                      style:
                      const TextStyle(
                        fontSize: 13,
                        fontWeight:
                        FontWeight.w500,
                        color:
                        textDark,
                      ),
                    ),
                  ),
                ],
              ),

              const SizedBox(
                height: 16,
              ),

              Divider(
                color:
                Colors.grey.shade300,

                height: 1,
              ),

              const SizedBox(
                height: 12,
              ),

              // ==========================================
              // BOTTOM ROW
              // ==========================================

              Row(

                children: [

                  Text(
                    "Request ID: ${request.id}",

                    style:
                    const TextStyle(
                      fontSize: 12,
                      color:
                      textGrey,
                    ),
                  ),

                  const Spacer(),

                  const Text(
                    "View Details",

                    style:
                    TextStyle(
                      fontSize: 12,
                      fontWeight:
                      FontWeight.bold,
                      color:
                      primaryRed,
                    ),
                  ),

                  const SizedBox(
                    width: 5,
                  ),

                  const Icon(
                    Icons.arrow_forward_ios,

                    size: 13,

                    color:
                    primaryRed,
                  ),
                ],
              ),
            ],
          ),
        ),
      ),
    );
  }

  // ==========================================
  // SMALL INFORMATION BOX
  // ==========================================

  Widget _buildSmallInfo({
    required IconData icon,
    required String label,
    required String value,
    required bool isCritical,
  }) {

    return Container(

      padding:
      const EdgeInsets.all(11),

      decoration:
      BoxDecoration(
        color: isCritical
            ? Colors.red.shade50
            : Colors.grey.shade100,

        borderRadius:
        BorderRadius.circular(12),

        border:
        Border.all(
          color: isCritical
              ? Colors.red.shade100
              : Colors.grey.shade200,
        ),
      ),

      child: Column(

        crossAxisAlignment:
        CrossAxisAlignment.start,

        children: [

          Row(

            children: [

              Icon(
                icon,

                size: 17,

                color: isCritical
                    ? primaryRed
                    : textGrey,
              ),

              const SizedBox(
                width: 6,
              ),

              Expanded(
                child: Text(
                  label,

                  maxLines: 1,

                  overflow:
                  TextOverflow.ellipsis,

                  style:
                  const TextStyle(
                    fontSize: 11,
                    color:
                    textGrey,
                  ),
                ),
              ),
            ],
          ),

          const SizedBox(
            height: 5,
          ),

          Text(
            value,

            maxLines: 1,

            overflow:
            TextOverflow.ellipsis,

            style:
            TextStyle(
              fontSize: 13,
              fontWeight:
              FontWeight.bold,
              color: isCritical
                  ? primaryRed
                  : textDark,
            ),
          ),
        ],
      ),
    );
  }

  // ==========================================
  // STATUS CHIP
  // ==========================================

  Widget _buildStatusChip(
      String status,
      Color color) {

    return Container(

      padding:
      const EdgeInsets.symmetric(
        horizontal: 10,
        vertical: 6,
      ),

      decoration:
      BoxDecoration(
        color:
        color.withValues(
          alpha: 0.10,
        ),

        borderRadius:
        BorderRadius.circular(20),
      ),

      child: Text(
        status.toUpperCase(),

        style:
        TextStyle(
          color:
          color,

          fontSize:
          10,

          fontWeight:
          FontWeight.bold,
        ),
      ),
    );
  }

  // ==========================================
  // STATUS COLOR
  // ==========================================

  Color _getStatusColor(
      String status) {

    switch (
    status.toUpperCase()) {

    // ==========================================
    // CURRENT WORKFLOW
    // ==========================================

      case "PENDING":
        return Colors.blue;

      case "FULFILLED":
        return Colors.orange;

      case "COMPLETED":
        return Colors.green;

    // ==========================================
    // LEGACY / FUTURE STATUS
    // ==========================================

      case "APPROVED":
        return Colors.blue;

      case "ASSIGNED":
      case "DONOR_ASSIGNED":
        return Colors.orange;

      case "REJECTED":
      case "CANCELLED":
      case "EXPIRED":
        return Colors.red;

      default:
        return Colors.grey;
    }
  }
}