import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

import '../models/admin_blood_request_model.dart';
import '../presentation/providers/admin_blood_request_provider.dart';
const Color primaryRed = Color(0xffC62828);
class AdminBloodRequestManagementScreen extends StatelessWidget {
  const AdminBloodRequestManagementScreen({
    super.key,
  });

  @override
  Widget build(BuildContext context) {
    return const _AdminBloodRequestManagementView();
  }
}


// ==========================================================
// ADMIN BLOOD REQUEST MANAGEMENT VIEW
// ==========================================================

class _AdminBloodRequestManagementView
    extends StatefulWidget {
  const _AdminBloodRequestManagementView();

  @override
  State<_AdminBloodRequestManagementView> createState() =>
      _AdminBloodRequestManagementViewState();
}


// ==========================================================
// STATE
// ==========================================================

class _AdminBloodRequestManagementViewState
    extends State<_AdminBloodRequestManagementView> {

  // ==========================================================
  // COLORS
  // ==========================================================



  static const Color backgroundColor =
  Color(0xffF7F8FA);


  // ==========================================================
  // INIT
  // ==========================================================

  @override
  void initState() {
    super.initState();

    WidgetsBinding.instance.addPostFrameCallback((_) {
      context
          .read<AdminBloodRequestProvider>()
          .loadRequests();
    });
  }


  // ==========================================================
  // BUILD
  // ==========================================================

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: backgroundColor,

      // ========================================================
      // APP BAR
      // ========================================================

      appBar: AppBar(
        backgroundColor: primaryRed,
        foregroundColor: Colors.white,
        elevation: 0,

        title: const Column(
          crossAxisAlignment:
          CrossAxisAlignment.start,

          children: [

            Text(
              "Blood Request Management",

              style: TextStyle(
                fontSize: 20,
                fontWeight: FontWeight.bold,
              ),
            ),

            SizedBox(height: 2),

            Text(
              "Manage blood requests from hospitals",

              style: TextStyle(
                fontSize: 11,
              ),
            ),
          ],
        ),

        actions: [

          IconButton(
            tooltip: "Refresh",

            icon: const Icon(
              Icons.refresh_rounded,
            ),

            onPressed: () {
              context
                  .read<AdminBloodRequestProvider>()
                  .loadRequests();
            },
          ),
        ],
      ),

      // ========================================================
      // BODY
      // ========================================================

      body: Consumer<AdminBloodRequestProvider>(
        builder: (
            context,
            provider,
            child,
            ) {

          // ====================================================
          // INITIAL LOADING
          // ====================================================

          if (provider.isLoading &&
              provider.requests.isEmpty) {
            return const Center(
              child: CircularProgressIndicator(
                color: primaryRed,
              ),
            );
          }


          // ====================================================
          // ERROR
          // ====================================================

          if (provider.errorMessage != null &&
              provider.requests.isEmpty) {
            return _buildErrorState(
              context,
              provider,
            );
          }


          // ====================================================
          // CONTENT
          // ====================================================

          return RefreshIndicator(
            color: primaryRed,

            onRefresh: () {
              return provider.loadRequests();
            },

            child: Column(
              children: [

                // ==============================================
                // FILTER SECTION
                // ==============================================

                _buildFilters(
                  context,
                  provider,
                ),


                // ==============================================
                // REQUEST COUNT
                // ==============================================

                Padding(
                  padding:
                  const EdgeInsets.symmetric(
                    horizontal: 16,
                    vertical: 8,
                  ),

                  child: Row(
                    children: [

                      const Icon(
                        Icons.bloodtype_rounded,
                        size: 21,
                        color: primaryRed,
                      ),

                      const SizedBox(
                        width: 8,
                      ),

                      Text(
                        "${provider.totalRequests} Blood Requests",

                        style:
                        const TextStyle(
                          fontSize: 15,
                          fontWeight:
                          FontWeight.w700,
                        ),
                      ),

                      const Spacer(),

                      if (provider.isLoading)
                        const SizedBox(
                          height: 18,
                          width: 18,

                          child:
                          CircularProgressIndicator(
                            strokeWidth: 2,
                            color: primaryRed,
                          ),
                        ),
                    ],
                  ),
                ),


                // ==============================================
                // REQUEST LIST
                // ==============================================

                Expanded(
                  child:
                  provider.requests.isEmpty
                      ? _buildEmptyState()

                      : ListView.builder(
                    physics:
                    const AlwaysScrollableScrollPhysics(),

                    padding:
                    const EdgeInsets.fromLTRB(
                      16,
                      8,
                      16,
                      10,
                    ),

                    itemCount:
                    provider.requests.length,

                    itemBuilder:
                        (
                        context,
                        index,
                        ) {
                      final request =
                      provider.requests[index];

                      return _BloodRequestCard(
                        request: request,
                      );
                    },
                  ),
                ),


                // ==============================================
                // PAGINATION
                // ==============================================

                _buildPagination(
                  context,
                  provider,
                ),
              ],
            ),
          );
        },
      ),
    );
  }


  // ==========================================================
  // FILTER SECTION
  // ==========================================================

  Widget _buildFilters(
      BuildContext context,
      AdminBloodRequestProvider provider,
      ) {
    return Container(
      margin:
      const EdgeInsets.fromLTRB(
        16,
        16,
        16,
        4,
      ),

      padding:
      const EdgeInsets.all(14),

      decoration:
      BoxDecoration(
        color: Colors.white,

        borderRadius:
        BorderRadius.circular(16),

        border:
        Border.all(
          color: Colors.grey.shade200,
        ),
      ),

      child: Column(
        crossAxisAlignment:
        CrossAxisAlignment.start,

        children: [

          // ================================================
          // FILTER TITLE
          // ================================================

          Row(
            children: [

              const Icon(
                Icons.filter_alt_rounded,
                size: 19,
                color: primaryRed,
              ),

              const SizedBox(
                width: 7,
              ),

              const Text(
                "Filters",

                style: TextStyle(
                  fontSize: 15,
                  fontWeight: FontWeight.bold,
                ),
              ),

              const Spacer(),

              TextButton(
                onPressed: () {
                  provider.clearFilters();
                },

                child: const Text(
                  "Clear",
                  style: TextStyle(
                    color: primaryRed,
                  ),
                ),
              ),
            ],
          ),

          const SizedBox(
            height: 8,
          ),


          // ================================================
          // DATE ROW
          // ================================================

          Row(
            children: [

              Expanded(
                child: _DateField(
                  label: "From Date",
                  date: provider.fromDate,

                  onTap: () async {
                    final selected =
                    await _selectDate(
                      context,
                      provider.fromDate,
                    );

                    if (selected != null) {
                      await provider.filterRequests(
                        fromDate: selected,
                        toDate: provider.toDate,
                        status:
                        provider.selectedStatus,
                      );
                    }
                  },
                ),
              ),

              const SizedBox(
                width: 10,
              ),

              Expanded(
                child: _DateField(
                  label: "To Date",
                  date: provider.toDate,

                  onTap: () async {
                    final selected =
                    await _selectDate(
                      context,
                      provider.toDate,
                    );

                    if (selected != null) {
                      await provider.filterRequests(
                        fromDate: provider.fromDate,
                        toDate: selected,
                        status:
                        provider.selectedStatus,
                      );
                    }
                  },
                ),
              ),
            ],
          ),

          const SizedBox(
            height: 12,
          ),


          // ================================================
          // STATUS
          // ================================================

          DropdownButtonFormField<String>(
            value: provider.selectedStatus,

            decoration:
            InputDecoration(
              labelText: "Status",

              prefixIcon:
              const Icon(
                Icons.assignment_rounded,
                color: primaryRed,
              ),

              filled: true,

              fillColor:
              const Color(0xffF7F8FA),

              border:
              OutlineInputBorder(
                borderRadius:
                BorderRadius.circular(12),

                borderSide:
                BorderSide.none,
              ),
            ),

            items: const [
              DropdownMenuItem(
                value: "ALL",
                child: Text("All"),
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

            onChanged: (value) async {
              await provider.filterRequests(
                fromDate: provider.fromDate,
                toDate: provider.toDate,
                status: value == "ALL" ? null : value,
              );
            },
          ),
        ],
      ),
    );
  }


  // ==========================================================
  // DATE PICKER
  // ==========================================================

  Future<DateTime?> _selectDate(
      BuildContext context,
      DateTime? initialDate,
      ) async {
    final now = DateTime.now();

    return showDatePicker(
      context: context,

      initialDate:
      initialDate ?? now,

      firstDate:
      DateTime(2020),

      lastDate:
      DateTime(2100),

      builder: (
          context,
          child,
          ) {
        return Theme(
          data:
          Theme.of(context).copyWith(
            colorScheme:
            const ColorScheme.light(
              primary: primaryRed,
            ),
          ),

          child:
          child!,
        );
      },
    );
  }


  // ==========================================================
  // PAGINATION
  // ==========================================================

  Widget _buildPagination(
      BuildContext context,
      AdminBloodRequestProvider provider,
      ) {
    if (provider.totalPages <= 1 &&
        !provider.hasPrevious &&
        !provider.hasNext) {
      return const SizedBox(
        height: 12,
      );
    }

    return Container(
      padding:
      const EdgeInsets.fromLTRB(
        16,
        8,
        16,
        16,
      ),

      decoration:
      const BoxDecoration(
        color: Colors.white,
      ),

      child: Row(
        children: [

          // ================================================
          // PREVIOUS
          // ================================================

          Expanded(
            child: OutlinedButton.icon(
              onPressed:
              provider.hasPrevious &&
                  !provider.isLoading
                  ? () {
                provider.previousPage();
              }
                  : null,

              icon: const Icon(
                Icons.chevron_left_rounded,
              ),

              label:
              const Text("Previous"),

              style:
              OutlinedButton.styleFrom(
                foregroundColor:
                primaryRed,

                side:
                const BorderSide(
                  color: primaryRed,
                ),
              ),
            ),
          ),

          const SizedBox(
            width: 12,
          ),

          // ================================================
          // PAGE NUMBER
          // ================================================

          Text(
            provider.totalPages > 0
                ? "Page ${provider.currentPage + 1} "
                "of ${provider.totalPages}"
                : "Page 1",

            style:
            const TextStyle(
              fontWeight:
              FontWeight.w600,
            ),
          ),

          const SizedBox(
            width: 12,
          ),

          // ================================================
          // NEXT
          // ================================================

          Expanded(
            child: OutlinedButton.icon(
              onPressed:
              provider.hasNext &&
                  !provider.isLoading
                  ? () {
                provider.nextPage();
              }
                  : null,

              icon: const Icon(
                Icons.chevron_right_rounded,
              ),

              label:
              const Text("Next"),

              style:
              OutlinedButton.styleFrom(
                foregroundColor:
                primaryRed,

                side:
                const BorderSide(
                  color: primaryRed,
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }


  // ==========================================================
  // ERROR STATE
  // ==========================================================

  Widget _buildErrorState(
      BuildContext context,
      AdminBloodRequestProvider provider,
      ) {
    return Center(
      child: Padding(
        padding:
        const EdgeInsets.all(24),

        child: Column(
          mainAxisAlignment:
          MainAxisAlignment.center,

          children: [

            Container(
              height: 70,
              width: 70,

              decoration:
              const BoxDecoration(
                color: Color(0xffFDECEC),
                shape: BoxShape.circle,
              ),

              child: const Icon(
                Icons.error_outline_rounded,
                size: 40,
                color: primaryRed,
              ),
            ),

            const SizedBox(
              height: 18,
            ),

            const Text(
              "Unable to load blood requests",

              style: TextStyle(
                fontSize: 18,
                fontWeight: FontWeight.bold,
              ),
            ),

            const SizedBox(
              height: 8,
            ),

            Text(
              provider.errorMessage ?? "Unknown error",

              textAlign:
              TextAlign.center,

              style: TextStyle(
                color: Colors.grey.shade600,
              ),
            ),

            const SizedBox(
              height: 20,
            ),

            ElevatedButton.icon(
              onPressed: () {
                provider.loadRequests();
              },

              icon:
              const Icon(
                Icons.refresh_rounded,
              ),

              label:
              const Text("Retry"),

              style:
              ElevatedButton.styleFrom(
                backgroundColor:
                primaryRed,

                foregroundColor:
                Colors.white,
              ),
            ),
          ],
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

        const SizedBox(
          height: 80,
        ),

        Icon(
          Icons.bloodtype_outlined,

          size: 64,

          color:
          Colors.grey.shade400,
        ),

        const SizedBox(
          height: 16,
        ),

        const Center(
          child: Text(
            "No blood requests found",

            style: TextStyle(
              fontSize: 17,
              fontWeight: FontWeight.bold,
            ),
          ),
        ),

        const SizedBox(
          height: 6,
        ),

        Center(
          child: Text(
            "Try changing your filters.",

            style: TextStyle(
              color: Colors.grey,
              fontSize: 13,
            ),
          ),
        ),
      ],
    );
  }
}


// ==========================================================
// DATE FIELD
// ==========================================================

class _DateField extends StatelessWidget {
  final String label;
  final DateTime? date;
  final VoidCallback onTap;

  const _DateField({
    required this.label,
    required this.date,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    return InkWell(
      onTap: onTap,

      borderRadius:
      BorderRadius.circular(12),

      child: Container(
        padding:
        const EdgeInsets.symmetric(
          horizontal: 12,
          vertical: 13,
        ),

        decoration:
        BoxDecoration(
          color:
          const Color(0xffF7F8FA),

          borderRadius:
          BorderRadius.circular(12),

          border:
          Border.all(
            color:
            Colors.grey.shade200,
          ),
        ),

        child: Row(
          children: [

            const Icon(
              Icons.calendar_today_rounded,
              size: 17,
              color: Color(0xffC62828),
            ),

            const SizedBox(
              width: 8,
            ),

            Expanded(
              child: Column(
                crossAxisAlignment:
                CrossAxisAlignment.start,

                children: [

                  Text(
                    label,

                    style:
                    TextStyle(
                      fontSize: 10,
                      color:
                      Colors.grey.shade600,
                    ),
                  ),

                  const SizedBox(
                    height: 2,
                  ),

                  Text(
                    date == null
                        ? "Select date"
                        : _formatDate(date!),

                    style:
                    const TextStyle(
                      fontSize: 12,
                      fontWeight:
                      FontWeight.w600,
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

  static String _formatDate(
      DateTime date) {
    final year =
    date.year.toString();

    final month =
    date.month.toString().padLeft(2, '0');

    final day =
    date.day.toString().padLeft(2, '0');

    return "$day-$month-$year";
  }
}


// ==========================================================
// BLOOD REQUEST CARD
// ==========================================================

class _BloodRequestCard
    extends StatelessWidget {

  final AdminBloodRequestModel request;

  const _BloodRequestCard({
    required this.request,
  });


  @override
  Widget build(BuildContext context) {
    return Card(
      elevation: 0,

      margin:
      const EdgeInsets.only(
        bottom: 12,
      ),

      color: Colors.white,

      shape:
      RoundedRectangleBorder(
        borderRadius:
        BorderRadius.circular(18),

        side:
        BorderSide(
          color:
          Colors.grey.shade200,
        ),
      ),

      child: Padding(
        padding:
        const EdgeInsets.all(16),

        child: Column(
          crossAxisAlignment:
          CrossAxisAlignment.start,

          children: [

            // ================================================
            // TOP ROW
            // ================================================

            Row(
              children: [

                // BLOOD GROUP

                Container(
                  height: 52,
                  width: 52,

                  decoration:
                  BoxDecoration(
                    color:
                    const Color(
                      0xffFDECEC,
                    ),

                    borderRadius:
                    BorderRadius.circular(
                      15,
                    ),
                  ),

                  child: Center(
                    child: Text(
                      request.bloodGroup,

                      textAlign:
                      TextAlign.center,

                      style:
                      const TextStyle(
                        color:
                        primaryRed,

                        fontSize: 14,

                        fontWeight:
                        FontWeight.w800,
                      ),
                    ),
                  ),
                ),

                const SizedBox(
                  width: 14,
                ),


                // PATIENT

                Expanded(
                  child: Column(
                    crossAxisAlignment:
                    CrossAxisAlignment.start,

                    children: [

                      Text(
                        request.patientName.isEmpty
                            ? "Unknown Patient"
                            : request.patientName,

                        maxLines: 1,

                        overflow:
                        TextOverflow.ellipsis,

                        style:
                        const TextStyle(
                          fontSize: 16,
                          fontWeight:
                          FontWeight.bold,
                        ),
                      ),

                      const SizedBox(
                        height: 5,
                      ),

                      Text(
                        "Request #${request.id}",

                        style:
                        TextStyle(
                          fontSize: 12,
                          color:
                          Colors.grey.shade600,
                        ),
                      ),
                    ],
                  ),
                ),


                // STATUS

                _RequestStatusChip(
                  status:
                  request.status,
                ),
              ],
            ),


            const SizedBox(
              height: 15,
            ),


            // ================================================
            // REQUEST INFORMATION
            // ================================================

            Row(
              children: [

                Expanded(
                  child: _InfoItem(
                    icon:
                    Icons.water_drop_rounded,

                    label:
                    "Units",

                    value:
                    "${request.unitsRequired}",
                  ),
                ),

                Expanded(
                  child: _InfoItem(
                    icon:
                    Icons.local_hospital_rounded,

                    label:
                    "Hospital",

                    value:
                    request.hospitalName ??
                        "Unknown",
                  ),
                ),
              ],
            ),


            const SizedBox(
              height: 12,
            ),


            Row(
              children: [

                Expanded(
                  child: _InfoItem(
                    icon:
                    Icons.location_city_rounded,

                    label:
                    "Location",

                    value:
                    request.hospitalCity ??
                        "Unavailable",
                  ),
                ),

                Expanded(
                  child: _InfoItem(
                    icon:
                    Icons.calendar_today_rounded,

                    label:
                    "Required Date",

                    value:
                    request.requiredDate ??
                        "Unavailable",
                  ),
                ),
              ],
            ),


            const SizedBox(
              height: 12,
            ),


            // ================================================
            // URGENCY
            // ================================================

            Row(
              children: [

                const Icon(
                  Icons.priority_high_rounded,
                  size: 18,
                  color: primaryRed,
                ),

                const SizedBox(
                  width: 6,
                ),

                Text(
                  "Urgency: ",
                  style:
                  TextStyle(
                    fontSize: 12,
                    color:
                    Colors.grey.shade600,
                  ),
                ),

                Text(
                  request.urgencyLevel,
                  style:
                  const TextStyle(
                    fontSize: 12,
                    fontWeight:
                    FontWeight.w700,
                  ),
                ),

                const Spacer(),

                Text(
                  "AI: ${request.aiPriorityScore.toStringAsFixed(0)}",

                  style:
                  TextStyle(
                    fontSize: 11,
                    color:
                    Colors.grey.shade600,
                  ),
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }
}


// ==========================================================
// INFO ITEM
// ==========================================================

class _InfoItem
    extends StatelessWidget {

  final IconData icon;
  final String label;
  final String value;

  const _InfoItem({
    required this.icon,
    required this.label,
    required this.value,
  });

  @override
  Widget build(BuildContext context) {
    return Row(
      crossAxisAlignment:
      CrossAxisAlignment.start,

      children: [

        Icon(
          icon,
          size: 17,
          color:
          const Color(0xffC62828),
        ),

        const SizedBox(
          width: 7,
        ),

        Expanded(
          child: Column(
            crossAxisAlignment:
            CrossAxisAlignment.start,

            children: [

              Text(
                label,

                style:
                TextStyle(
                  fontSize: 10,
                  color:
                  Colors.grey.shade500,
                ),
              ),

              const SizedBox(
                height: 2,
              ),

              Text(
                value,

                maxLines: 1,

                overflow:
                TextOverflow.ellipsis,

                style:
                const TextStyle(
                  fontSize: 12,
                  fontWeight:
                  FontWeight.w600,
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
// REQUEST STATUS CHIP
// ==========================================================

class _RequestStatusChip
    extends StatelessWidget {

  final String status;

  const _RequestStatusChip({
    required this.status,
  });

  @override
  Widget build(BuildContext context) {
    final normalized =
    status.toUpperCase();

    Color background;
    Color foreground;

    switch (normalized) {

      case "PENDING":
        background =
        const Color(0xffFFF3E0);
        foreground =
        const Color(0xffE65100);
        break;

      case "APPROVED":
        background =
        const Color(0xffE8F5E9);
        foreground =
        const Color(0xff2E7D32);
        break;

      case "REJECTED":
        background =
        const Color(0xffFDECEC);
        foreground =
        const Color(0xffC62828);
        break;

      case "COMPLETED":
        background =
        const Color(0xffE3F2FD);
        foreground =
        const Color(0xff1565C0);
        break;

      default:
        background =
        const Color(0xffF5F5F5);
        foreground =
            Colors.grey.shade700;
    }

    return Container(
      padding:
      const EdgeInsets.symmetric(
        horizontal: 9,
        vertical: 6,
      ),

      decoration:
      BoxDecoration(
        color: background,

        borderRadius:
        BorderRadius.circular(9),
      ),

      child: Text(
        status.replaceAll(
          "_",
          " ",
        ),

        style:
        TextStyle(
          fontSize: 9,
          fontWeight:
          FontWeight.w700,
          color: foreground,
        ),
      ),
    );
  }
}