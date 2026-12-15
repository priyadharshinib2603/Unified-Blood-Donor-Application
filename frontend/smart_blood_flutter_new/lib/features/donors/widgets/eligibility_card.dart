import 'package:flutter/material.dart';
import 'package:smart_blood_flutter_new/features/donors/models/donor_profile_model.dart';

class EligibilityCard extends StatelessWidget {
  final DonorProfileModel donor;

  const EligibilityCard({
    super.key,
    required this.donor,
  });

  String get nextEligibleDate {
    if (donor.lastDonationDate == null) {
      return "Eligible Today";
    }

    final nextDate = donor.lastDonationDate!.add(
      const Duration(days: 90),
    );

    return "${nextDate.day.toString().padLeft(2, '0')}-"
        "${nextDate.month.toString().padLeft(2, '0')}-"
        "${nextDate.year}";
  }

  String get lastDonationDate {
    if (donor.lastDonationDate == null) {
      return "First Donation";
    }

    final date = donor.lastDonationDate!;

    return "${date.day.toString().padLeft(2, '0')}-"
        "${date.month.toString().padLeft(2, '0')}-"
        "${date.year}";
  }

  @override
  Widget build(BuildContext context) {
    return Container(
      width: double.infinity,
      padding: const EdgeInsets.all(20),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(20),
        boxShadow: const [
          BoxShadow(
            color: Colors.black12,
            blurRadius: 5,
          ),
        ],
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [

          const Row(
            children: [
              Icon(
                Icons.verified,
                color: Colors.green,
              ),
              SizedBox(width: 10),
              Text(
                "Eligibility Status",
                style: TextStyle(
                  fontSize: 18,
                  fontWeight: FontWeight.bold,
                ),
              ),
            ],
          ),

          const SizedBox(height: 20),

          _buildInfoRow(
            donor.eligible
                ? Icons.check_circle
                : Icons.cancel,
            "Status",
            donor.eligible
                ? "Eligible to Donate"
                : "Not Eligible",
            donor.eligible
                ? Colors.green
                : Colors.red,
          ),

          const Divider(),

          _buildInfoRow(
            Icons.bloodtype,
            "Blood Group",
            donor.bloodGroup.replaceAll("_", " "),
            const Color(0xffC62828),
          ),

          const Divider(),

          _buildInfoRow(
            Icons.calendar_month,
            "Last Donation",
            lastDonationDate,
            Colors.blue,
          ),

          const Divider(),

          _buildInfoRow(
            Icons.event_available,
            "Next Eligible Date",
            nextEligibleDate,
            Colors.orange,
          ),
        ],
      ),
    );
  }

  Widget _buildInfoRow(
      IconData icon,
      String title,
      String value,
      Color iconColor,
      ) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 8),
      child: Row(
        children: [

          Icon(
            icon,
            color: iconColor,
          ),

          const SizedBox(width: 12),

          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [

                Text(
                  title,
                  style: const TextStyle(
                    color: Colors.grey,
                    fontSize: 13,
                  ),
                ),

                const SizedBox(height: 4),

                Text(
                  value,
                  style: const TextStyle(
                    fontWeight: FontWeight.bold,
                    fontSize: 16,
                  ),
                ),

              ],
            ),
          ),
        ],
      ),
    );
  }
}