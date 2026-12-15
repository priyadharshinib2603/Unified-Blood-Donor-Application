import 'package:flutter/material.dart';

import '../models/ai_recommendation_model.dart';
import '../models/hospital_blood_request_response.dart';
import '../services/hospital_api_service.dart';

class HospitalBloodRequestDetailsScreen extends StatefulWidget {
  final HospitalBloodRequestResponse request;

  const HospitalBloodRequestDetailsScreen({
    super.key,
    required this.request,
  });

  @override
  State<HospitalBloodRequestDetailsScreen> createState() =>
      _HospitalBloodRequestDetailsScreenState();
}

class _HospitalBloodRequestDetailsScreenState
    extends State<HospitalBloodRequestDetailsScreen> {

  // ==========================================
  // API SERVICE
  // ==========================================

  final HospitalApiService _hospitalApiService =
  HospitalApiService();


  // ==========================================
  // CURRENT REQUEST
  // ==========================================

  late HospitalBloodRequestResponse _request;


  // ==========================================
  // AI RECOMMENDATION
  // ==========================================

  AIRecommendationModel? _aiRecommendation;


  // ==========================================
  // AI LOADING STATE
  // ==========================================

  bool _isLoadingAI = false;


  // ==========================================
  // AI ERROR
  // ==========================================

  String? _aiError;


  // ==========================================
  // ACTION LOADING STATE
  // ==========================================

  bool _isUpdating = false;


  // ==========================================
  // COLORS
  // ==========================================

  static const Color primaryRed =
  Color(0xffC62828);

  static const Color darkRed =
  Color(0xffB71C1C);

  static const Color softRed =
  Color(0xffFDECEA);

  static const Color backgroundColor =
  Color(0xffF7F7F7);

  static const Color textDark =
  Color(0xff333333);

  static const Color textGrey =
  Color(0xff757575);


  // ==========================================
  // INIT STATE
  // ==========================================

  @override
  void initState() {

    super.initState();

    _request = widget.request;

    // Automatically load AI recommendations
    // when the details screen opens.

    _loadAIRecommendations();
  }


  // ==========================================
  // LOAD AI RECOMMENDATIONS
  // ==========================================

  Future<void> _loadAIRecommendations() async {

    if (!mounted) {
      return;
    }

    setState(() {

      _isLoadingAI = true;

      _aiError = null;
    });

    try {

      // ==========================================
      // CALL BACKEND AI API
      // ==========================================

      final result =
      await _hospitalApiService
          .getAIRecommendations(
        _request.id,
      );


      // ==========================================
      // CHECK SCREEN
      // ==========================================

      if (!mounted) {
        return;
      }


      // ==========================================
      // SAVE AI RESULT
      // ==========================================

      setState(() {

        _aiRecommendation = result;

        _isLoadingAI = false;

        _aiError = null;
      });

    } catch (e) {

      if (!mounted) {
        return;
      }

      setState(() {

        _isLoadingAI = false;

        _aiError =
            e.toString().replaceFirst(
              "Exception: ",
              "",
            );
      });
    }
  }


  // ==========================================
  // RETURN UPDATED REQUEST
  // ==========================================

  void _goBackWithUpdatedRequest() {

    Navigator.pop(
      context,
      _request,
    );
  }


  // ==========================================
  // FORMAT REQUIRED BEFORE
  // ==========================================

  String _formatRequiredBefore() {

    if (_request.requiredBefore == null ||
        _request.requiredBefore!.isEmpty) {

      return "Not specified";
    }

    try {

      final dateTime =
      DateTime.parse(
        _request.requiredBefore!,
      );

      final hour =
      dateTime.hour == 0
          ? 12
          : dateTime.hour > 12
          ? dateTime.hour - 12
          : dateTime.hour;

      final minute =
      dateTime.minute
          .toString()
          .padLeft(
        2,
        '0',
      );

      final period =
      dateTime.hour >= 12
          ? "PM"
          : "AM";

      return "${dateTime.year}-"
          "${dateTime.month.toString().padLeft(2, '0')}-"
          "${dateTime.day.toString().padLeft(2, '0')} "
          "$hour:$minute $period";

    } catch (_) {

      return _request.requiredBefore!;
    }
  }


  // ==========================================
  // STATUS HELPERS
  // ==========================================

  bool get _isPending =>
      _request.status.toUpperCase() ==
          "PENDING";


  bool get _isFulfilled =>
      _request.status.toUpperCase() ==
          "FULFILLED";


  bool get _isCompleted =>
      _request.status.toUpperCase() ==
          "COMPLETED";


  // ==========================================
  // UPDATE REQUEST STATUS
  // ==========================================

  Future<void> _updateRequestStatus({
    required bool fulfill,
  }) async {

    final confirmed =
    await showDialog<bool>(
      context: context,

      builder: (context) {

        return AlertDialog(

          shape:
          RoundedRectangleBorder(
            borderRadius:
            BorderRadius.circular(
              18,
            ),
          ),

          title: Text(
            fulfill
                ? "Fulfill Blood Request?"
                : "Complete Blood Request?",
          ),

          content: Text(
            fulfill
                ? "Confirm that this blood request has been fulfilled."
                : "Confirm that this blood request has been completely handled.",
          ),

          actions: [

            TextButton(

              onPressed: () {

                Navigator.pop(
                  context,
                  false,
                );
              },

              child:
              const Text(
                "No",
              ),
            ),

            ElevatedButton(

              style:
              ElevatedButton.styleFrom(
                backgroundColor:
                primaryRed,

                foregroundColor:
                Colors.white,
              ),

              onPressed: () {

                Navigator.pop(
                  context,
                  true,
                );
              },

              child: Text(
                fulfill
                    ? "Fulfill"
                    : "Complete",
              ),
            ),
          ],
        );
      },
    );


    if (confirmed != true) {
      return;
    }


    if (!mounted) {
      return;
    }


    setState(() {
      _isUpdating = true;
    });


    try {

      // ==========================================
      // CALL BACKEND
      // ==========================================

      final updatedRequest =
      fulfill
          ? await _hospitalApiService
          .fulfillBloodRequest(
        _request.id,
      )
          : await _hospitalApiService
          .completeBloodRequest(
        _request.id,
      );


      if (!mounted) {
        return;
      }


      // ==========================================
      // UPDATE LOCAL REQUEST
      // ==========================================

      setState(() {

        _request =
            updatedRequest;

        _isUpdating =
        false;
      });


      // ==========================================
      // SUCCESS MESSAGE
      // ==========================================

      ScaffoldMessenger.of(context)
          .showSnackBar(
        SnackBar(

          content: Text(
            fulfill
                ? "Blood request fulfilled successfully."
                : "Blood request completed successfully.",
          ),

          backgroundColor:
          Colors.green,

          behavior:
          SnackBarBehavior.floating,
        ),
      );

    } catch (e) {

      if (!mounted) {
        return;
      }


      setState(() {
        _isUpdating = false;
      });


      ScaffoldMessenger.of(context)
          .showSnackBar(
        SnackBar(

          content:
          Text(
            e.toString().replaceFirst(
              "Exception: ",
              "",
            ),
          ),

          backgroundColor:
          Colors.red,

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

        title:
        const Text(
          "Blood Request Details",
        ),

        centerTitle:
        true,

        backgroundColor:
        primaryRed,

        foregroundColor:
        Colors.white,

        elevation:
        0,

        leading: IconButton(

          icon:
          const Icon(
            Icons.arrow_back,
          ),

          onPressed:
          _goBackWithUpdatedRequest,
        ),
      ),


      // ==========================================
      // BODY
      // ==========================================

      body:
      SingleChildScrollView(

        padding:
        const EdgeInsets.fromLTRB(
          16,
          16,
          16,
          30,
        ),

        child:
        Column(

          crossAxisAlignment:
          CrossAxisAlignment.start,

          children: [

            // ==========================================
            // REQUEST HEADER
            // ==========================================

            _buildRequestHeader(),

            const SizedBox(
              height: 18,
            ),


            // ==========================================
            // ACTION AREA
            // ==========================================

            _buildActionSection(),

            const SizedBox(
              height: 18,
            ),


            // ==========================================
            // PATIENT INFORMATION
            // ==========================================

            _sectionCard(

              title:
              "Patient Information",

              icon:
              Icons.person_outline,

              children: [

                _detailRow(
                  "Patient Name",
                  _request.patientName,
                ),

                _detailRow(
                  "Age",
                  _request.patientAge.toString(),
                ),

                _detailRow(
                  "Patient Contact",
                  _request.patientContactMobile,
                ),
              ],
            ),

            const SizedBox(
              height: 16,
            ),


            // ==========================================
            // BLOOD REQUIREMENT
            // ==========================================

            _sectionCard(

              title:
              "Blood Requirement",

              icon:
              Icons.bloodtype_outlined,

              children: [

                _detailRow(
                  "Blood Group",
                  _request.bloodGroup,
                ),

                _detailRow(
                  "Units Required",
                  "${_request.unitsRequired} units",
                ),

                _detailRow(
                  "Reason",
                  _request.reason,
                ),

                _detailRow(
                  "Required Date",
                  _request.requiredDate,
                ),
              ],
            ),

            const SizedBox(
              height: 16,
            ),


            // ==========================================
            // URGENCY INFORMATION
            // ==========================================

            _sectionCard(

              title:
              "Urgency Information",

              icon:
              Icons.warning_amber_outlined,

              children: [

                _detailRow(
                  "Patient Condition",
                  _request.patientCondition,
                ),

                _detailRow(
                  "Urgency Level",
                  _request.urgencyLevel,
                ),

                _detailRow(
                  "Required Date",
                  _request.requiredDate,
                ),

                _detailRow(
                  "Required Before",
                  _formatRequiredBefore(),
                ),
              ],
            ),

            const SizedBox(
              height: 16,
            ),


            // ==========================================
            // CONTACT INFORMATION
            // ==========================================

            _sectionCard(

              title:
              "Contact Information",

              icon:
              Icons.contact_phone_outlined,

              children: [

                _detailRow(
                  "Contact Person",
                  _request.contactPersonName,
                ),

                _detailRow(
                  "Contact Mobile",
                  _request.contactPersonMobile,
                ),
              ],
            ),

            const SizedBox(
              height: 16,
            ),


            // ==========================================
            // AI RECOMMENDATION
            // ==========================================

            _buildAIInformation(),

            const SizedBox(
              height: 16,
            ),


            // ==========================================
            // REQUEST INFORMATION
            // ==========================================

            _sectionCard(

              title:
              "Request Information",

              icon:
              Icons.info_outline,

              children: [

                _detailRow(
                  "Request ID",
                  _request.id.toString(),
                ),

                _detailRow(
                  "Status",
                  _request.status,
                ),

                _detailRow(
                  "Created At",
                  _request.createdAt,
                ),

                _detailRow(
                  "Updated At",
                  _request.updatedAt,
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }


  // ==========================================
  // REQUEST HEADER
  // ==========================================

  Widget _buildRequestHeader() {

    return Card(

      elevation:
      3,

      shape:
      RoundedRectangleBorder(
        borderRadius:
        BorderRadius.circular(
          22,
        ),
      ),

      child:
      Padding(

        padding:
        const EdgeInsets.symmetric(
          horizontal: 20,
          vertical: 24,
        ),

        child:
        Column(

          children: [

            Container(

              width:
              78,

              height:
              78,

              decoration:
              const BoxDecoration(
                color:
                softRed,

                shape:
                BoxShape.circle,
              ),

              child:
              const Icon(
                Icons.bloodtype,

                color:
                primaryRed,

                size:
                45,
              ),
            ),

            const SizedBox(
              height: 14,
            ),

            Text(

              "Blood Request #${_request.id}",

              style:
              const TextStyle(
                fontSize:
                24,

                fontWeight:
                FontWeight.w700,

                color:
                textDark,
              ),
            ),

            const SizedBox(
              height: 10,
            ),

            _statusChip(
              _request.status,
            ),

            const SizedBox(
              height: 14,
            ),

            Text(

              "${_request.bloodGroup} • "
                  "${_request.unitsRequired} units",

              style:
              const TextStyle(
                fontSize:
                16,

                color:
                textGrey,

                fontWeight:
                FontWeight.w500,
              ),
            ),
          ],
        ),
      ),
    );
  }


  // ==========================================
  // ACTION SECTION
  // ==========================================

  Widget _buildActionSection() {

    if (_isCompleted) {

      return _buildCompletedMessage();
    }


    if (_isFulfilled) {

      return _buildActionButton(

        title:
        "Mark as Completed",

        icon:
        Icons.check_circle_outline,

        onPressed:
        _isUpdating
            ? null
            : () {

          _updateRequestStatus(
            fulfill:
            false,
          );
        },
      );
    }


    if (_isPending) {

      return _buildActionButton(

        title:
        "Mark as Fulfilled",

        icon:
        Icons.volunteer_activism_outlined,

        onPressed:
        _isUpdating
            ? null
            : () {

          _updateRequestStatus(
            fulfill:
            true,
          );
        },
      );
    }


    return const SizedBox.shrink();
  }


  // ==========================================
  // ACTION BUTTON
  // ==========================================

  Widget _buildActionButton({

    required String title,

    required IconData icon,

    required VoidCallback? onPressed,
  }) {

    return SizedBox(

      width:
      double.infinity,

      height:
      56,

      child:
      ElevatedButton.icon(

        onPressed:
        onPressed,

        style:
        ElevatedButton.styleFrom(

          backgroundColor:
          primaryRed,

          foregroundColor:
          Colors.white,

          elevation:
          3,

          shape:
          RoundedRectangleBorder(
            borderRadius:
            BorderRadius.circular(
              16,
            ),
          ),
        ),

        icon:
        _isUpdating

            ? const SizedBox(

          width:
          22,

          height:
          22,

          child:
          CircularProgressIndicator(
            strokeWidth:
            2.5,

            color:
            Colors.white,
          ),
        )

            : Icon(
          icon,
        ),

        label:
        Text(

          _isUpdating
              ? "Updating..."
              : title,

          style:
          const TextStyle(
            fontSize:
            16,

            fontWeight:
            FontWeight.bold,
          ),
        ),
      ),
    );
  }


  // ==========================================
  // COMPLETED MESSAGE
  // ==========================================

  Widget _buildCompletedMessage() {

    return Container(

      width:
      double.infinity,

      padding:
      const EdgeInsets.all(
        18,
      ),

      decoration:
      BoxDecoration(

        color:
        Colors.green.withValues(
          alpha:
          0.08,
        ),

        borderRadius:
        BorderRadius.circular(
          16,
        ),

        border:
        Border.all(
          color:
          Colors.green.withValues(
            alpha:
            0.25,
          ),
        ),
      ),

      child:
      Row(

        children: [

          Container(

            width:
            42,

            height:
            42,

            decoration:
            BoxDecoration(

              color:
              Colors.green.withValues(
                alpha:
                0.12,
              ),

              shape:
              BoxShape.circle,
            ),

            child:
            const Icon(
              Icons.check_circle,

              color:
              Colors.green,
            ),
          ),

          const SizedBox(
            width: 12,
          ),

          const Expanded(

            child:
            Column(

              crossAxisAlignment:
              CrossAxisAlignment.start,

              children: [

                Text(
                  "Request Completed",

                  style:
                  TextStyle(
                    fontSize:
                    16,

                    fontWeight:
                    FontWeight.bold,
                  ),
                ),

                SizedBox(
                  height: 4,
                ),

                Text(
                  "This blood request has been successfully completed.",

                  style:
                  TextStyle(
                    color:
                    textGrey,

                    fontSize:
                    13,
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }


  // ==========================================
  // AI INFORMATION
  // ==========================================

  Widget _buildAIInformation() {

    return Card(

      elevation:
      2,

      shape:
      RoundedRectangleBorder(
        borderRadius:
        BorderRadius.circular(
          16,
        ),
      ),

      child:
      Padding(

        padding:
        const EdgeInsets.all(
          16,
        ),

        child:
        Column(

          crossAxisAlignment:
          CrossAxisAlignment.start,

          children: [

            // ==========================================
            // AI HEADER
            // ==========================================

            Row(

              children: [

                Container(

                  width:
                  42,

                  height:
                  42,

                  decoration:
                  BoxDecoration(

                    color:
                    softRed,

                    borderRadius:
                    BorderRadius.circular(
                      12,
                    ),
                  ),

                  child:
                  const Icon(
                    Icons.auto_awesome,

                    color:
                    primaryRed,
                  ),
                ),

                const SizedBox(
                  width: 12,
                ),

                const Expanded(

                  child:
                  Column(

                    crossAxisAlignment:
                    CrossAxisAlignment.start,

                    children: [

                      Text(
                        "AI Donor Recommendation",

                        style:
                        TextStyle(
                          fontSize:
                          18,

                          fontWeight:
                          FontWeight.bold,
                        ),
                      ),

                      SizedBox(
                        height: 2,
                      ),

                      Text(
                        "Recommended donors based on compatibility, eligibility, availability and location",

                        style:
                        TextStyle(
                          fontSize:
                          12,

                          color:
                          textGrey,
                        ),
                      ),
                    ],
                  ),
                ),

                IconButton(

                  tooltip:
                  "Refresh Recommendations",

                  onPressed:
                  _isLoadingAI
                      ? null
                      : _loadAIRecommendations,

                  icon:
                  const Icon(
                    Icons.refresh,
                  ),
                ),
              ],
            ),

            const SizedBox(
              height: 16,
            ),

            const Divider(),

            const SizedBox(
              height: 8,
            ),


            // ==========================================
            // LOADING
            // ==========================================

            if (_isLoadingAI)
              _buildAILoading(),


            // ==========================================
            // ERROR
            // ==========================================

            if (!_isLoadingAI &&
                _aiError != null)
              _buildAIError(),


            // ==========================================
            // RESULT
            // ==========================================

            if (!_isLoadingAI &&
                _aiError == null &&
                _aiRecommendation != null)
              _buildAIResult(),


            // ==========================================
            // NO RESULT
            // ==========================================

            if (!_isLoadingAI &&
                _aiError == null &&
                _aiRecommendation == null)
              _buildAINotAvailable(),
          ],
        ),
      ),
    );
  }


  // ==========================================
  // AI LOADING
  // ==========================================

  Widget _buildAILoading() {

    return const Padding(

      padding:
      EdgeInsets.symmetric(
        vertical: 25,
      ),

      child:
      Center(

        child:
        Column(

          children: [

            CircularProgressIndicator(
              color:
              primaryRed,
            ),

            SizedBox(
              height: 14,
            ),

            Text(
              "AI is finding suitable donors...",

              style:
              TextStyle(
                color:
                textGrey,

                fontSize:
                14,
              ),
            ),
          ],
        ),
      ),
    );
  }


  // ==========================================
  // AI ERROR
  // ==========================================

  Widget _buildAIError() {

    return Container(

      width:
      double.infinity,

      padding:
      const EdgeInsets.all(
        14,
      ),

      decoration:
      BoxDecoration(

        color:
        Colors.red.withValues(
          alpha:
          0.06,
        ),

        borderRadius:
        BorderRadius.circular(
          12,
        ),

        border:
        Border.all(
          color:
          Colors.red.withValues(
            alpha:
            0.20,
          ),
        ),
      ),

      child:
      Column(

        crossAxisAlignment:
        CrossAxisAlignment.start,

        children: [

          Row(

            children: [

              const Icon(
                Icons.error_outline,

                color:
                Colors.red,
              ),

              const SizedBox(
                width: 8,
              ),

              const Expanded(

                child:
                Text(
                  "Unable to load AI recommendations",

                  style:
                  TextStyle(
                    fontWeight:
                    FontWeight.bold,

                    color:
                    Colors.red,
                  ),
                ),
              ),
            ],
          ),

          const SizedBox(
            height: 8,
          ),

          Text(
            _aiError!,

            style:
            const TextStyle(
              color:
              textGrey,

              fontSize:
              13,
            ),
          ),

          const SizedBox(
            height: 12,
          ),

          OutlinedButton.icon(

            onPressed:
            _loadAIRecommendations,

            icon:
            const Icon(
              Icons.refresh,
            ),

            label:
            const Text(
              "Try Again",
            ),
          ),
        ],
      ),
    );
  }


  // ==========================================
  // AI NOT AVAILABLE
  // ==========================================

  Widget _buildAINotAvailable() {

    return const Padding(

      padding:
      EdgeInsets.symmetric(
        vertical: 20,
      ),

      child:
      Center(

        child:
        Text(
          "AI recommendation is not available.",

          style:
          TextStyle(
            color:
            textGrey,
          ),
        ),
      ),
    );
  }


  // ==========================================
  // AI RESULT
  // ==========================================

  Widget _buildAIResult() {

    final ai =
    _aiRecommendation!;


    return _buildRecommendedDonors(ai);
  }


  // ==========================================
  // RECOMMENDED DONORS
  // ==========================================

  Widget _buildRecommendedDonors(
      AIRecommendationModel ai) {

    final donors =
        ai.recommendedDonors;


    // ==========================================
    // NO DONORS
    // ==========================================

    if (donors.isEmpty) {

      return Container(

        width:
        double.infinity,

        padding:
        const EdgeInsets.all(
          16,
        ),

        decoration:
        BoxDecoration(

          color:
          Colors.grey.withValues(
            alpha:
            0.06,
          ),

          borderRadius:
          BorderRadius.circular(
            14,
          ),
        ),

        child:
        const Column(

          children: [

            Icon(
              Icons.person_search_outlined,

              size:
              36,

              color:
              textGrey,
            ),

            SizedBox(
              height: 8,
            ),

            Text(
              "No suitable donors found.",

              style:
              TextStyle(
                fontWeight:
                FontWeight.w600,

                color:
                textDark,
              ),
            ),

            SizedBox(
              height: 4,
            ),

            Text(
              "The AI could not find a suitable donor for this request.",

              textAlign:
              TextAlign.center,

              style:
              TextStyle(
                color:
                textGrey,

                fontSize:
                12,
              ),
            ),
          ],
        ),
      );
    }


    // ==========================================
    // DONOR LIST
    // ==========================================

    return Column(

      crossAxisAlignment:
      CrossAxisAlignment.start,

      children: [

        Row(

          children: [

            const Icon(
              Icons.people_alt_outlined,

              color:
              primaryRed,

              size:
              21,
            ),

            const SizedBox(
              width: 8,
            ),

            Text(

              "${donors.length} Recommended Donor"
                  "${donors.length == 1 ? '' : 's'}",

              style:
              const TextStyle(
                fontSize:
                17,

                fontWeight:
                FontWeight.bold,

                color:
                textDark,
              ),
            ),
          ],
        ),

        const SizedBox(
          height: 10,
        ),

        ...donors.map(
              (donor) =>
              _buildDonorCard(
                donor,
              ),
        ),
      ],
    );
  }


  // ==========================================
  // DONOR CARD
  // ==========================================

  Widget _buildDonorCard(
      RecommendedDonorModel donor) {

    return Container(

      width:
      double.infinity,

      margin:
      const EdgeInsets.only(
        bottom: 12,
      ),

      padding:
      const EdgeInsets.all(
        14,
      ),

      decoration:
      BoxDecoration(

        color:
        Colors.white,

        borderRadius:
        BorderRadius.circular(
          14,
        ),

        border:
        Border.all(
          color:
          Colors.grey.withValues(
            alpha:
            0.18,
          ),
        ),

        boxShadow: [

          BoxShadow(

            color:
            Colors.black.withValues(
              alpha:
              0.03,
            ),

            blurRadius:
            6,

            offset:
            const Offset(
              0,
              2,
            ),
          ),
        ],
      ),

      child:
      Column(

        crossAxisAlignment:
        CrossAxisAlignment.start,

        children: [

          // ==========================================
          // DONOR BASIC INFORMATION
          // ==========================================

          Row(

            children: [

              Container(

                width:
                50,

                height:
                50,

                decoration:
                const BoxDecoration(
                  color:
                  softRed,

                  shape:
                  BoxShape.circle,
                ),

                child:
                const Icon(
                  Icons.person,

                  color:
                  primaryRed,

                  size:
                  27,
                ),
              ),

              const SizedBox(
                width: 12,
              ),

              Expanded(

                child:
                Column(

                  crossAxisAlignment:
                  CrossAxisAlignment.start,

                  children: [

                    Text(

                      donor.donorName,

                      style:
                      const TextStyle(
                        fontSize:
                        16,

                        fontWeight:
                        FontWeight.bold,

                        color:
                        textDark,
                      ),
                    ),

                    const SizedBox(
                      height: 5,
                    ),

                    Text(

                      donor.city,

                      style:
                      const TextStyle(
                        fontSize:
                        13,

                        color:
                        textGrey,
                      ),
                    ),
                  ],
                ),
              ),

              // ==========================================
              // BLOOD GROUP
              // ==========================================

              Container(

                padding:
                const EdgeInsets.symmetric(
                  horizontal: 12,
                  vertical: 7,
                ),

                decoration:
                BoxDecoration(

                  color:
                  primaryRed.withValues(
                    alpha:
                    0.08,
                  ),

                  borderRadius:
                  BorderRadius.circular(
                    20,
                  ),
                ),

                child:
                Text(

                  donor.bloodGroup,

                  style:
                  const TextStyle(
                    color:
                    primaryRed,

                    fontWeight:
                    FontWeight.bold,

                    fontSize:
                    13,
                  ),
                ),
              ),
            ],
          ),


          // ==========================================
          // RECOMMENDATION REASONS
          // ==========================================

          if (donor.recommendationReasons.isNotEmpty) ...[

            const SizedBox(
              height: 14,
            ),

            const Divider(),

            const SizedBox(
              height: 10,
            ),

            const Row(

              children: [

                Icon(
                  Icons.check_circle_outline,

                  color:
                  Colors.green,

                  size:
                  19,
                ),

                SizedBox(
                  width: 7,
                ),

                Text(
                  "Why this donor was recommended",

                  style:
                  TextStyle(
                    fontSize:
                    13,

                    fontWeight:
                    FontWeight.w600,

                    color:
                    textDark,
                  ),
                ),
              ],
            ),

            const SizedBox(
              height: 8,
            ),

            ...donor.recommendationReasons.map(
                  (reason) =>
                  _buildRecommendationReason(
                    reason,
                  ),
            ),
          ],
        ],
      ),
    );
  }


  // ==========================================
  // RECOMMENDATION REASON
  // ==========================================

  Widget _buildRecommendationReason(
      String reason) {

    return Padding(

      padding:
      const EdgeInsets.only(
        bottom: 5,
      ),

      child:
      Row(

        crossAxisAlignment:
        CrossAxisAlignment.start,

        children: [

          const Padding(

            padding:
            EdgeInsets.only(
              top: 5,
            ),

            child:
            Icon(

              Icons.circle,

              size:
              5,

              color:
              primaryRed,
            ),
          ),

          const SizedBox(
            width: 9,
          ),

          Expanded(

            child:
            Text(

              reason,

              style:
              const TextStyle(
                fontSize:
                12.5,

                color:
                textGrey,

                height:
                1.35,
              ),
            ),
          ),
        ],
      ),
    );
  }


  // ==========================================
  // SECTION CARD
  // ==========================================

  Widget _sectionCard({

    required String title,

    required IconData icon,

    required List<Widget> children,
  }) {

    return Card(

      elevation:
      2,

      shape:
      RoundedRectangleBorder(
        borderRadius:
        BorderRadius.circular(
          16,
        ),
      ),

      child:
      Padding(

        padding:
        const EdgeInsets.all(
          16,
        ),

        child:
        Column(

          crossAxisAlignment:
          CrossAxisAlignment.start,

          children: [

            Row(

              children: [

                Container(

                  width:
                  38,

                  height:
                  38,

                  decoration:
                  BoxDecoration(

                    color:
                    softRed,

                    borderRadius:
                    BorderRadius.circular(
                      10,
                    ),
                  ),

                  child:
                  Icon(

                    icon,

                    color:
                    primaryRed,

                    size:
                    21,
                  ),
                ),

                const SizedBox(
                  width: 10,
                ),

                Expanded(

                  child:
                  Text(

                    title,

                    style:
                    const TextStyle(
                      fontSize:
                      18,

                      fontWeight:
                      FontWeight.bold,

                      color:
                      textDark,
                    ),
                  ),
                ),
              ],
            ),

            const SizedBox(
              height: 12,
            ),

            const Divider(),

            const SizedBox(
              height: 4,
            ),

            ...children,
          ],
        ),
      ),
    );
  }


  // ==========================================
  // DETAIL ROW
  // ==========================================

  Widget _detailRow(
      String label,
      String? value,
      ) {

    return Padding(

      padding:
      const EdgeInsets.symmetric(
        vertical: 8,
      ),

      child:
      Row(

        crossAxisAlignment:
        CrossAxisAlignment.start,

        children: [

          SizedBox(

            width:
            135,

            child:
            Text(

              label,

              style:
              const TextStyle(
                color:
                textGrey,

                fontWeight:
                FontWeight.w500,

                fontSize:
                14,
              ),
            ),
          ),

          const SizedBox(
            width: 10,
          ),

          Expanded(

            child:
            Text(

              value ??
                  "Not available",

              style:
              const TextStyle(
                color:
                textDark,

                fontWeight:
                FontWeight.w600,

                fontSize:
                14,
              ),
            ),
          ),
        ],
      ),
    );
  }


  // ==========================================
  // STATUS CHIP
  // ==========================================

  Widget _statusChip(
      String status) {

    final normalizedStatus =
    status.toUpperCase();

    Color color;

    IconData icon;


    switch (normalizedStatus) {

      case "FULFILLED":

        color =
            Colors.orange.shade700;

        icon =
            Icons.volunteer_activism;

        break;


      case "COMPLETED":

        color =
            Colors.green.shade700;

        icon =
            Icons.check_circle;

        break;


      case "PENDING":

        color =
            Colors.blue.shade700;

        icon =
            Icons.pending_outlined;

        break;


      default:

        color =
            Colors.grey.shade700;

        icon =
            Icons.info_outline;
    }


    return Container(

      padding:
      const EdgeInsets.symmetric(
        horizontal: 14,
        vertical: 8,
      ),

      decoration:
      BoxDecoration(

        color:
        color.withValues(
          alpha:
          0.10,
        ),

        borderRadius:
        BorderRadius.circular(
          30,
        ),

        border:
        Border.all(
          color:
          color.withValues(
            alpha:
            0.20,
          ),
        ),
      ),

      child:
      Row(

        mainAxisSize:
        MainAxisSize.min,

        children: [

          Icon(

            icon,

            size:
            17,

            color:
            color,
          ),

          const SizedBox(
            width: 6,
          ),

          Text(

            normalizedStatus,

            style:
            TextStyle(
              color:
              color,

              fontWeight:
              FontWeight.bold,

              fontSize:
              13,
            ),
          ),
        ],
      ),
    );
  }
}