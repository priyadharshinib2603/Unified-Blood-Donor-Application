import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

import '../models/admin_dashboard_model.dart';
import '../presentation/providers/admin_dashboard_provider.dart';

import 'admin_blood_bank_management_screen.dart';
import 'admin_blood_request_management_screen.dart';
import 'admin_donor_management_screen.dart';
import 'admin_hospital_management_screen.dart';

import '../../../features/auth/providers/auth_provider.dart';
import '../../../features/auth/screens/login_screen.dart';


// ==========================================================
// ADMIN DASHBOARD SCREEN
// ==========================================================

class AdminDashboardScreen extends StatelessWidget {
  const AdminDashboardScreen({
    super.key,
  });

  @override
  Widget build(BuildContext context) {
    return ChangeNotifierProvider(
      create: (_) =>
      AdminDashboardProvider()..loadDashboard(),

      child: const _AdminDashboardView(),
    );
  }
}


// ==========================================================
// ADMIN DASHBOARD VIEW
// ==========================================================

class _AdminDashboardView extends StatefulWidget {
  const _AdminDashboardView();

  @override
  State<_AdminDashboardView> createState() =>
      _AdminDashboardViewState();
}


// ==========================================================
// STATE
// ==========================================================

class _AdminDashboardViewState
    extends State<_AdminDashboardView> {

  // ==========================================================
  // COLORS
  // ==========================================================

  static const Color primaryRed =
  Color(0xffC62828);

  static const Color darkRed =
  Color(0xff8E0000);

  static const Color backgroundColor =
  Color(0xffF7F8FA);

  static const Color cardColor =
      Colors.white;


  // ==========================================================
  // SCROLL CONTROLLER
  // ==========================================================

  final ScrollController _scrollController =
  ScrollController();


  // ==========================================================
  // SECTION KEYS
  // ==========================================================

  final GlobalKey _overviewKey =
  GlobalKey();

  final GlobalKey _donorKey =
  GlobalKey();

  final GlobalKey _hospitalKey =
  GlobalKey();

  final GlobalKey _bloodBankKey =
  GlobalKey();


  // ==========================================================
  // DISPOSE
  // ==========================================================

  @override
  void dispose() {
    _scrollController.dispose();
    super.dispose();
  }


  // ==========================================================
  // SCROLL TO SECTION
  // ==========================================================

  Future<void> _scrollToSection(
      GlobalKey key,
      ) async {
    final context = key.currentContext;

    if (context == null) {
      return;
    }

    await Scrollable.ensureVisible(
      context,
      duration:
      const Duration(milliseconds: 500),
      curve:
      Curves.easeInOut,
      alignment: 0.05,
    );
  }


  // ==========================================================
  // OPEN BLOOD REQUEST MANAGEMENT
  // ==========================================================

  void _openBloodRequestManagement() {
    Navigator.of(context).push(
      MaterialPageRoute(
        builder: (_) =>
        const AdminBloodRequestManagementScreen(),
      ),
    );
  }


  // ==========================================================
  // LOGOUT
  // ==========================================================

  Future<void> _logout() async {
    final bool? shouldLogout =
    await showDialog<bool>(
      context: context,

      builder: (
          BuildContext dialogContext,
          ) {
        return AlertDialog(
          shape:
          RoundedRectangleBorder(
            borderRadius:
            BorderRadius.circular(20),
          ),

          title: const Row(
            children: [
              CircleAvatar(
                radius: 20,
                backgroundColor:
                Color(0xffFDECEC),

                child: Icon(
                  Icons.logout_rounded,
                  color: primaryRed,
                ),
              ),

              SizedBox(width: 12),

              Text(
                "Logout",
                style: TextStyle(
                  fontWeight:
                  FontWeight.bold,
                ),
              ),
            ],
          ),

          content: const Text(
            "Are you sure you want to logout from the admin account?",
            style: TextStyle(
              fontSize: 15,
            ),
          ),

          actionsPadding:
          const EdgeInsets.fromLTRB(
            16,
            0,
            16,
            16,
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
                  fontWeight:
                  FontWeight.w600,
                ),
              ),
            ),

            ElevatedButton.icon(
              onPressed: () {
                Navigator.of(
                  dialogContext,
                ).pop(true);
              },

              icon: const Icon(
                Icons.logout_rounded,
                size: 18,
              ),

              label: const Text(
                "Logout",
              ),

              style:
              ElevatedButton.styleFrom(
                backgroundColor:
                primaryRed,

                foregroundColor:
                Colors.white,

                elevation: 0,

                shape:
                RoundedRectangleBorder(
                  borderRadius:
                  BorderRadius.circular(10),
                ),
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
    // LOGOUT FROM AUTH PROVIDER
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
          (Route<dynamic> route) => false,
    );
  }


  // ==========================================================
  // BUILD
  // ==========================================================

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor:
      backgroundColor,


      // ========================================================
      // APP BAR
      // ========================================================

      appBar: AppBar(
        elevation: 0,

        backgroundColor:
        primaryRed,

        foregroundColor:
        Colors.white,

        centerTitle: false,

        titleSpacing: 20,

        title: const Column(
          crossAxisAlignment:
          CrossAxisAlignment.start,

          children: [
            Text(
              "Admin Dashboard",

              style: TextStyle(
                fontSize: 20,
                fontWeight:
                FontWeight.bold,
              ),
            ),

            SizedBox(height: 2),

            Text(
              "Smart Blood Donor System",

              style: TextStyle(
                fontSize: 11,
                fontWeight:
                FontWeight.w400,
              ),
            ),
          ],
        ),

        actions: [
          // ==================================================
          // REFRESH
          // ==================================================

          IconButton(
            tooltip:
            "Refresh Dashboard",

            icon: const Icon(
              Icons.refresh_rounded,
            ),

            onPressed: () {
              context
                  .read<AdminDashboardProvider>()
                  .loadDashboard();
            },
          ),


          // ==================================================
          // LOGOUT
          // ==================================================

          IconButton(
            tooltip:
            "Logout",

            icon: const Icon(
              Icons.logout_rounded,
            ),

            onPressed:
            _logout,
          ),

          const SizedBox(
            width: 8,
          ),
        ],
      ),


      // ========================================================
      // BODY
      // ========================================================

      body:
      Consumer<AdminDashboardProvider>(
        builder: (
            context,
            provider,
            child,
            ) {

          // ====================================================
          // LOADING
          // ====================================================

          if (provider.isLoading &&
              provider.dashboard == null) {
            return const Center(
              child:
              CircularProgressIndicator(
                color:
                primaryRed,
              ),
            );
          }


          // ====================================================
          // ERROR
          // ====================================================

          if (provider.errorMessage != null &&
              provider.dashboard == null) {
            return Center(
              child:
              Padding(
                padding:
                const EdgeInsets.all(24),

                child:
                Column(
                  mainAxisAlignment:
                  MainAxisAlignment.center,

                  children: [
                    Container(
                      padding:
                      const EdgeInsets.all(20),

                      decoration:
                      const BoxDecoration(
                        color:
                        Color(0xffFDECEC),
                        shape:
                        BoxShape.circle,
                      ),

                      child:
                      const Icon(
                        Icons.error_outline_rounded,
                        size: 50,
                        color:
                        primaryRed,
                      ),
                    ),

                    const SizedBox(
                      height: 18,
                    ),

                    const Text(
                      "Unable to load dashboard",

                      style: TextStyle(
                        fontSize: 18,
                        fontWeight:
                        FontWeight.bold,
                      ),
                    ),

                    const SizedBox(
                      height: 8,
                    ),

                    Text(
                      provider.errorMessage!,

                      textAlign:
                      TextAlign.center,

                      style: TextStyle(
                        fontSize: 14,
                        color:
                        Colors.grey.shade600,
                      ),
                    ),

                    const SizedBox(
                      height: 22,
                    ),

                    ElevatedButton.icon(
                      onPressed: () {
                        provider
                            .loadDashboard();
                      },

                      icon: const Icon(
                        Icons.refresh_rounded,
                      ),

                      label: const Text(
                        "Retry",
                      ),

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
                    ),
                  ],
                ),
              ),
            );
          }


          // ====================================================
          // DASHBOARD DATA
          // ====================================================

          final AdminDashboardModel? dashboard =
              provider.dashboard;


          if (dashboard == null) {
            return const Center(
              child: Text(
                "No dashboard data available",
              ),
            );
          }


          // ====================================================
          // DASHBOARD CONTENT
          // ====================================================

          return RefreshIndicator(
            color:
            primaryRed,

            onRefresh:
            provider.loadDashboard,

            child:
            SingleChildScrollView(
              controller:
              _scrollController,

              physics:
              const AlwaysScrollableScrollPhysics(),

              padding:
              const EdgeInsets.fromLTRB(
                16,
                18,
                16,
                110,
              ),

              child:
              Column(
                crossAxisAlignment:
                CrossAxisAlignment.start,

                children: [

                  // ==================================================
                  // WELCOME / OVERVIEW HEADER
                  // ==================================================

                  Container(
                    key: _overviewKey,

                    width:
                    double.infinity,

                    padding:
                    const EdgeInsets.all(20),

                    decoration:
                    BoxDecoration(
                      gradient:
                      const LinearGradient(
                        begin:
                        Alignment.topLeft,

                        end:
                        Alignment.bottomRight,

                        colors: [
                          Color(0xffC62828),
                          Color(0xff8E0000),
                        ],
                      ),

                      borderRadius:
                      BorderRadius.circular(
                        20,
                      ),

                      boxShadow: [
                        BoxShadow(
                          blurRadius: 18,
                          offset:
                          const Offset(0, 8),

                          color:
                          Colors.black
                              .withOpacity(
                            0.12,
                          ),
                        ),
                      ],
                    ),

                    child:
                    Row(
                      children: [
                        Container(
                          height: 58,
                          width: 58,

                          decoration:
                          BoxDecoration(
                            color: Colors.white
                                .withOpacity(
                              0.18,
                            ),

                            borderRadius:
                            BorderRadius.circular(
                              16,
                            ),
                          ),

                          child:
                          const Icon(
                            Icons
                                .admin_panel_settings_rounded,

                            size: 32,

                            color:
                            Colors.white,
                          ),
                        ),

                        const SizedBox(
                          width: 16,
                        ),

                        const Expanded(
                          child:
                          Column(
                            crossAxisAlignment:
                            CrossAxisAlignment
                                .start,

                            children: [
                              Text(
                                "Welcome, Admin",

                                style:
                                TextStyle(
                                  color:
                                  Colors.white,

                                  fontSize: 21,

                                  fontWeight:
                                  FontWeight.bold,
                                ),
                              ),

                              SizedBox(height: 5),

                              Text(
                                "Monitor and manage the Smart Blood Donor platform",

                                style:
                                TextStyle(
                                  color:
                                  Colors.white70,

                                  fontSize: 12.5,
                                ),
                              ),
                            ],
                          ),
                        ),
                      ],
                    ),
                  ),


                  const SizedBox(
                    height: 28,
                  ),


                  // ==================================================
                  // OVERVIEW
                  // ==================================================

                  _buildSectionTitle(
                    title:
                    "Overview",

                    subtitle:
                    "Donor availability at a glance",

                    icon:
                    Icons.dashboard_rounded,
                  ),

                  const SizedBox(
                    height: 14,
                  ),

                  GridView.count(
                    crossAxisCount: 2,

                    crossAxisSpacing: 12,

                    mainAxisSpacing: 12,

                    childAspectRatio:
                    1.18,

                    shrinkWrap: true,

                    physics:
                    const NeverScrollableScrollPhysics(),

                    children: [
                      _StatCard(
                        title:
                        "Total Donors",

                        value:
                        dashboard.totalDonors,

                        icon:
                        Icons.people_alt_rounded,

                        iconColor:
                        const Color(
                          0xff1976D2,
                        ),

                        iconBackground:
                        const Color(
                          0xffE3F2FD,
                        ),
                      ),

                      _StatCard(
                        title:
                        "Active Donors",

                        value:
                        dashboard.activeDonors,

                        icon:
                        Icons
                            .volunteer_activism_rounded,

                        iconColor:
                        const Color(
                          0xff2E7D32,
                        ),

                        iconBackground:
                        const Color(
                          0xffE8F5E9,
                        ),
                      ),

                      _StatCard(
                        title:
                        "Eligible Donors",

                        value:
                        dashboard.eligibleDonors,

                        icon:
                        Icons.verified_rounded,

                        iconColor:
                        const Color(
                          0xff6A1B9A,
                        ),

                        iconBackground:
                        const Color(
                          0xffF3E5F5,
                        ),
                      ),

                      _StatCard(
                        title:
                        "Available Donors",

                        value:
                        dashboard.availableDonors,

                        icon:
                        Icons.bloodtype_rounded,

                        iconColor:
                        primaryRed,

                        iconBackground:
                        const Color(
                          0xffFDECEC,
                        ),
                      ),
                    ],
                  ),


                  const SizedBox(
                    height: 30,
                  ),


                  // ==================================================
                  // HOSPITAL STATISTICS
                  // ==================================================

                  Container(
                    key: _hospitalKey,

                    child:
                    _buildSectionTitle(
                      title:
                      "Hospital Statistics",

                      subtitle:
                      "Hospital registration and verification status",

                      icon:
                      Icons
                          .local_hospital_rounded,
                    ),
                  ),

                  const SizedBox(
                    height: 14,
                  ),

                  GridView.count(
                    crossAxisCount: 2,

                    crossAxisSpacing: 12,

                    mainAxisSpacing: 12,

                    childAspectRatio:
                    1.18,

                    shrinkWrap: true,

                    physics:
                    const NeverScrollableScrollPhysics(),

                    children: [
                      _StatCard(
                        title:
                        "Total Hospitals",

                        value:
                        dashboard.totalHospitals,

                        icon:
                        Icons
                            .local_hospital_rounded,

                        iconColor:
                        const Color(
                          0xff1976D2,
                        ),

                        iconBackground:
                        const Color(
                          0xffE3F2FD,
                        ),
                      ),

                      _StatCard(
                        title:
                        "Active Hospitals",

                        value:
                        dashboard.activeHospitals,

                        icon:
                        Icons.domain_rounded,

                        iconColor:
                        const Color(
                          0xff00897B,
                        ),

                        iconBackground:
                        const Color(
                          0xffE0F2F1,
                        ),
                      ),

                      _StatCard(
                        title:
                        "Pending Verifications",

                        value:
                        dashboard
                            .pendingHospitalVerifications,

                        icon:
                        Icons
                            .pending_actions_rounded,

                        iconColor:
                        const Color(
                          0xffEF6C00,
                        ),

                        iconBackground:
                        const Color(
                          0xfffff3e0,
                        ),
                      ),
                    ],
                  ),


                  const SizedBox(
                    height: 30,
                  ),


                  // ==================================================
                  // BLOOD BANK STATISTICS
                  // ==================================================

                  Container(
                    key: _bloodBankKey,

                    child:
                    _buildSectionTitle(
                      title:
                      "Blood Bank Statistics",

                      subtitle:
                      "Blood bank registration and verification overview",

                      icon:
                      Icons.bloodtype_rounded,
                    ),
                  ),

                  const SizedBox(
                    height: 14,
                  ),

                  GridView.count(
                    crossAxisCount: 2,

                    crossAxisSpacing: 12,

                    mainAxisSpacing: 12,

                    childAspectRatio:
                    1.18,

                    shrinkWrap: true,

                    physics:
                    const NeverScrollableScrollPhysics(),

                    children: [
                      _StatCard(
                        title:
                        "Total Blood Banks",

                        value:
                        dashboard
                            .totalBloodBanks,

                        icon:
                        Icons.warehouse_rounded,

                        iconColor:
                        const Color(
                          0xff7B1FA2,
                        ),

                        iconBackground:
                        const Color(
                          0xffF3E5F5,
                        ),
                      ),

                      _StatCard(
                        title:
                        "Active Blood Banks",

                        value:
                        dashboard
                            .activeBloodBanks,

                        icon:
                        Icons.business_rounded,

                        iconColor:
                        const Color(
                          0xff00897B,
                        ),

                        iconBackground:
                        const Color(
                          0xffE0F2F1,
                        ),
                      ),

                      _StatCard(
                        title:
                        "Pending Verifications",

                        value:
                        dashboard
                            .pendingBloodBankVerifications,

                        icon:
                        Icons.pending_rounded,

                        iconColor:
                        const Color(
                          0xffEF6C00,
                        ),

                        iconBackground:
                        const Color(
                          0xfffff3e0,
                        ),
                      ),
                    ],
                  ),


                  const SizedBox(
                    height: 30,
                  ),


                  // ==================================================
                  // BLOOD REQUEST STATISTICS
                  // ==================================================

                  _buildSectionTitle(
                    title:
                    "Blood Requests",

                    subtitle:
                    "Monitor incoming and emergency blood requests",

                    icon:
                    Icons.bloodtype_rounded,
                  ),

                  const SizedBox(
                    height: 14,
                  ),

                  GridView.count(
                    crossAxisCount: 2,

                    crossAxisSpacing: 12,

                    mainAxisSpacing: 12,

                    childAspectRatio:
                    1.18,

                    shrinkWrap: true,

                    physics:
                    const NeverScrollableScrollPhysics(),

                    children: [

                      // ==========================================
                      // TOTAL REQUESTS
                      // ==========================================

                      _StatCard(
                        title:
                        "Total Requests",

                        value:
                        dashboard
                            .totalBloodRequests,

                        icon:
                        Icons.bloodtype_rounded,

                        iconColor:
                        primaryRed,

                        iconBackground:
                        const Color(
                          0xffFDECEC,
                        ),

                        onTap:
                        _openBloodRequestManagement,
                      ),


                      // ==========================================
                      // ACTIVE REQUESTS
                      // ==========================================

                      _StatCard(
                        title:
                        "Active Requests",

                        value:
                        dashboard
                            .activeBloodRequests,

                        icon:
                        Icons
                            .pending_actions_rounded,

                        iconColor:
                        const Color(
                          0xff1976D2,
                        ),

                        iconBackground:
                        const Color(
                          0xffE3F2FD,
                        ),

                        onTap:
                        _openBloodRequestManagement,
                      ),


                      // ==========================================
                      // PENDING REQUESTS
                      // ==========================================

                      _StatCard(
                        title:
                        "Pending Requests",

                        value:
                        dashboard
                            .pendingBloodRequests,

                        icon:
                        Icons
                            .hourglass_top_rounded,

                        iconColor:
                        const Color(
                          0xffEF6C00,
                        ),

                        iconBackground:
                        const Color(
                          0xfffff3e0,
                        ),

                        onTap:
                        _openBloodRequestManagement,
                      ),


                      // ==========================================
                      // EMERGENCY REQUESTS
                      // ==========================================

                      _StatCard(
                        title:
                        "Emergency Requests",

                        value:
                        dashboard
                            .emergencyBloodRequests,

                        icon:
                        Icons.emergency_rounded,

                        iconColor:
                        const Color(
                          0xffD32F2F,
                        ),

                        iconBackground:
                        const Color(
                          0xffffebee,
                        ),

                        onTap:
                        _openBloodRequestManagement,
                      ),
                    ],
                  ),


                  const SizedBox(
                    height: 30,
                  ),


                  // ==================================================
                  // AI STATISTICS
                  // ==================================================

                  _buildSectionTitle(
                    title:
                    "AI Statistics",

                    subtitle:
                    "AI-powered blood request processing overview",

                    icon:
                    Icons.psychology_rounded,
                  ),

                  const SizedBox(
                    height: 14,
                  ),

                  GridView.count(
                    crossAxisCount: 2,

                    crossAxisSpacing: 12,

                    mainAxisSpacing: 12,

                    childAspectRatio:
                    1.18,

                    shrinkWrap: true,

                    physics:
                    const NeverScrollableScrollPhysics(),

                    children: [
                      _StatCard(
                        title:
                        "AI Processed",

                        value:
                        dashboard
                            .aiProcessedRequests,

                        icon:
                        Icons.psychology_rounded,

                        iconColor:
                        const Color(
                          0xff6A1B9A,
                        ),

                        iconBackground:
                        const Color(
                          0xffF3E5F5,
                        ),
                      ),

                      _StatCard(
                        title:
                        "AI Unprocessed",

                        value:
                        dashboard
                            .aiUnprocessedRequests,

                        icon:
                        Icons
                            .psychology_outlined,

                        iconColor:
                        const Color(
                          0xff546E7A,
                        ),

                        iconBackground:
                        const Color(
                          0xffECEFF1,
                        ),
                      ),
                    ],
                  ),


                  const SizedBox(
                    height: 30,
                  ),


                  // ==================================================
                  // SYSTEM SUMMARY
                  // ==================================================

                  _buildSectionTitle(
                    title:
                    "System Summary",

                    subtitle:
                    "Overall registered users in the platform",

                    icon:
                    Icons.analytics_rounded,
                  ),

                  const SizedBox(
                    height: 14,
                  ),

                  _StatCard(
                    title:
                    "Registered Users",

                    value:
                    dashboard
                        .totalRegisteredUsers,

                    icon:
                    Icons
                        .manage_accounts_rounded,

                    iconColor:
                    const Color(
                      0xff1976D2,
                    ),

                    iconBackground:
                    const Color(
                      0xffE3F2FD,
                    ),

                    fullWidth:
                    true,
                  ),

                  const SizedBox(
                    height: 24,
                  ),


                  // ==================================================
                  // FOOTER INFORMATION
                  // ==================================================

                  Center(
                    child:
                    Column(
                      children: [
                        Container(
                          height: 42,
                          width: 42,

                          decoration:
                          BoxDecoration(
                            color:
                            const Color(
                              0xffFDECEC,
                            ),

                            borderRadius:
                            BorderRadius.circular(
                              12,
                            ),
                          ),

                          child:
                          const Icon(
                            Icons.favorite_rounded,

                            color:
                            primaryRed,

                            size: 22,
                          ),
                        ),

                        const SizedBox(
                          height: 10,
                        ),

                        const Text(
                          "Smart Blood Donor",

                          style: TextStyle(
                            fontWeight:
                            FontWeight.bold,

                            fontSize: 14,
                          ),
                        ),

                        const SizedBox(
                          height: 4,
                        ),

                        Text(
                          "Admin Management System",

                          style: TextStyle(
                            color:
                            Colors.grey.shade600,

                            fontSize: 11,
                          ),
                        ),

                        const SizedBox(
                          height: 6,
                        ),

                        Text(
                          "Helping connect blood donors with those in need",

                          textAlign:
                          TextAlign.center,

                          style: TextStyle(
                            color:
                            Colors.grey.shade500,

                            fontSize: 10,
                          ),
                        ),
                      ],
                    ),
                  ),
                ],
              ),
            ),
          );
        },
      ),


      // ========================================================
      // ADMIN FOOTER / BOTTOM NAVIGATION
      // ========================================================

      bottomNavigationBar:
      _AdminBottomNavigationBar(
        onHomeTap: () {
          _scrollToSection(
            _overviewKey,
          );
        },

        onDonorsTap: () {
          Navigator.of(context).push(
            MaterialPageRoute(
              builder: (_) =>
              const AdminDonorManagementScreen(),
            ),
          );
        },

        onHospitalsTap: () {
          Navigator.of(context).push(
            MaterialPageRoute(
              builder: (_) =>
              const AdminHospitalManagementScreen(),
            ),
          );
        },

        onBloodBanksTap: () {
          Navigator.of(context).push(
            MaterialPageRoute(
              builder: (_) =>
              const AdminBloodBankManagementScreen(),
            ),
          );
        },
      ),
    );
  }


  // ==========================================================
  // SECTION TITLE
  // ==========================================================

  Widget _buildSectionTitle({
    required String title,
    required String subtitle,
    required IconData icon,
  }) {
    return Row(
      crossAxisAlignment:
      CrossAxisAlignment.center,

      children: [
        Container(
          height: 42,
          width: 42,

          decoration:
          BoxDecoration(
            color:
            const Color(0xffFDECEC),

            borderRadius:
            BorderRadius.circular(12),
          ),

          child:
          Icon(
            icon,

            color:
            primaryRed,

            size: 22,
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
                title,

                style:
                const TextStyle(
                  fontSize: 19,
                  fontWeight:
                  FontWeight.bold,
                ),
              ),

              const SizedBox(
                height: 3,
              ),

              Text(
                subtitle,

                style:
                TextStyle(
                  fontSize: 11.5,
                  color:
                  Colors.grey.shade600,
                ),
              ),
            ],
          ),
        ),
      ],
    );
  }
}


