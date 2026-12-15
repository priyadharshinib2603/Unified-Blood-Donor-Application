import 'package:flutter/material.dart';

import '../models/emergency_request_model.dart';

class EmergencyRequestCard extends StatelessWidget {
  final EmergencyRequestModel request;
  final VoidCallback onTap;

  const EmergencyRequestCard({
    super.key,
    required this.request,
    required this.onTap,
  });

  // ==========================================================
  // URGENCY COLOR
  // ==========================================================

  Color _urgencyColor() {
    switch (request.urgencyLevel.toUpperCase()) {
      case "CRITICAL":
        return Colors.red;

      case "HIGH":
        return Colors.orange;

      case "MEDIUM":
        return Colors.amber.shade700;

      case "LOW":
        return Colors.green;

      default:
        return Colors.grey;
    }
  }

  @override
  Widget build(BuildContext context) {
    final urgencyColor = _urgencyColor();

    return Card(
      margin: const EdgeInsets.symmetric(
        horizontal: 16,
        vertical: 8,
      ),
      elevation: 3,
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(18),
      ),
      child: InkWell(
        borderRadius: BorderRadius.circular(18),
        onTap: onTap,
        child: Padding(
          padding: const EdgeInsets.all(18),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [

              // ==================================================
              // BLOOD GROUP & URGENCY
              // ==================================================

              Row(
                children: [

                  Container(
                    padding: const EdgeInsets.symmetric(
                      horizontal: 14,
                      vertical: 8,
                    ),
                    decoration: BoxDecoration(
                      color: const Color(0xffFDECEA),
                      borderRadius: BorderRadius.circular(12),
                    ),
                    child: Text(
                      request.bloodGroup,
                      style: const TextStyle(
                        fontWeight: FontWeight.bold,
                        fontSize: 18,
                        color: Color(0xffC62828),
                      ),
                    ),
                  ),

                  const Spacer(),

                  Container(
                    padding: const EdgeInsets.symmetric(
                      horizontal: 12,
                      vertical: 6,
                    ),
                    decoration: BoxDecoration(
                      color: urgencyColor.withValues(alpha: 0.15),
                      borderRadius: BorderRadius.circular(20),
                    ),
                    child: Text(
                      request.urgencyLevel.isEmpty
                          ? "NORMAL"
                          : request.urgencyLevel,
                      style: TextStyle(
                        color: urgencyColor,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                  ),
                ],
              ),

              const SizedBox(height: 16),

              // ==================================================
              // PATIENT
              // ==================================================

              Row(
                children: [

                  const Icon(
                    Icons.person,
                    color: Color(0xffC62828),
                  ),

                  const SizedBox(width: 10),

                  Expanded(
                    child: Text(
                      request.patientName,
                      style: const TextStyle(
                        fontSize: 17,
                        fontWeight: FontWeight.w600,
                      ),
                    ),
                  ),
                ],
              ),

              const SizedBox(height: 10),

              // ==================================================
              // HOSPITAL
              // ==================================================

              Row(
                children: [

                  const Icon(
                    Icons.local_hospital,
                    color: Color(0xffC62828),
                  ),

                  const SizedBox(width: 10),

                  Expanded(
                    child: Text(
                      request.hospitalName,
                      style: const TextStyle(
                        fontSize: 16,
                        fontWeight: FontWeight.w600,
                      ),
                    ),
                  ),
                ],
              ),

              const SizedBox(height: 10),

              // ==================================================
              // BLOOD UNITS
              // ==================================================

              Row(
                children: [

                  const Icon(
                    Icons.bloodtype,
                    color: Color(0xffC62828),
                  ),

                  const SizedBox(width: 10),

                  Text(
                    "${request.unitsRequired} Unit(s) Required",
                    style: const TextStyle(
                      fontSize: 15,
                    ),
                  ),
                ],
              ),

              const SizedBox(height: 10),

              // ==================================================
              // REASON
              // ==================================================

              Row(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [

                  const Icon(
                    Icons.medical_information,
                    color: Color(0xffC62828),
                  ),

                  const SizedBox(width: 10),

                  Expanded(
                    child: Text(
                      "Reason: ${request.reason}",
                      maxLines: 2,
                      overflow: TextOverflow.ellipsis,
                    ),
                  ),
                ],
              ),

              const SizedBox(height: 10),

              // ==================================================
              // REQUIRED BEFORE
              // ==================================================

              Row(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [

                  const Icon(
                    Icons.schedule,
                    color: Color(0xffC62828),
                  ),

                  const SizedBox(width: 10),

                  Expanded(
                    child: Text(
                      "Required Before: ${request.requiredBefore}",
                    ),
                  ),
                ],
              ),

              const SizedBox(height: 10),

              // ==================================================
              // STATUS
              // ==================================================

              Row(
                children: [

                  const Icon(
                    Icons.info_outline,
                    color: Color(0xffC62828),
                  ),

                  const SizedBox(width: 10),

                  Text(
                    "Status: ${request.status}",
                    style: TextStyle(
                      fontWeight: FontWeight.w600,
                      color: request.status.toUpperCase() == "ACTIVE"
                          ? Colors.green
                          : Colors.grey,
                    ),
                  ),
                ],
              ),

              const Divider(height: 28),

              // ==================================================
              // VIEW DETAILS
              // ==================================================

              const Row(
                mainAxisAlignment: MainAxisAlignment.end,
                children: [

                  Text(
                    "View Details",
                    style: TextStyle(
                      color: Color(0xffC62828),
                      fontWeight: FontWeight.bold,
                    ),
                  ),

                  SizedBox(width: 5),

                  Icon(
                    Icons.arrow_forward_ios,
                    size: 16,
                    color: Color(0xffC62828),
                  ),
                ],
              ),
            ],
          ),
        ),
      ),
    );
  }
}