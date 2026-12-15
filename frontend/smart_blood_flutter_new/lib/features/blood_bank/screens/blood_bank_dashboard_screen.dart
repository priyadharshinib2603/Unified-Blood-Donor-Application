import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

import '../../../core/storage/secure_storage_service.dart';
import '../../../features/auth/providers/auth_provider.dart';
import '../../../features/auth/screens/login_screen.dart';

import '../models/inventory_statistics_model.dart';
import '../services/blood_bank_api_service.dart';
import '../services/inventory_api_service.dart';

import '../providers/blood_bank_notification_provider.dart';

import 'hospital_requests_screen.dart';
import 'inventory_records_screen.dart';
import 'edit_inventory_screen.dart';

class BloodBankDashboardScreen extends StatefulWidget {
  const BloodBankDashboardScreen({
    super.key,
  });

  @override
  State<BloodBankDashboardScreen> createState() =>
      _BloodBankDashboardScreenState();
}

class _BloodBankDashboardScreenState
    extends State<BloodBankDashboardScreen> {

  // ==========================================================
  // SERVICES
  // ==========================================================

  final BloodBankApiService _bloodBankApiService =
  BloodBankApiService();

  final InventoryApiService _inventoryApiService =
  InventoryApiService();

  // ==========================================================
  // STATE
  // ==========================================================

  InventoryStatisticsModel? _statistics;

  int? _bloodBankId;

  String? _bloodBankName;

  bool _isLoading = true;

  String? _errorMessage;

  int _selectedIndex = 0;

  // ==========================================================
  // INIT
  // ==========================================================

  @override
  void initState() {
    super.initState();

    _loadDashboard();
  }

  // ==========================================================
  // LOAD DASHBOARD
  // ==========================================================

  Future<void> _loadDashboard() async {

    if (mounted) {
      setState(() {
        _isLoading = true;
        _errorMessage = null;
      });
    }

    try {

      // ------------------------------------------------------
      // GET TOKEN
      // ------------------------------------------------------

      final token =
      await SecureStorageService.instance.getToken();

      if (token == null || token.isEmpty) {
        throw Exception(
          "Authentication token not found. Please login again.",
        );
      }

      // ------------------------------------------------------
      // GET BLOOD BANK PROFILE
      // ------------------------------------------------------

      final profile =
      await _bloodBankApiService
          .getMyBloodBankProfile(token);

      // ------------------------------------------------------
      // VALIDATE BLOOD BANK ID
      // ------------------------------------------------------

      final int? profileId = profile.id;

      if (profileId == null) {
        throw Exception(
          "Blood Bank ID was not found in the profile.",
        );
      }

      // ------------------------------------------------------
      // GET INVENTORY STATISTICS
      // ------------------------------------------------------

      final statistics =
      await _inventoryApiService
          .getInventoryStatistics(
        profileId,
        token,
      );

      // ------------------------------------------------------
      // LOAD NOTIFICATIONS
      //
      // ADDED NOTIFICATION LOGIC
      // ------------------------------------------------------

      if (mounted) {

        await context
            .read<BloodBankNotificationProvider>()
            .loadNotifications(
          profileId,
        );
      }

      if (!mounted) {
        return;
      }

      // ------------------------------------------------------
      // UPDATE STATE
      // ------------------------------------------------------

      setState(() {

        _bloodBankId = profileId;

        _bloodBankName =
            profile.bloodBankName;

        _statistics = statistics;

        _isLoading = false;

        _errorMessage = null;
      });

    } catch (e) {

      if (!mounted) {
        return;
      }

      setState(() {

        _isLoading = false;

        _errorMessage =
            _cleanErrorMessage(e);
      });
    }
  }

  // ==========================================================
  // ERROR
  // ==========================================================

  String _cleanErrorMessage(
      Object error,
      ) {

    final String message =
    error.toString().trim();

    if (message.startsWith(
      "Exception: ",
    )) {

      return message.substring(
        "Exception: ".length,
      );
    }

    if (message.isEmpty) {
      return "Something went wrong while loading dashboard.";
    }

    return message;
  }

  // ==========================================================
  // NAVIGATION
  // ==========================================================

  void _onNavigationItemSelected(
      int index,
      ) {

    setState(() {
      _selectedIndex = index;
    });
  }

  // ==========================================================
  // LOGOUT
  // ==========================================================

  Future<void> _logout() async {

    final bool? shouldLogout =
    await showDialog<bool>(
      context: context,
      builder: (dialogContext) {

        return AlertDialog(

          shape:
          RoundedRectangleBorder(
            borderRadius:
            BorderRadius.circular(18),
          ),

          title:
          const Row(
            children: [

              Icon(
                Icons.logout,
                color: Colors.red,
              ),

              SizedBox(width: 10),

              Text("Logout"),
            ],
          ),

          content:
          const Text(
            "Are you sure you want to logout?",
          ),

          actions: [

            TextButton(
              onPressed: () {

                Navigator.of(
                  dialogContext,
                ).pop(false);
              },

              child:
              const Text(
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
                Colors.red,
                foregroundColor:
                Colors.white,
              ),

              onPressed: () {

                Navigator.of(
                  dialogContext,
                ).pop(true);
              },

              child:
              const Text(
                "Logout",
              ),
            ),
          ],
        );
      },
    );

    if (shouldLogout != true) {
      return;
    }

    await context
        .read<AuthProvider>()
        .logout();

    if (!mounted) {
      return;
    }

    Navigator.of(context).pushAndRemoveUntil(
      MaterialPageRoute(
        builder: (_) =>
        const LoginScreen(),
      ),
          (route) => false,
    );
  }

  // ==========================================================
  // NOTIFICATION ICON
  // ==========================================================

  Widget _buildNotificationButton() {

    return Consumer<BloodBankNotificationProvider>(
      builder: (
          context,
          notificationProvider,
          child,
          ) {

        final int unreadCount =
            notificationProvider.unreadCount;

        return Stack(
          clipBehavior:
          Clip.none,

          children: [

            IconButton(
              tooltip:
              "Notifications",

              icon:
              const Icon(
                Icons.notifications_outlined,
              ),

              onPressed:
              _showNotificationsDialog,
            ),

            if (unreadCount > 0)

              Positioned(
                right: 4,
                top: 4,

                child: Container(

                  padding:
                  const EdgeInsets.symmetric(
                    horizontal: 5,
                    vertical: 2,
                  ),

                  constraints:
                  const BoxConstraints(
                    minWidth: 18,
                    minHeight: 18,
                  ),

                  decoration:
                  BoxDecoration(
                    color: Colors.red,
                    borderRadius:
                    BorderRadius.circular(10),
                    border:
                    Border.all(
                      color: Colors.white,
                      width: 1.5,
                    ),
                  ),

                  child: Text(

                    unreadCount > 99
                        ? "99+"
                        : unreadCount.toString(),

                    textAlign:
                    TextAlign.center,

                    style:
                    const TextStyle(
                      color: Colors.white,
                      fontSize: 9,
                      fontWeight:
                      FontWeight.bold,
                    ),
                  ),
                ),
              ),
          ],
        );
      },
    );
  }

  // ==========================================================
  // NOTIFICATION DIALOG
  // ==========================================================

  Future<void>
  _showNotificationsDialog() async {

    await showModalBottomSheet(
      context: context,

      isScrollControlled: true,

      shape:
      const RoundedRectangleBorder(
        borderRadius:
        BorderRadius.vertical(
          top: Radius.circular(22),
        ),
      ),

      builder: (sheetContext) {

        return Consumer<BloodBankNotificationProvider>(
          builder: (
              context,
              notificationProvider,
              child,
              ) {

            final notifications =
                notificationProvider.notifications;

            return SafeArea(
              child: SizedBox(
                height:
                MediaQuery.of(context)
                    .size
                    .height *
                    0.75,

                child: Column(
                  children: [

                    // ==================================================
                    // HEADER
                    // ==================================================

                    Padding(
                      padding:
                      const EdgeInsets.fromLTRB(
                        20,
                        18,
                        12,
                        10,
                      ),

                      child: Row(
                        children: [

                          const Icon(
                            Icons.notifications,
                            color: Colors.red,
                          ),

                          const SizedBox(
                            width: 10,
                          ),

                          const Expanded(
                            child: Text(
                              "Notifications",
                              style:
                              TextStyle(
                                fontSize: 20,
                                fontWeight:
                                FontWeight.bold,
                              ),
                            ),
                          ),

                          if (notificationProvider
                              .unreadCount >
                              0)

                            TextButton(
                              onPressed: () async {

                                await notificationProvider
                                    .markAllAsRead();
                              },

                              child:
                              const Text(
                                "Mark all read",
                              ),
                            ),
                        ],
                      ),
                    ),

                    const Divider(
                      height: 1,
                    ),

                    // ==================================================
                    // LOADING
                    // ==================================================

                    if (notificationProvider
                        .isLoading)

                      const Expanded(
                        child: Center(
                          child:
                          CircularProgressIndicator(),
                        ),
                      )

                    // ==================================================
                    // ERROR
                    // ==================================================

                    else if (
                    notificationProvider
                        .error !=
                        null)

                      Expanded(
                        child: Center(
                          child: Padding(
                            padding:
                            const EdgeInsets.all(
                              24,
                            ),

                            child: Column(
                              mainAxisAlignment:
                              MainAxisAlignment.center,

                              children: [

                                Icon(
                                  Icons.error_outline,
                                  size: 48,
                                  color:
                                  Colors.red.shade700,
                                ),

                                const SizedBox(
                                  height: 12,
                                ),

                                Text(
                                  notificationProvider
                                      .error!,
                                  textAlign:
                                  TextAlign.center,
                                ),

                                const SizedBox(
                                  height: 16,
                                ),

                                ElevatedButton.icon(
                                  onPressed:
                                  _bloodBankId ==
                                      null
                                      ? null
                                      : () {

                                    notificationProvider
                                        .loadNotifications(
                                      _bloodBankId!,
                                    );
                                  },

                                  icon:
                                  const Icon(
                                    Icons.refresh,
                                  ),

                                  label:
                                  const Text(
                                    "Retry",
                                  ),
                                ),
                              ],
                            ),
                          ),
                        ),
                      )

                    // ==================================================
                    // EMPTY
                    // ==================================================

                    else if (notifications.isEmpty)

                        const Expanded(
                          child: Center(
                            child: Column(
                              mainAxisAlignment:
                              MainAxisAlignment.center,

                              children: [

                                Icon(
                                  Icons
                                      .notifications_none,
                                  size: 60,
                                  color: Colors.grey,
                                ),

                                SizedBox(
                                  height: 12,
                                ),

                                Text(
                                  "No notifications",
                                  style:
                                  TextStyle(
                                    fontSize: 17,
                                    fontWeight:
                                    FontWeight.w600,
                                  ),
                                ),

                                SizedBox(
                                  height: 5,
                                ),

                                Text(
                                  "You're all caught up.",
                                  style:
                                  TextStyle(
                                    color: Colors.grey,
                                  ),
                                ),
                              ],
                            ),
                          ),
                        )

                      // ==================================================
                      // NOTIFICATION LIST
                      // ==================================================

                      else

                        Expanded(
                          child: RefreshIndicator(
                            onRefresh: () async {

                              if (_bloodBankId != null) {

                                await notificationProvider
                                    .loadNotifications(
                                  _bloodBankId!,
                                );
                              }
                            },

                            child: ListView.separated(

                              padding:
                              const EdgeInsets.all(
                                12,
                              ),

                              itemCount:
                              notifications.length,

                              separatorBuilder:
                                  (_, __) =>
                              const SizedBox(
                                height: 8,
                              ),

                              itemBuilder:
                                  (
                                  context,
                                  index,
                                  ) {

                                final notification =
                                notifications[index];

                                return _buildNotificationTile(
                                  notificationProvider,
                                  notification,
                                );
                              },
                            ),
                          ),
                        ),
                  ],
                ),
              ),
            );
          },
        );
      },
    );
  }

  // ==========================================================
  // NOTIFICATION TILE
  // ==========================================================

  Widget _buildNotificationTile(
      BloodBankNotificationProvider
      provider,
      dynamic notification,
      ) {

    final bool isUnread =
    !notification.isRead;

    return Card(
      elevation:
      isUnread ? 2 : 1,

      color:
      isUnread
          ? Colors.red.shade50
          : Colors.white,

      shape:
      RoundedRectangleBorder(
        borderRadius:
        BorderRadius.circular(15),
      ),

      child: InkWell(

        borderRadius:
        BorderRadius.circular(15),

        onTap: () async {

          if (isUnread) {

            await provider.markAsRead(
              notification.id,
            );
          }
        },

        child: Padding(
          padding:
          const EdgeInsets.all(14),

          child: Row(
            crossAxisAlignment:
            CrossAxisAlignment.start,

            children: [

              Container(
                padding:
                const EdgeInsets.all(10),

                decoration:
                BoxDecoration(
                  color:
                  isUnread
                      ? Colors.red.shade100
                      : Colors.grey.shade100,

                  borderRadius:
                  BorderRadius.circular(12),
                ),

                child: Icon(
                  notification.notificationType ==
                      "EMERGENCY_REQUEST"
                      ? Icons.emergency
                      : Icons.notifications,

                  color:
                  isUnread
                      ? Colors.red.shade700
                      : Colors.grey.shade700,

                  size: 24,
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

                    Row(
                      children: [

                        Expanded(
                          child: Text(
                            notification.title,

                            style:
                            TextStyle(
                              fontSize: 15,
                              fontWeight:
                              isUnread
                                  ? FontWeight.bold
                                  : FontWeight.w600,
                            ),
                          ),
                        ),

                        if (isUnread)

                          Container(
                            width: 8,
                            height: 8,

                            decoration:
                            const BoxDecoration(
                              color: Colors.red,
                              shape:
                              BoxShape.circle,
                            ),
                          ),
                      ],
                    ),

                    const SizedBox(
                      height: 6,
                    ),

                    Text(
                      notification.message,

                      style:
                      TextStyle(
                        fontSize: 13,
                        color:
                        Colors.grey.shade700,
                        height: 1.4,
                      ),
                    ),

                    const SizedBox(
                      height: 7,
                    ),

                    Text(
                      notification.sentAt,

                      style:
                      TextStyle(
                        fontSize: 11,
                        color:
                        Colors.grey.shade500,
                      ),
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
  // BUILD
  // ==========================================================

  @override
  Widget build(BuildContext context) {

    return Scaffold(

      appBar: AppBar(

        title:
        const Text(
          "Blood Bank Dashboard",
        ),

        centerTitle: true,

        actions: [

          // ==================================================
          // NOTIFICATION BELL
          // ==================================================

          _buildNotificationButton(),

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

            onPressed:
            _isLoading
                ? null
                : _loadDashboard,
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

      body:
      _buildSelectedPage(),

      bottomNavigationBar:
      _buildBottomNavigationBar(),
    );
  }

  // ==========================================================
  // SELECTED PAGE
  // ==========================================================

  Widget _buildSelectedPage() {

    switch (_selectedIndex) {

      case 0:
        return _buildBody();

      case 1:
        return const HospitalRequestsScreen();

      case 2:

        if (_bloodBankId == null) {

          return const Center(
            child:
            CircularProgressIndicator(),
          );
        }

        return InventoryRecordsScreen(
          bloodBankId:
          _bloodBankId!,
        );

      case 3:

        if (_bloodBankId == null) {

          return const Center(
            child:
            CircularProgressIndicator(),
          );
        }

        return EditInventoryScreen(
          bloodBankId:
          _bloodBankId!,
        );

      default:
        return _buildBody();
    }
  }

  // ==========================================================
  // BOTTOM NAVIGATION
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
      Colors.red.shade700,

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
          "Hospital Requests",
        ),

        BottomNavigationBarItem(
          icon:
          Icon(
            Icons.assignment_outlined,
          ),

          activeIcon:
          Icon(
            Icons.assignment,
          ),

          label:
          "Records",
        ),

        BottomNavigationBarItem(
          icon:
          Icon(
            Icons.edit_outlined,
          ),

          activeIcon:
          Icon(
            Icons.edit,
          ),

          label:
          "Edit Inventory",
        ),
      ],
    );
  }

  // ==========================================================
  // DASHBOARD BODY
  // ==========================================================

  Widget _buildBody() {

    if (_isLoading) {

      return const Center(
        child:
        CircularProgressIndicator(),
      );
    }

    if (_errorMessage != null) {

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
                const EdgeInsets.all(18),

                decoration:
                BoxDecoration(
                  color:
                  Colors.red.shade50,

                  shape:
                  BoxShape.circle,
                ),

                child:
                Icon(
                  Icons.error_outline,
                  size: 55,
                  color:
                  Colors.red.shade700,
                ),
              ),

              const SizedBox(
                height: 18,
              ),

              const Text(
                "Unable to load dashboard",
                textAlign:
                TextAlign.center,

                style:
                TextStyle(
                  fontSize: 20,
                  fontWeight:
                  FontWeight.bold,
                ),
              ),

              const SizedBox(
                height: 10,
              ),

              Text(
                _errorMessage!,
                textAlign:
                TextAlign.center,

                style:
                TextStyle(
                  color:
                  Colors.grey.shade700,
                ),
              ),

              const SizedBox(
                height: 22,
              ),

              ElevatedButton.icon(
                onPressed:
                _loadDashboard,

                icon:
                const Icon(
                  Icons.refresh,
                ),

                label:
                const Text(
                  "RETRY",
                ),
              ),
            ],
          ),
        ),
      );
    }

    if (_statistics == null) {

      return const Center(
        child:
        Text(
          "No inventory statistics available.",
        ),
      );
    }

    final stats =
    _statistics!;

    return RefreshIndicator(

      onRefresh:
      _loadDashboard,

      child:
      SingleChildScrollView(

        physics:
        const AlwaysScrollableScrollPhysics(),

        padding:
        const EdgeInsets.all(16),

        child:
        Column(
          crossAxisAlignment:
          CrossAxisAlignment.start,

          children: [

            _buildHeaderCard(),

            const SizedBox(
              height: 24,
            ),

            const Text(
              "Hospital Requests",
              style:
              TextStyle(
                fontSize: 21,
                fontWeight:
                FontWeight.bold,
              ),
            ),

            const SizedBox(
              height: 12,
            ),

            _buildHospitalRequestsCard(),

            const SizedBox(
              height: 26,
            ),

            const Text(
              "Inventory Overview",
              style:
              TextStyle(
                fontSize: 21,
                fontWeight:
                FontWeight.bold,
              ),
            ),

            const SizedBox(
              height: 12,
            ),

            GridView.count(

              crossAxisCount:
              2,

              shrinkWrap:
              true,

              physics:
              const NeverScrollableScrollPhysics(),

              crossAxisSpacing:
              12,

              mainAxisSpacing:
              12,

              childAspectRatio:
              1.45,

              children: [

                _buildStatCard(
                  title:
                  "Total Units",

                  value:
                  stats.totalUnits
                      .toString(),

                  icon:
                  Icons.inventory_2_outlined,
                ),

                _buildStatCard(
                  title:
                  "Available",

                  value:
                  stats.availableUnits
                      .toString(),

                  icon:
                  Icons.check_circle_outline,
                ),

                _buildStatCard(
                  title:
                  "Reserved",

                  value:
                  stats.reservedUnits
                      .toString(),

                  icon:
                  Icons.lock_outline,
                ),

                _buildStatCard(
                  title:
                  "Expired",

                  value:
                  stats.expiredUnits
                      .toString(),

                  icon:
                  Icons.warning_amber_outlined,
                ),
              ],
            ),

            const SizedBox(
              height: 26,
            ),

            const Text(
              "Inventory Information",
              style:
              TextStyle(
                fontSize: 21,
                fontWeight:
                FontWeight.bold,
              ),
            ),

            const SizedBox(
              height: 12,
            ),

            _buildInformationTile(
              title:
              "Inventory Records",

              value:
              stats.totalInventoryRecords
                  .toString(),

              icon:
              Icons.dataset_outlined,
            ),

            _buildInformationTile(
              title:
              "Collected Units",

              value:
              stats.totalCollectedUnits
                  .toString(),

              icon:
              Icons.bloodtype_outlined,
            ),

            _buildInformationTile(
              title:
              "Issued Units",

              value:
              stats.totalIssuedUnits
                  .toString(),

              icon:
              Icons.local_shipping_outlined,
            ),

            _buildInformationTile(
              title:
              "Discarded Units",

              value:
              stats.totalDiscardedUnits
                  .toString(),

              icon:
              Icons.delete_outline,
            ),

            const SizedBox(
              height: 26,
            ),

            const Text(
              "Inventory Alerts",
              style:
              TextStyle(
                fontSize: 21,
                fontWeight:
                FontWeight.bold,
              ),
            ),

            const SizedBox(
              height: 12,
            ),

            _buildAlertTile(
              title:
              "Low Stock",

              value:
              stats.lowStockCount
                  .toString(),

              icon:
              Icons.trending_down,
            ),

            _buildAlertTile(
              title:
              "Critical Stock",

              value:
              stats.criticalStockCount
                  .toString(),

              icon:
              Icons.priority_high,
            ),

            _buildAlertTile(
              title:
              "Expiring Soon",

              value:
              stats.expiringSoonCount
                  .toString(),

              icon:
              Icons.schedule,
            ),

            const SizedBox(
              height: 20,
            ),

            Center(
              child:
              Text(
                "Pull down to refresh inventory statistics",

                style:
                TextStyle(
                  fontSize: 12,
                  color:
                  Colors.grey.shade600,
                ),
              ),
            ),

            const SizedBox(
              height: 20,
            ),
          ],
        ),
      ),
    );
  }

  // ==========================================================
  // HEADER
  // ==========================================================

  Widget _buildHeaderCard() {

    final String displayName =
    (_bloodBankName == null ||
        _bloodBankName!.trim().isEmpty)
        ? "Blood Bank"
        : _bloodBankName!.trim();

    return Card(

      elevation:
      2,

      shape:
      RoundedRectangleBorder(
        borderRadius:
        BorderRadius.circular(18),
      ),

      child:
      Padding(
        padding:
        const EdgeInsets.all(18),

        child:
        Row(
          children: [

            Container(
              padding:
              const EdgeInsets.all(14),

              decoration:
              BoxDecoration(
                color:
                Colors.red.shade50,

                borderRadius:
                BorderRadius.circular(14),
              ),

              child:
              Icon(
                Icons.bloodtype,
                size: 34,
                color:
                Colors.red.shade700,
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
                    displayName,

                    maxLines:
                    2,

                    overflow:
                    TextOverflow.ellipsis,

                    style:
                    const TextStyle(
                      fontSize: 20,
                      fontWeight:
                      FontWeight.bold,
                    ),
                  ),

                  const SizedBox(
                    height: 5,
                  ),

                  Text(
                    _bloodBankId == null
                        ? "Blood Bank ID unavailable"
                        : "Blood Bank ID: $_bloodBankId",

                    style:
                    TextStyle(
                      color:
                      Colors.grey.shade600,
                    ),
                  ),

                  const SizedBox(
                    height: 8,
                  ),

                  Container(
                    padding:
                    const EdgeInsets.symmetric(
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

                        fontWeight:
                        FontWeight.bold,

                        fontSize: 12,
                      ),
                    ),
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }

  // ==========================================================
  // HOSPITAL REQUEST CARD
  // ==========================================================

  Widget _buildHospitalRequestsCard() {

    return Card(

      elevation:
      2,

      shape:
      RoundedRectangleBorder(
        borderRadius:
        BorderRadius.circular(18),
      ),

      child:
      InkWell(

        borderRadius:
        BorderRadius.circular(18),

        onTap: () {

          setState(() {
            _selectedIndex = 1;
          });
        },

        child:
        Padding(
          padding:
          const EdgeInsets.all(18),

          child:
          Row(
            children: [

              Container(
                padding:
                const EdgeInsets.all(12),

                decoration:
                BoxDecoration(
                  color:
                  Colors.red.shade50,

                  borderRadius:
                  BorderRadius.circular(14),
                ),

                child:
                Icon(
                  Icons.bloodtype_outlined,
                  size: 32,
                  color:
                  Colors.red.shade700,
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
                      "Hospital Blood Requests",

                      style:
                      TextStyle(
                        fontSize: 17,
                        fontWeight:
                        FontWeight.bold,
                      ),
                    ),

                    const SizedBox(
                      height: 6,
                    ),

                    Text(
                      "View and manage blood requests received from hospitals.",

                      style:
                      TextStyle(
                        fontSize: 13,
                        color:
                        Colors.grey.shade600,
                      ),
                    ),
                  ],
                ),
              ),

              Icon(
                Icons.arrow_forward_ios,
                size: 18,
                color:
                Colors.grey.shade600,
              ),
            ],
          ),
        ),
      ),
    );
  }

  // ==========================================================
  // STAT CARD
  // ==========================================================

  Widget _buildStatCard({
    required String title,
    required String value,
    required IconData icon,
  }) {

    return Card(

      elevation:
      2,

      shape:
      RoundedRectangleBorder(
        borderRadius:
        BorderRadius.circular(18),
      ),

      child:
      Padding(
        padding:
        const EdgeInsets.all(16),

        child:
        Row(
          children: [

            Container(
              padding:
              const EdgeInsets.all(9),

              decoration:
              BoxDecoration(
                color:
                Colors.red.shade50,

                borderRadius:
                BorderRadius.circular(10),
              ),

              child:
              Icon(
                icon,
                size: 28,
                color:
                Colors.red.shade700,
              ),
            ),

            const SizedBox(
              width: 10,
            ),

            Expanded(
              child:
              Column(
                mainAxisAlignment:
                MainAxisAlignment.center,

                crossAxisAlignment:
                CrossAxisAlignment.start,

                children: [

                  Text(
                    value,

                    style:
                    const TextStyle(
                      fontSize: 23,
                      fontWeight:
                      FontWeight.bold,
                    ),
                  ),

                  const SizedBox(
                    height: 4,
                  ),

                  Text(
                    title,

                    style:
                    TextStyle(
                      fontSize: 13,
                      color:
                      Colors.grey.shade600,
                    ),
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }

  // ==========================================================
  // INFORMATION TILE
  // ==========================================================

  Widget _buildInformationTile({
    required String title,
    required String value,
    required IconData icon,
  }) {

    return Card(

      elevation:
      1,

      margin:
      const EdgeInsets.only(
        bottom: 10,
      ),

      shape:
      RoundedRectangleBorder(
        borderRadius:
        BorderRadius.circular(16),
      ),

      child:
      ListTile(

        leading:
        Container(
          padding:
          const EdgeInsets.all(8),

          decoration:
          BoxDecoration(
            color:
            Colors.red.shade50,

            borderRadius:
            BorderRadius.circular(10),
          ),

          child:
          Icon(
            icon,
            color:
            Colors.red.shade700,
          ),
        ),

        title:
        Text(
          title,

          style:
          const TextStyle(
            fontWeight:
            FontWeight.w600,
          ),
        ),

        trailing:
        Text(
          value,

          style:
          const TextStyle(
            fontSize: 18,
            fontWeight:
            FontWeight.bold,
          ),
        ),
      ),
    );
  }

  // ==========================================================
  // ALERT TILE
  // ==========================================================

  Widget _buildAlertTile({
    required String title,
    required String value,
    required IconData icon,
  }) {

    final int count =
        int.tryParse(value) ?? 0;

    final bool hasAlert =
        count > 0;

    final Color backgroundColor =
    hasAlert
        ? Colors.orange.shade50
        : Colors.green.shade50;

    final Color iconColor =
    hasAlert
        ? Colors.orange.shade700
        : Colors.green.shade700;

    final Color textColor =
    hasAlert
        ? Colors.orange.shade800
        : Colors.green.shade800;

    return Card(

      elevation:
      1,

      margin:
      const EdgeInsets.only(
        bottom: 10,
      ),

      shape:
      RoundedRectangleBorder(
        borderRadius:
        BorderRadius.circular(16),
      ),

      child:
      ListTile(

        leading:
        Container(
          padding:
          const EdgeInsets.all(8),

          decoration:
          BoxDecoration(
            color:
            backgroundColor,

            borderRadius:
            BorderRadius.circular(10),
          ),

          child:
          Icon(
            icon,
            color:
            iconColor,
          ),
        ),

        title:
        Text(
          title,

          style:
          const TextStyle(
            fontWeight:
            FontWeight.w600,
          ),
        ),

        trailing:
        Container(
          padding:
          const EdgeInsets.symmetric(
            horizontal: 12,
            vertical: 6,
          ),

          decoration:
          BoxDecoration(
            color:
            backgroundColor,

            borderRadius:
            BorderRadius.circular(20),
          ),

          child:
          Text(
            value,

            style:
            TextStyle(
              fontSize: 16,
              fontWeight:
              FontWeight.bold,
              color:
              textColor,
            ),
          ),
        ),
      ),
    );
  }
}