// ==========================================================
// ADMIN FOOTER
// ==========================================================

class _AdminBottomNavigationBar
    extends StatelessWidget {

  final VoidCallback onHomeTap;

  final VoidCallback onDonorsTap;

  final VoidCallback onHospitalsTap;

  final VoidCallback onBloodBanksTap;


  const _AdminBottomNavigationBar({
    required this.onHomeTap,
    required this.onDonorsTap,
    required this.onHospitalsTap,
    required this.onBloodBanksTap,
  });


  @override
  Widget build(BuildContext context) {
    return BottomNavigationBar(
      currentIndex:
      0,

      type:
      BottomNavigationBarType.fixed,

      selectedItemColor:
      const Color(0xffC62828),

      unselectedItemColor:
      Colors.grey.shade600,

      backgroundColor:
      Colors.white,

      elevation:
      12,

      selectedFontSize:
      11,

      unselectedFontSize:
      10,

      onTap: (index) {
        switch (index) {

        // ==================================================
        // HOME
        // ==================================================

          case 0:
            onHomeTap();
            break;


        // ==================================================
        // DONORS
        // ==================================================

          case 1:
            onDonorsTap();
            break;


        // ==================================================
        // HOSPITALS
        // ==================================================

          case 2:
            onHospitalsTap();
            break;


        // ==================================================
        // BLOOD BANKS
        // ==================================================

          case 3:
            onBloodBanksTap();
            break;
        }
      },

      items: const [
        BottomNavigationBarItem(
          icon:
          Icon(
            Icons.dashboard_outlined,
          ),

          activeIcon:
          Icon(
            Icons.dashboard_rounded,
          ),

          label:
          "Home",
        ),

        BottomNavigationBarItem(
          icon:
          Icon(
            Icons.people_outline_rounded,
          ),

          activeIcon:
          Icon(
            Icons.people_rounded,
          ),

          label:
          "Donors",
        ),

        BottomNavigationBarItem(
          icon:
          Icon(
            Icons.local_hospital_outlined,
          ),

          activeIcon:
          Icon(
            Icons.local_hospital_rounded,
          ),

          label:
          "Hospitals",
        ),

        BottomNavigationBarItem(
          icon:
          Icon(
            Icons.bloodtype_outlined,
          ),

          activeIcon:
          Icon(
            Icons.bloodtype_rounded,
          ),

          label:
          "Blood Banks",
        ),
      ],
    );
  }
}


