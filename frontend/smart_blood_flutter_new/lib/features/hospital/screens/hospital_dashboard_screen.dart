import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

import '../providers/notification_provider.dart';
import '../models/notification_model.dart';

import 'edit_hospital_profile_screen.dart';
import 'hospital_blood_requests_screen.dart';
import 'hospital_profile_screen.dart';
import 'hospital_statistics_screen.dart';

import '../../../features/maps/screens/hospital_map_screen.dart';

import '../providers/hospital_dashboard_provider.dart';
import '../providers/hospital_profile_provider.dart';
import '../providers/hospital_statistics_provider.dart';

import '../../../features/auth/providers/auth_provider.dart';
import '../../../features/auth/screens/login_screen.dart';


// ==========================================================
// HOSPITAL DASHBOARD SCREEN
// ==========================================================

class HospitalDashboardScreen extends StatefulWidget {
  const HospitalDashboardScreen({
    super.key,
  });

  @override
  State<HospitalDashboardScreen> createState() =>
      _HospitalDashboardScreenState();
}


// ==========================================================
// STATE
// ==========================================================

class _HospitalDashboardScreenState
    extends State<HospitalDashboardScreen> {

  // ==========================================================
  // COLORS
  // ==========================================================

  static const Color backgroundColor =
  Color(0xffF7F7F7);

  static const Color primaryRed =
  Color(0xffC62828);

  static const Color softRed =
  Color(0xffFDECEA);


  // ==========================================================
  // STATE VARIABLES
  // ==========================================================

  int _selectedIndex = 0;

  bool _isNotificationOpening = false;


  // ==========================================================
  // INIT STATE
  // ==========================================================

  @override
  void initState() {
    super.initState();

    WidgetsBinding.instance.addPostFrameCallback((_) {

      if (!mounted) {
        return;
      }

      context
          .read<HospitalDashboardProvider>()
          .loadDashboard();
    });
  }


  // ==========================================================
  // LOGOUT
  // ==========================================================

  Future<void> _logout() async {

    final bool? shouldLogout =
    await showDialog<bool>(
      context: context,

      builder: (BuildContext dialogContext) {

        return AlertDialog(

          shape:
          RoundedRectangleBorder(
            borderRadius:
            BorderRadius.circular(18),
          ),

          title: const Row(
            children: [

              Icon(
                Icons.logout,
                color: primaryRed,
              ),

              SizedBox(
                width: 10,
              ),

              Text(
                "Logout",
              ),
            ],
          ),

          content: const Text(
            "Are you sure you want to logout?",
          ),

          actions: [

            TextButton(

              onPressed: () {

                Navigator.of(
                  dialogContext,
                ).pop(false);
              },

              child: const Text(
                "Cancel",

                style: TextStyle(
                  color: Colors.grey,
                ),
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

                Navigator.of(
                  dialogContext,
                ).pop(true);
              },

              child: const Text(
                "Logout",
              ),
            ),
          ],
        );
      },
    );


    // ========================================================
    // USER CANCELLED
    // ========================================================

    if (shouldLogout != true) {
      return;
    }


    // ========================================================
    // AUTH LOGOUT
    // ========================================================

    await context
        .read<AuthProvider>()
        .logout();


    // ========================================================
    // CHECK MOUNTED
    // ========================================================

    if (!mounted) {
      return;
    }


    // ========================================================
    // GO TO LOGIN
    // ========================================================

    Navigator.of(context).pushAndRemoveUntil(

      MaterialPageRoute(
        builder: (_) =>
        const LoginScreen(),
      ),

          (Route<dynamic> route) =>
      false,
    );
  }


  // ==========================================================
  // OPEN NOTIFICATIONS
  // ==========================================================

  Future<void> _openNotifications() async {

    if (_isNotificationOpening) {
      return;
    }


    setState(() {
      _isNotificationOpening = true;
    });


    final HospitalNotificationProvider
    notificationProvider =
    HospitalNotificationProvider();


    try {

      // ======================================================
      // LOAD NOTIFICATIONS
      // ======================================================

      await notificationProvider
          .loadNotifications();


      if (!mounted) {
        notificationProvider.dispose();
        return;
      }


      // ======================================================
      // OPEN BOTTOM SHEET
      // ======================================================

      await showModalBottomSheet<void>(

        context: context,

        isScrollControlled: true,

        backgroundColor:
        Colors.transparent,

        builder: (BuildContext sheetContext) {

          return ChangeNotifierProvider.value(

            value:
            notificationProvider,

            child:
            _buildNotificationSheet(
              sheetContext,
            ),
          );
        },
      );

    } catch (e) {

      debugPrint(
        "Notification Error: $e",
      );

    } finally {

      // ======================================================
      // DISPOSE PROVIDER
      // ======================================================

      notificationProvider.dispose();


      if (mounted) {

        setState(() {
          _isNotificationOpening = false;
        });
      }
    }
  }


  // ==========================================================
  // NOTIFICATION CARD
  // ==========================================================

  Widget _buildNotificationCard(
      NotificationModel notification,
      HospitalNotificationProvider provider,
      ) {

    final bool isApproved =
        notification.notificationType ==
            "REQUEST_ACCEPTED";


    final bool isRejected =
        notification.notificationType ==
            "REQUEST_REJECTED";


    Color iconColor =
        primaryRed;

    IconData icon =
        Icons.notifications_active;


    if (isApproved) {

      iconColor =
          Colors.green;

      icon =
          Icons.check_circle;
    }


    if (isRejected) {

      iconColor =
          Colors.red;

      icon =
          Icons.cancel;
    }


    return InkWell(

      borderRadius:
      BorderRadius.circular(16),

      onTap: () async {

        if (!notification.isRead) {

          await provider.markAsRead(
            notification.id,
          );
        }
      },

      child:
      Container(

        width:
        double.infinity,

        padding:
        const EdgeInsets.all(14),

        decoration:
        BoxDecoration(

          color:
          isApproved
              ? Colors.green.shade50
              : isRejected
              ? Colors.red.shade50
              : Colors.grey.shade50,

          borderRadius:
          BorderRadius.circular(16),

          border:
          Border.all(
            color:
            iconColor.withValues(
              alpha: 0.20,
            ),
          ),
        ),

        child:
        Row(

          crossAxisAlignment:
          CrossAxisAlignment.start,

          children: [

            // =================================================
            // ICON
            // =================================================

            Container(

              padding:
              const EdgeInsets.all(10),

              decoration:
              BoxDecoration(

                color:
                iconColor.withValues(
                  alpha: 0.12,
                ),

                borderRadius:
                BorderRadius.circular(12),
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
              width: 12,
            ),


            // =================================================
            // CONTENT
            // =================================================

            Expanded(

              child:
              Column(

                crossAxisAlignment:
                CrossAxisAlignment.start,

                children: [

                  Text(

                    notification.title,

                    style:
                    const TextStyle(
                      fontSize: 15,

                      fontWeight:
                      FontWeight.bold,
                    ),
                  ),


                  const SizedBox(
                    height: 6,
                  ),


                  Text(

                    notification.message,

                    style:
                    TextStyle(
                      fontSize: 13,

                      height: 1.4,

                      color:
                      Colors.grey.shade700,
                    ),
                  ),


                  const SizedBox(
                    height: 8,
                  ),


                  if (notification.referenceId != null)

                    Text(

                      "Request ID: "
                          "#${notification.referenceId}",

                      style:
                      TextStyle(
                        fontSize: 11,

                        fontWeight:
                        FontWeight.w600,

                        color:
                        Colors.grey.shade600,
                      ),
                    ),
                ],
              ),
            ),


            // =================================================
            // UNREAD INDICATOR
            // =================================================

            if (!notification.isRead)

              Container(

                width: 8,

                height: 8,

                margin:
                const EdgeInsets.only(
                  top: 5,
                  left: 8,
                ),

                decoration:
                const BoxDecoration(
                  color: primaryRed,
                  shape: BoxShape.circle,
                ),
              ),
          ],
        ),
      ),
    );
  }


  // ==========================================================
  // NOTIFICATION SHEET
  // ==========================================================

  Widget _buildNotificationSheet(
      BuildContext sheetContext,
      ) {

    return Container(

      constraints:
      BoxConstraints(
        maxHeight:
        MediaQuery.of(context).size.height * 0.75,
      ),

      decoration:
      const BoxDecoration(
        color: Colors.white,

        borderRadius:
        BorderRadius.vertical(
          top:
          Radius.circular(24),
        ),
      ),

      child:
      SafeArea(

        child:
        Padding(

          padding:
          const EdgeInsets.fromLTRB(
            20,
            18,
            20,
            20,
          ),

          child:
          Column(

            mainAxisSize:
            MainAxisSize.min,

            children: [

              // =================================================
              // HEADER
              // =================================================

              Row(

                children: [

                  Container(

                    padding:
                    const EdgeInsets.all(10),

                    decoration:
                    BoxDecoration(
                      color:
                      softRed,

                      borderRadius:
                      BorderRadius.circular(12),
                    ),

                    child:
                    const Icon(
                      Icons.notifications,
                      color:
                      primaryRed,
                    ),
                  ),


                  const SizedBox(
                    width: 12,
                  ),


                  const Expanded(

                    child:
                    Text(
                      "Notifications",

                      style:
                      TextStyle(
                        fontSize: 20,

                        fontWeight:
                        FontWeight.bold,
                      ),
                    ),
                  ),


                  IconButton(

                    onPressed: () {

                      Navigator.of(
                        sheetContext,
                      ).pop();
                    },

                    icon:
                    const Icon(
                      Icons.close,
                    ),
                  ),
                ],
              ),


              const SizedBox(
                height: 18,
              ),


              // =================================================
              // NOTIFICATION CONTENT
              // =================================================

              Flexible(

                child:
                Consumer<
                    HospitalNotificationProvider>(

                  builder:
                      (
                      BuildContext context,
                      HospitalNotificationProvider provider,
                      Widget? child,
                      ) {

                    // ==========================================
                    // LOADING
                    // ==========================================

                    if (provider.isLoading) {

                      return const Padding(

                        padding:
                        EdgeInsets.all(40),

                        child:
                        Center(

                          child:
                          CircularProgressIndicator(
                            color:
                            primaryRed,
                          ),
                        ),
                      );
                    }


                    // ==========================================
                    // ERROR
                    // ==========================================

                    if (provider.error != null &&
                        provider.notifications.isEmpty) {

                      return Padding(

                        padding:
                        const EdgeInsets.all(24),

                        child:
                        Column(

                          children: [

                            Icon(

                              Icons
                                  .notifications_off_outlined,

                              size:
                              48,

                              color:
                              Colors.grey.shade500,
                            ),


                            const SizedBox(
                              height: 12,
                            ),


                            const Text(

                              "Unable to load notifications",

                              style:
                              TextStyle(
                                fontSize: 16,

                                fontWeight:
                                FontWeight.w600,
                              ),
                            ),


                            const SizedBox(
                              height: 8,
                            ),


                            Text(

                              provider.error
                                  .toString(),

                              textAlign:
                              TextAlign.center,

                              style:
                              TextStyle(
                                fontSize: 12,

                                color:
                                Colors.grey.shade600,
                              ),
                            ),


                            const SizedBox(
                              height: 16,
                            ),


                            SizedBox(

                              width:
                              double.infinity,

                              child:
                              ElevatedButton(

                                style:
                                ElevatedButton
                                    .styleFrom(
                                  backgroundColor:
                                  primaryRed,

                                  foregroundColor:
                                  Colors.white,

                                  padding:
                                  const EdgeInsets
                                      .symmetric(
                                    vertical: 13,
                                  ),
                                ),

                                onPressed:
                                provider
                                    .loadNotifications,

                                child:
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
                    // EMPTY
                    // ==========================================

                    if (provider
                        .notifications
                        .isEmpty) {

                      return Container(

                        width:
                        double.infinity,

                        padding:
                        const EdgeInsets.symmetric(
                          vertical: 28,
                          horizontal: 20,
                        ),

                        decoration:
                        BoxDecoration(

                          color:
                          Colors.grey.shade50,

                          borderRadius:
                          BorderRadius.circular(16),

                          border:
                          Border.all(
                            color:
                            Colors.grey.shade200,
                          ),
                        ),

                        child:
                        Column(

                          children: [

                            Icon(

                              Icons
                                  .notifications_none,

                              size:
                              48,

                              color:
                              Colors.grey.shade500,
                            ),


                            const SizedBox(
                              height: 12,
                            ),


                            const Text(

                              "No new notifications",

                              style:
                              TextStyle(
                                fontSize: 16,

                                fontWeight:
                                FontWeight.w600,
                              ),
                            ),


                            const SizedBox(
                              height: 6,
                            ),


                            Text(

                              "Blood request updates "
                                  "will appear here.",

                              textAlign:
                              TextAlign.center,

                              style:
                              TextStyle(
                                fontSize: 13,

                                color:
                                Colors.grey.shade600,
                              ),
                            ),
                          ],
                        ),
                      );
                    }


                    // ==========================================
                    // NOTIFICATION LIST
                    // ==========================================

                    return ListView.separated(

                      shrinkWrap:
                      true,

                      itemCount:
                      provider
                          .notifications
                          .length,

                      separatorBuilder:
                          (_, __) =>
                      const SizedBox(
                        height: 10,
                      ),

                      itemBuilder:
                          (
                          BuildContext context,
                          int index,
                          ) {

                        final NotificationModel
                        notification =
                        provider
                            .notifications[index];

                        return _buildNotificationCard(
                          notification,
                          provider,
                        );
                      },
                    );
                  },
                ),
              ),


              const SizedBox(
                height: 10,
              ),
            ],
          ),
        ),
      ),
    );
  }


  // ==========================================================
  // BOTTOM NAVIGATION
  // ==========================================================

  void _onNavigationItemSelected(
      int index,
      ) {

    setState(() {
      _selectedIndex = index;
    });
  }


  // ==========================================================
  // BUILD
  // ==========================================================

  @override
  Widget build(
      BuildContext context,
      ) {

    final HospitalDashboardProvider provider =
    context.watch<
        HospitalDashboardProvider>();

    final dashboard =
        provider.dashboard;


    // ========================================================
    // HOSPITAL NAME
    // ========================================================

    String hospitalName =
        "Hospital";


    try {

      final dynamic dynamicDashboard =
          dashboard;

      final dynamic name =
          dynamicDashboard?.hospitalName;

      if (name != null &&
          name.toString().trim().isNotEmpty) {

        hospitalName =
            name.toString().trim();
      }

    } catch (_) {

      hospitalName =
      "Hospital";
    }


    return Scaffold(

      backgroundColor:
      backgroundColor,


      // ======================================================
      // APP BAR
      // ======================================================

      appBar:
      AppBar(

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

          "Hospital Dashboard",

          style:
          TextStyle(
            fontWeight:
            FontWeight.bold,
          ),
        ),

        actions: [

          // ==================================================
          // REFRESH
          // ==================================================

          IconButton(

            tooltip:
            "Refresh",

            icon:
            const Icon(
              Icons.refresh,
            ),

            onPressed: () {

              context
                  .read<
                  HospitalDashboardProvider>()
                  .loadDashboard();
            },
          ),


          // ==================================================
          // NOTIFICATIONS
          // ==================================================

          IconButton(

            tooltip:
            "Notifications",

            icon:
            const Icon(
              Icons.notifications_none,
            ),

            onPressed:
            _openNotifications,
          ),


          // ==================================================
          // LOGOUT
          // ==================================================

          IconButton(

            tooltip:
            "Logout",

            icon:
            const Icon(
              Icons.logout,
            ),

            onPressed:
            _logout,
          ),

          const SizedBox(
            width: 6,
          ),
        ],
      ),


      // ======================================================
      // BODY
      // ======================================================

      body:
      _buildSelectedPage(
        hospitalName,
      ),


      // ======================================================
      // BOTTOM NAVIGATION
      // ======================================================

      bottomNavigationBar:
      _buildBottomNavigationBar(),
    );
  }


  // ==========================================================
  // SELECTED PAGE
  // ==========================================================

  Widget _buildSelectedPage(
      String hospitalName,
      ) {

    switch (_selectedIndex) {

      case 0:

        return _buildHomePage(
          hospitalName,
        );


      case 1:

        return const
        HospitalBloodRequestsScreen();


      case 2:

        return const
        HospitalMapScreen();


      case 3:

        return ChangeNotifierProvider<
            HospitalStatisticsProvider>(

          create: (_) =>
              HospitalStatisticsProvider(),

          child:
          const HospitalStatisticsScreen(),
        );


      default:

        return _buildHomePage(
          hospitalName,
        );
    }
  }


  // ==========================================================
  // BOTTOM NAVIGATION BAR
  // ==========================================================

  Widget _buildBottomNavigationBar() {

    return BottomNavigationBar(

      currentIndex:
      _selectedIndex,

      onTap:
      _onNavigationItemSelected,

      type:
      BottomNavigationBarType.fixed,

      selectedItemColor:
      primaryRed,

      unselectedItemColor:
      Colors.grey.shade600,

      selectedFontSize:
      12,

      unselectedFontSize:
      12,

      items: const [

        BottomNavigationBarItem(

          icon:
          Icon(
            Icons.home_outlined,
          ),

          activeIcon:
          Icon(
            Icons.home,
          ),

          label:
          "Home",
        ),


        BottomNavigationBarItem(

          icon:
          Icon(
            Icons.bloodtype_outlined,
          ),

          activeIcon:
          Icon(
            Icons.bloodtype,
          ),

          label:
          "My Requests",
        ),


        BottomNavigationBarItem(

          icon:
          Icon(
            Icons.map_outlined,
          ),

          activeIcon:
          Icon(
            Icons.map,
          ),

          label:
          "Donor Map",
        ),


        BottomNavigationBarItem(

          icon:
          Icon(
            Icons.bar_chart_outlined,
          ),

          activeIcon:
          Icon(
            Icons.bar_chart,
          ),

          label:
          "Statistics",
        ),
      ],
    );
  }


  // ==========================================================
  // HOME PAGE
  // ==========================================================

  Widget _buildHomePage(
      String hospitalName,
      ) {

    final HospitalDashboardProvider provider =
    context.watch<
        HospitalDashboardProvider>();

    final dashboard =
        provider.dashboard;


    return RefreshIndicator(

      onRefresh: () async {

        await provider.loadDashboard();
      },

      child:
      SingleChildScrollView(

        physics:
        const AlwaysScrollableScrollPhysics(),

        padding:
        const EdgeInsets.all(16),

        child:
        Column(

          children: [

            // =================================================
            // HOSPITAL HEADER
            // =================================================

            Card(

              elevation:
              3,

              shape:
              RoundedRectangleBorder(
                borderRadius:
                BorderRadius.circular(18),
              ),

              child:
              Padding(

                padding:
                const EdgeInsets.all(20),

                child:
                Row(

                  children: [

                    const CircleAvatar(

                      radius:
                      32,

                      backgroundColor:
                      softRed,

                      child:
                      Icon(
                        Icons.local_hospital,

                        color:
                        primaryRed,

                        size:
                        32,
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

                          Text(

                            "Welcome",

                            style:
                            TextStyle(
                              color:
                              Colors.grey.shade600,

                              fontSize:
                              15,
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
                              Colors.black87,

                              fontSize:
                              20,

                              fontWeight:
                              FontWeight.bold,
                            ),
                          ),


                          const SizedBox(
                            height: 8,
                          ),


                          Container(

                            padding:
                            const EdgeInsets
                                .symmetric(
                              horizontal: 10,
                              vertical: 5,
                            ),

                            decoration:
                            BoxDecoration(
                              color:
                              Colors.green.shade50,

                              borderRadius:
                              BorderRadius.circular(20),
                            ),

                            child:
                            Text(

                              "Connected",

                              style:
                              TextStyle(
                                color:
                                Colors.green.shade700,

                                fontSize:
                                12,

                                fontWeight:
                                FontWeight.bold,
                              ),
                            ),
                          ),
                        ],
                      ),
                    ),
                  ],
                ),
              ),
            ),


            const SizedBox(
              height: 20,
            ),


            // =================================================
            // DASHBOARD STATISTICS
            // =================================================

            GridView(

              shrinkWrap:
              true,

              physics:
              const NeverScrollableScrollPhysics(),

              gridDelegate:
              const SliverGridDelegateWithFixedCrossAxisCount(

                crossAxisCount:
                2,

                crossAxisSpacing:
                12,

                mainAxisSpacing:
                12,

                mainAxisExtent:
                155,
              ),

              children: [

                _dashboardCard(

                  icon:
                  Icons.bloodtype,

                  title:
                  "Blood Requests",

                  value:
                  dashboard == null
                      ? "--"
                      : dashboard
                      .totalBloodRequests
                      .toString(),

                  color:
                  Colors.red,
                ),


                _dashboardCard(

                  icon:
                  Icons.handshake,

                  title:
                  "Successful Matches",

                  value:
                  dashboard == null
                      ? "--"
                      : dashboard
                      .successfulMatches
                      .toString(),

                  color:
                  Colors.green,
                ),


                _dashboardCard(

                  icon:
                  Icons.verified,

                  title:
                  "Hospital Status",

                  value:
                  dashboard == null
                      ? "--"
                      : dashboard
                      .hospitalStatus,

                  color:
                  Colors.orange,
                ),


                _dashboardCard(

                  icon:
                  Icons.psychology,

                  title:
                  "AI Priority",

                  value:
                  dashboard == null
                      ? "--"
                      : dashboard
                      .aiPriorityScore
                      .toStringAsFixed(1),

                  color:
                  Colors.purple,
                ),
              ],
            ),


            const SizedBox(
              height: 20,
            ),


            _buildQuickActions(),


            const SizedBox(
              height: 20,
            ),
          ],
        ),
      ),
    );
  }


  // ==========================================================
  // QUICK ACTIONS
  // ==========================================================

  Widget _buildQuickActions() {

    return Card(

      elevation:
      3,

      shape:
      RoundedRectangleBorder(
        borderRadius:
        BorderRadius.circular(18),
      ),

      child:
      Padding(

        padding:
        const EdgeInsets.symmetric(
          horizontal: 20,
          vertical: 16,
        ),

        child:
        Column(

          children: [

            const Align(

              alignment:
              Alignment.centerLeft,

              child:
              Text(

                "Quick Actions",

                style:
                TextStyle(
                  color:
                  Colors.grey,

                  fontWeight:
                  FontWeight.bold,

                  fontSize:
                  20,
                ),
              ),
            ),


            const SizedBox(
              height: 10,
            ),


            ListTile(

              contentPadding:
              EdgeInsets.zero,

              leading:
              const Icon(
                Icons.person,

                color:
                primaryRed,

                size:
                28,
              ),

              title:
              const Text(
                "Hospital Profile",

                style:
                TextStyle(
                  fontSize:
                  17,
                ),
              ),

              subtitle:
              const Text(
                "View hospital information",
              ),

              trailing:
              const Icon(
                Icons.arrow_forward_ios,

                size:
                20,
              ),

              onTap: () {

                Navigator.push(
                  context,

                  MaterialPageRoute(
                    builder: (_) =>
                    const HospitalProfileScreen(),
                  ),
                );
              },
            ),


            const Divider(),


            ListTile(

              contentPadding:
              EdgeInsets.zero,

              leading:
              const Icon(
                Icons.edit,

                color:
                primaryRed,

                size:
                28,
              ),

              title:
              const Text(
                "Edit Profile",

                style:
                TextStyle(
                  fontSize:
                  17,
                ),
              ),

              subtitle:
              const Text(
                "Update hospital information",
              ),

              trailing:
              const Icon(
                Icons.arrow_forward_ios,

                size:
                20,
              ),

              onTap: () {

                Navigator.push(
                  context,

                  MaterialPageRoute(
                    builder: (_) =>
                        ChangeNotifierProvider<
                            HospitalProfileProvider>(

                          create: (_) =>
                              HospitalProfileProvider(),

                          child:
                          const EditHospitalProfileScreen(),
                        ),
                  ),
                );
              },
            ),
          ],
        ),
      ),
    );
  }


  // ==========================================================
  // DASHBOARD CARD
  // ==========================================================

  static Widget _dashboardCard({

    required IconData icon,

    required String title,

    required String value,

    required Color color,

  }) {

    return Card(

      elevation:
      3,

      margin:
      EdgeInsets.zero,

      shape:
      RoundedRectangleBorder(
        borderRadius:
        BorderRadius.circular(18),
      ),

      child:
      Padding(

        padding:
        const EdgeInsets.symmetric(
          horizontal: 12,
          vertical: 12,
        ),

        child:
        Column(

          mainAxisAlignment:
          MainAxisAlignment.center,

          children: [

            Icon(

              icon,

              color:
              color,

              size:
              34,
            ),


            const SizedBox(
              height: 8,
            ),


            Text(

              value,

              maxLines:
              1,

              overflow:
              TextOverflow.ellipsis,

              style:
              const TextStyle(
                fontSize:
                22,

                fontWeight:
                FontWeight.bold,

                color:
                Colors.grey,
              ),
            ),


            const SizedBox(
              height: 5,
            ),


            Flexible(

              child:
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
                  14,

                  color:
                  Colors.grey,
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}