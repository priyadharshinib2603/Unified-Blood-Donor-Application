import 'package:flutter/material.dart';

import '../models/hospital_model.dart';

class BloodDonationInformationCard extends StatelessWidget {
  final HospitalModel hospital;

  const BloodDonationInformationCard({
    super.key,
    required this.hospital,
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

            const Row(
              children: [

                Icon(
                  Icons.bloodtype,
                  color: Color(0xffC62828),
                ),

                SizedBox(width: 10),

                Text(
                  "Blood Donation Services",
                  style: TextStyle(
                    fontSize: 18,
                    fontWeight: FontWeight.bold,
                  ),
                ),

              ],
            ),

            const SizedBox(height: 20),

            _buildStatusRow(
              "Blood Bank Available",
              hospital.bloodBankAvailable,
            ),

            const Divider(),

            _buildStatusRow(
              "Emergency Services",
              hospital.emergencyAvailable,
            ),

            const Divider(),

            _buildStatusRow(
              "Accepts Emergency Requests",
              hospital.acceptsEmergencyRequests,
            ),

            const Divider(),

            _buildStatusRow(
              "24 × 7 Available",
              hospital.is24x7Available,
            ),

            const Divider(),

            _buildStatusRow(
              "ICU Available",
              hospital.icuAvailable,
            ),

            const Divider(),

            _buildStatusRow(
              "Trauma Center",
              hospital.traumaCenter,
            ),

            const Divider(),

            _buildStatusRow(
              "Organ Donation Center",
              hospital.organDonationCenter,
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildStatusRow(
      String title,
      bool available,
      ) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 8),
      child: Row(
        children: [

          Icon(
            available
                ? Icons.check_circle
                : Icons.cancel,
            color:
            available
                ? Colors.green
                : Colors.red,
          ),

          const SizedBox(width: 12),

          Expanded(
            child: Text(
              title,
              style: const TextStyle(
                fontSize: 15,
                fontWeight: FontWeight.w500,
              ),
            ),
          ),

          Text(
            available
                ? "Available"
                : "Not Available",
            style: TextStyle(
              fontWeight: FontWeight.bold,
              color: available
                  ? Colors.green
                  : Colors.red,
            ),
          ),
        ],
      ),
    );
  }
}