// ==========================================================
// STAT CARD
// ==========================================================

class _StatCard extends StatelessWidget {

  final String title;

  final num? value;

  final IconData icon;

  final Color iconColor;

  final Color iconBackground;

  final bool fullWidth;

  final VoidCallback? onTap;


  const _StatCard({
    required this.title,

    required this.value,

    required this.icon,

    required this.iconColor,

    required this.iconBackground,

    this.fullWidth = false,

    this.onTap,
  });


  @override
  Widget build(BuildContext context) {
    return Card(
      elevation:
      0,
      color:
      Colors.white,

      margin:
      EdgeInsets.zero,

      shape:
      RoundedRectangleBorder(
        borderRadius:
        BorderRadius.circular(18),

        side:
        BorderSide(
          color:
          Colors.grey.shade200,

          width:
          1,
        ),
      ),

      child:
      InkWell(
        onTap:
        onTap,

        borderRadius:
        BorderRadius.circular(18),

        child:
        Padding(
          padding:
          const EdgeInsets.all(16),

          child:
          Column(
            crossAxisAlignment:
            CrossAxisAlignment.start,

            mainAxisAlignment:
            MainAxisAlignment.spaceBetween,

            children: [

              // ==================================================
              // ICON
              // ==================================================

              Container(
                height: 44,
                width: 44,

                decoration:
                BoxDecoration(
                  color:
                  iconBackground,

                  borderRadius:
                  BorderRadius.circular(
                    13,
                  ),
                ),

                child:
                Icon(
                  icon,

                  color:
                  iconColor,

                  size: 23,
                ),
              ),


              // ==================================================
              // VALUE
              // ==================================================

              Text(
                value?.toString() ??
                    "0",

                style:
                const TextStyle(
                  fontSize: 25,

                  fontWeight:
                  FontWeight.w800,

                  letterSpacing:
                  -0.5,
                ),
              ),


              // ==================================================
              // TITLE
              // ==================================================

              Text(
                title,

                maxLines:
                2,

                overflow:
                TextOverflow.ellipsis,

                style:
                TextStyle(
                  fontSize:
                  11.5,

                  fontWeight:
                  FontWeight.w600,

                  color:
                  Colors.grey.shade600,
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}