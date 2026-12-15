import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

import '../providers/hospital_statistics_provider.dart';

class HospitalStatisticsScreen extends StatefulWidget {
  const HospitalStatisticsScreen({
    super.key,
  });

  @override
  State<HospitalStatisticsScreen> createState() =>
      _HospitalStatisticsScreenState();
}

class _HospitalStatisticsScreenState
    extends State<HospitalStatisticsScreen> {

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
  Color(0xFF757575);

  // ==========================================
  // INIT STATE
  // ==========================================

  @override
  void initState() {
    super.initState();

    WidgetsBinding.instance.addPostFrameCallback((_) {
      if (!mounted) return;

      context
          .read<HospitalStatisticsProvider>()
          .loadStatistics();
    });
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

        centerTitle:
        true,

        elevation:
        0,

        title:
        const Text(
          "Hospital Statistics",

          style: TextStyle(
            fontWeight:
            FontWeight.bold,
          ),
        ),

        actions: [

          Consumer<HospitalStatisticsProvider>(
            builder: (
                context,
                provider,
                child,
                ) {

              return IconButton(

                tooltip:
                "Refresh",

                onPressed:
                provider.isLoading
                    ? null
                    : provider.loadStatistics,

                icon:
                const Icon(
                  Icons.refresh,
                ),
              );
            },
          ),
        ],
      ),

      // ==========================================
      // BODY
      // ==========================================

      body:
      Consumer<HospitalStatisticsProvider>(
        builder: (
            context,
            provider,
            child,
            ) {

          // ==========================================
          // LOADING
          // ==========================================

          if (provider.isLoading) {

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

          if (provider.error != null) {

            return _buildErrorState(
              provider,
            );
          }

          // ==========================================
          // NO DATA
          // ==========================================

          if (provider.statistics == null) {

            return _buildEmptyState();
          }

          // ==========================================
          // STATISTICS
          // ==========================================

          final statistics =
          provider.statistics!;

          return RefreshIndicator(

            color:
            primaryRed,

            onRefresh:
            provider.loadStatistics,

            child:
            SingleChildScrollView(

              physics:
              const AlwaysScrollableScrollPhysics(),

              padding:
              const EdgeInsets.fromLTRB(
                16,
                18,
                16,
                30,
              ),

              child:
              Column(

                crossAxisAlignment:
                CrossAxisAlignment.start,

                children: [

                  // ==========================================
                  // HOSPITAL HEADER
                  // ==========================================

                  _buildHospitalHeader(
                    statistics.hospitalName,
                  ),

                  const SizedBox(
                    height: 24,
                  ),

                  // ==========================================
                  // BLOOD REQUEST STATISTICS
                  // ==========================================

                  _buildSectionTitle(
                    "Blood Request Statistics",
                    Icons.bloodtype_outlined,
                  ),

                  const SizedBox(
                    height: 14,
                  ),

                  Row(
                    children: [

                      Expanded(
                        child:
                        _buildStatCard(
                          icon:
                          Icons.bloodtype,
                          iconColor:
                          primaryRed,
                          value:
                          statistics
                              .totalBloodRequests
                              .toString(),
                          title:
                          "Blood Requests",
                        ),
                      ),

                      const SizedBox(
                        width: 12,
                      ),

                      Expanded(
                        child:
                        _buildStatCard(
                          icon:
                          Icons.handshake_outlined,
                          iconColor:
                          Colors.green,
                          value:
                          statistics
                              .successfulMatches
                              .toString(),
                          title:
                          "Successful Matches",
                        ),
                      ),
                    ],
                  ),

                  const SizedBox(
                    height: 24,
                  ),

                  // ==========================================
                  // AI & PERFORMANCE
                  // ==========================================

                  _buildSectionTitle(
                    "AI & Performance",
                    Icons.auto_awesome,
                  ),

                  const SizedBox(
                    height: 14,
                  ),

                  _buildInformationCard(
                    icon:
                    Icons.speed_outlined,
                    title:
                    "Average Response Time",
                    value:
                    "${statistics.averageResponseTimeMinutes.toStringAsFixed(1)} min",
                  ),

                  const SizedBox(
                    height: 10,
                  ),

                  _buildInformationCard(
                    icon:
                    Icons.psychology_outlined,
                    title:
                    "AI Priority Score",
                    value:
                    statistics
                        .aiPriorityScore
                        .toStringAsFixed(1),
                  ),

                  const SizedBox(
                    height: 10,
                  ),

                  _buildInformationCard(
                    icon:
                    Icons.star_outline,
                    title:
                    "Hospital Rating",
                    value:
                    statistics
                        .hospitalRating
                        .toStringAsFixed(1),
                  ),

                  const SizedBox(
                    height: 24,
                  ),

                  // ==========================================
                  // HOSPITAL CAPACITY
                  // ==========================================

                  _buildSectionTitle(
                    "Hospital Capacity",
                    Icons.hotel_outlined,
                  ),

                  const SizedBox(
                    height: 14,
                  ),

                  Row(
                    children: [

                      Expanded(
                        child:
                        _buildStatCard(
                          icon:
                          Icons.hotel,
                          iconColor:
                          Colors.blue,
                          value:
                          statistics
                              .totalBeds
                              .toString(),
                          title:
                          "Total Beds",
                        ),
                      ),

                      const SizedBox(
                        width: 12,
                      ),

                      Expanded(
                        child:
                        _buildStatCard(
                          icon:
                          Icons.local_hospital_outlined,
                          iconColor:
                          Colors.purple,
                          value:
                          statistics
                              .icuBeds
                              .toString(),
                          title:
                          "ICU Beds",
                        ),
                      ),
                    ],
                  ),

                  const SizedBox(
                    height: 24,
                  ),

                  // ==========================================
                  // HOSPITAL FACILITIES
                  // ==========================================

                  _buildSectionTitle(
                    "Hospital Facilities",
                    Icons.medical_services_outlined,
                  ),

                  const SizedBox(
                    height: 14,
                  ),

                  _buildFacilityTile(
                    "Trauma Center",
                    statistics.traumaCenter,
                  ),

                  _buildFacilityTile(
                    "ICU Available",
                    statistics.icuAvailable,
                  ),

                  _buildFacilityTile(
                    "Organ Donation Center",
                    statistics.organDonationCenter,
                  ),

                  _buildFacilityTile(
                    "Accepts Emergency Requests",
                    statistics.acceptsEmergencyRequests,
                  ),

                  _buildFacilityTile(
                    "24x7 Available",
                    statistics.is24x7Available,
                  ),

                  const SizedBox(
                    height: 24,
                  ),

                  // ==========================================
                  // HOSPITAL STATUS
                  // ==========================================

                  _buildSectionTitle(
                    "Hospital Status",
                    Icons.verified_outlined,
                  ),

                  const SizedBox(
                    height: 14,
                  ),

                  _buildInformationCard(
                    icon:
                    Icons.local_hospital_outlined,
                    title:
                    "Hospital Status",
                    value:
                    statistics.hospitalStatus,
                  ),

                  const SizedBox(
                    height: 10,
                  ),

                  _buildInformationCard(
                    icon:
                    Icons.verified_user_outlined,
                    title:
                    "Verification Status",
                    value:
                    statistics.verificationStatus,
                  ),

                  const SizedBox(
                    height: 10,
                  ),

                  // ==========================================
                  // BOTTOM INFORMATION
                  // ==========================================

                  _buildLastUpdatedCard(),

                  const SizedBox(
                    height: 10,
                  ),
                ],
              ),
            ),
          );
        },
      ),
    );
  }

  // ==========================================
  // HOSPITAL HEADER
  // ==========================================

  Widget _buildHospitalHeader(
      String hospitalName,
      ) {

    return Container(

      width:
      double.infinity,

      padding:
      const EdgeInsets.all(20),

      decoration:
      BoxDecoration(

        color:
        Colors.white,

        borderRadius:
        BorderRadius.circular(20),

        boxShadow: [

          BoxShadow(
            color:
            Colors.black.withValues(
              alpha: 0.06,
            ),

            blurRadius:
            10,

            offset:
            const Offset(0, 4),
          ),
        ],
      ),

      child:
      Row(

        children: [

          Container(

            width:
            64,

            height:
            64,

            decoration:
            const BoxDecoration(

              color:
              softRed,

              shape:
              BoxShape.circle,
            ),

            child:
            const Icon(

              Icons.local_hospital,

              color:
              primaryRed,

              size:
              34,
            ),
          ),

          const SizedBox(
            width: 16,
          ),

          Expanded(

            child:
            Column(

              crossAxisAlignment:
              CrossAxisAlignment.start,

              children: [

                const Text(
                  "Hospital",

                  style:
                  TextStyle(
                    color:
                    textGrey,

                    fontSize:
                    13,

                    fontWeight:
                    FontWeight.w500,
                  ),
                ),

                const SizedBox(
                  height: 4,
                ),

                Text(

                  hospitalName,

                  maxLines:
                  2,

                  overflow:
                  TextOverflow.ellipsis,

                  style:
                  const TextStyle(
                    color:
                    textDark,

                    fontSize:
                    21,

                    fontWeight:
                    FontWeight.bold,
                  ),
                ),

                const SizedBox(
                  height: 4,
                ),

                const Text(
                  "Performance & operational overview",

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
          ),
        ],
      ),
    );
  }

  // ==========================================
  // SECTION TITLE
  // ==========================================

  Widget _buildSectionTitle(
      String title,
      IconData icon,
      ) {

    return Row(

      children: [

        Container(

          width:
          36,

          height:
          36,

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
            20,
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
              19,

              fontWeight:
              FontWeight.bold,

              color:
              textDark,
            ),
          ),
        ),
      ],
    );
  }

  // ==========================================
  // STAT CARD
  // ==========================================

  Widget _buildStatCard({

    required IconData icon,

    required Color iconColor,

    required String value,

    required String title,
  }) {

    return Container(

      padding:
      const EdgeInsets.symmetric(
        horizontal: 14,
        vertical: 18,
      ),

      decoration:
      BoxDecoration(

        color:
        Colors.white,

        borderRadius:
        BorderRadius.circular(18),

        boxShadow: [

          BoxShadow(
            color:
            Colors.black.withValues(
              alpha: 0.06,
            ),

            blurRadius:
            8,

            offset:
            const Offset(0, 3),
          ),
        ],
      ),

      child:
      Column(

        children: [

          Container(

            width:
            48,

            height:
            48,

            decoration:
            BoxDecoration(

              color:
              iconColor.withValues(
                alpha: 0.10,
              ),

              shape:
              BoxShape.circle,
            ),

            child:
            Icon(

              icon,

              color:
              iconColor,

              size:
              26,
            ),
          ),

          const SizedBox(
            height: 10,
          ),

          Text(

            value,

            style:
            const TextStyle(
              fontSize:
              26,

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

            title,

            textAlign:
            TextAlign.center,

            maxLines:
            2,

            overflow:
            TextOverflow.ellipsis,

            style:
            const TextStyle(
              fontSize:
              12,

              color:
              textGrey,

              fontWeight:
              FontWeight.w500,
            ),
          ),
        ],
      ),
    );
  }

  // ==========================================
  // INFORMATION CARD
  // ==========================================

  Widget _buildInformationCard({

    required IconData icon,

    required String title,

    required String value,
  }) {

    return Container(

      width:
      double.infinity,

      padding:
      const EdgeInsets.symmetric(
        horizontal: 16,
        vertical: 15,
      ),

      decoration:
      BoxDecoration(

        color:
        Colors.white,

        borderRadius:
        BorderRadius.circular(15),

        boxShadow: [

          BoxShadow(
            color:
            Colors.black.withValues(
              alpha: 0.05,
            ),

            blurRadius:
            6,

            offset:
            const Offset(0, 2),
          ),
        ],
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
            const BoxDecoration(

              color:
              softRed,

              shape:
              BoxShape.circle,
            ),

            child:
            Icon(

              icon,

              color:
              primaryRed,

              size:
              22,
            ),
          ),

          const SizedBox(
            width: 12,
          ),

          Expanded(

            child:
            Text(

              title,

              style:
              const TextStyle(
                fontSize:
                14,

                color:
                textGrey,

                fontWeight:
                FontWeight.w500,
              ),
            ),
          ),

          const SizedBox(
            width: 8,
          ),

          Flexible(

            child:
            Text(

              value,

              textAlign:
              TextAlign.right,

              maxLines:
              2,

              overflow:
              TextOverflow.ellipsis,

              style:
              const TextStyle(
                fontSize:
                15,

                color:
                textDark,

                fontWeight:
                FontWeight.bold,
              ),
            ),
          ),
        ],
      ),
    );
  }

  // ==========================================
  // FACILITY TILE
  // ==========================================

  Widget _buildFacilityTile(
      String title,
      bool available,
      ) {

    final Color color =
    available
        ? Colors.green
        : Colors.grey;

    return Container(

      margin:
      const EdgeInsets.only(
        bottom: 10,
      ),

      padding:
      const EdgeInsets.symmetric(
        horizontal: 16,
        vertical: 14,
      ),

      decoration:
      BoxDecoration(

        color:
        Colors.white,

        borderRadius:
        BorderRadius.circular(14),

        boxShadow: [

          BoxShadow(
            color:
            Colors.black.withValues(
              alpha: 0.04,
            ),

            blurRadius:
            5,

            offset:
            const Offset(0, 2),
          ),
        ],
      ),

      child:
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
              color.withValues(
                alpha: 0.10,
              ),

              shape:
              BoxShape.circle,
            ),

            child:
            Icon(

              available
                  ? Icons.check
                  : Icons.close,

              color:
              color,

              size:
              21,
            ),
          ),

          const SizedBox(
            width: 12,
          ),

          Expanded(

            child:
            Text(

              title,

              style:
              const TextStyle(
                fontSize:
                14,

                color:
                textDark,

                fontWeight:
                FontWeight.w500,
              ),
            ),
          ),

          Text(

            available
                ? "Available"
                : "Not Available",

            style:
            TextStyle(
              fontSize:
              12,

              fontWeight:
              FontWeight.bold,

              color:
              color,
            ),
          ),
        ],
      ),
    );
  }

  // ==========================================
  // LAST UPDATED
  // ==========================================

  Widget _buildLastUpdatedCard() {

    return Container(

      width:
      double.infinity,

      padding:
      const EdgeInsets.all(14),

      decoration:
      BoxDecoration(

        color:
        Colors.grey.shade100,

        borderRadius:
        BorderRadius.circular(12),
      ),

      child:
      const Row(

        children: [

          Icon(
            Icons.info_outline,
            size: 18,
            color: textGrey,
          ),

          SizedBox(
            width: 8,
          ),

          Expanded(

            child:
            Text(

              "Statistics are updated from the hospital's current system data.",

              style:
              TextStyle(
                fontSize:
                11,

                color:
                textGrey,
              ),
            ),
          ),
        ],
      ),
    );
  }

  // ==========================================
  // ERROR STATE
  // ==========================================

  Widget _buildErrorState(
      HospitalStatisticsProvider provider,
      ) {

    return RefreshIndicator(

      color:
      primaryRed,

      onRefresh:
      provider.loadStatistics,

      child:
      ListView(

        physics:
        const AlwaysScrollableScrollPhysics(),

        padding:
        const EdgeInsets.symmetric(
          horizontal: 24,
        ),

        children: [

          const SizedBox(
            height: 140,
          ),

          const Icon(

            Icons.error_outline,

            color:
            primaryRed,

            size:
            64,
          ),

          const SizedBox(
            height: 18,
          ),

          const Text(

            "Unable to load statistics",

            textAlign:
            TextAlign.center,

            style:
            TextStyle(
              fontSize:
              20,

              fontWeight:
              FontWeight.bold,

              color:
              textDark,
            ),
          ),

          const SizedBox(
            height: 10,
          ),

          Text(

            provider.error!,

            textAlign:
            TextAlign.center,

            style:
            const TextStyle(
              color:
              textGrey,

              fontSize:
              14,
            ),
          ),

          const SizedBox(
            height: 22,
          ),

          Center(

            child:
            ElevatedButton.icon(

              onPressed:
              provider.loadStatistics,

              style:
              ElevatedButton.styleFrom(

                backgroundColor:
                primaryRed,

                foregroundColor:
                Colors.white,

                padding:
                const EdgeInsets.symmetric(
                  horizontal: 22,
                  vertical: 13,
                ),

                shape:
                RoundedRectangleBorder(
                  borderRadius:
                  BorderRadius.circular(
                    12,
                  ),
                ),
              ),

              icon:
              const Icon(
                Icons.refresh,
              ),

              label:
              const Text(
                "Retry",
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
      context
          .read<HospitalStatisticsProvider>()
          .loadStatistics,

      child:
      ListView(

        physics:
        const AlwaysScrollableScrollPhysics(),

        children: [

          const SizedBox(
            height: 160,
          ),

          Container(

            width:
            80,

            height:
            80,

            margin:
            const EdgeInsets.symmetric(
              horizontal: 150,
            ),

            decoration:
            const BoxDecoration(

              color:
              softRed,

              shape:
              BoxShape.circle,
            ),

            child:
            const Icon(

              Icons.analytics_outlined,

              color:
              primaryRed,

              size:
              42,
            ),
          ),

          const SizedBox(
            height: 20,
          ),

          const Text(

            "No Statistics Available",

            textAlign:
            TextAlign.center,

            style:
            TextStyle(
              fontSize:
              20,

              fontWeight:
              FontWeight.bold,

              color:
              textDark,
            ),
          ),

          const SizedBox(
            height: 8,
          ),

          const Text(

            "Hospital statistics will appear here once data is available.",

            textAlign:
            TextAlign.center,

            style:
            TextStyle(
              fontSize:
              13,

              color:
              textGrey,
            ),
          ),
        ],
      ),
    );
  }
}