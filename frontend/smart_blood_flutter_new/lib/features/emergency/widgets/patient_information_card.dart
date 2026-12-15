import 'package:flutter/material.dart';

import '../models/emergency_request_model.dart';

class PatientInformationCard extends StatelessWidget {
  final EmergencyRequestModel request;

  const PatientInformationCard({
    super.key,
    required this.request,
  });

  @override
  Widget build(BuildContext context) {
    return Card(
      elevation: 3,
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(18),
      ),
      child: Padding(
        padding: const EdgeInsets.all(20),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [

            // ==================================================
            // HEADER
            // ==================================================

            const Row(
              children: [

                Icon(
                  Icons.person,
                  color: Color(0xffC62828),
                ),

                SizedBox(width: 10),

                Text(
                  "Patient Information",
                  style: TextStyle(
                    fontSize: 18,
                    fontWeight: FontWeight.bold,
                  ),
                ),
              ],
            ),

            const SizedBox(height: 20),

            // ==================================================
            // PATIENT NAME
            // ==================================================

            _infoTile(
              Icons.badge,
              "Patient Name",
              request.patientName,
            ),

            const Divider(),

            // ==================================================
            // AGE
            // ==================================================

            _infoTile(
              Icons.cake,
              "Age",
              "${request.patientAge} Years",
            ),

            const Divider(),

            // ==================================================
            // PATIENT CONTACT
            // ==================================================

            _infoTile(
              Icons.phone,
              "Patient Contact",
              request.patientContactMobile,
            ),

            const Divider(),

            // ==================================================
            // BLOOD GROUP
            // ==================================================

            _infoTile(
              Icons.bloodtype,
              "Blood Group",
              request.bloodGroup,
            ),

            const Divider(),

            // ==================================================
            // UNITS REQUIRED
            // ==================================================

            _infoTile(
              Icons.opacity,
              "Units Required",
              "${request.unitsRequired} Unit(s)",
            ),

            const Divider(),

            // ==================================================
            // REASON
            // ==================================================

            ListTile(
              contentPadding: EdgeInsets.zero,

              leading: const Icon(
                Icons.medical_services,
                color: Color(0xffC62828),
              ),

              title: const Text(
                "Medical Reason",
              ),

              subtitle: Padding(
                padding: const EdgeInsets.only(top: 6),
                child: Text(
                  request.reason.isEmpty
                      ? "Not provided"
                      : request.reason,
                  style: const TextStyle(
                    fontSize: 15,
                  ),
                ),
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

  Widget _infoTile(
      IconData icon,
      String title,
      String value,
      ) {
    return ListTile(
      contentPadding: EdgeInsets.zero,

      leading: Icon(
        icon,
        color: const Color(0xffC62828),
      ),

      title: Text(title),

      subtitle: Text(
        value.isEmpty ? "Not available" : value,
        style: const TextStyle(
          fontWeight: FontWeight.w600,
        ),
      ),
    );
  }
}