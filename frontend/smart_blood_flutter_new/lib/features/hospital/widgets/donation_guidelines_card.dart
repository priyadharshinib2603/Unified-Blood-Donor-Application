import 'package:flutter/material.dart';

class DonationGuidelinesCard extends StatelessWidget {
  const DonationGuidelinesCard({super.key});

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
                  Icons.volunteer_activism,
                  color: Color(0xffC62828),
                ),

                SizedBox(width: 10),

                Text(
                  "Donation Guidelines",
                  style: TextStyle(
                    fontSize: 18,
                    fontWeight: FontWeight.bold,
                  ),
                ),

              ],
            ),

            const SizedBox(height: 20),

            _guideline(
              Icons.badge,
              "Carry a valid Government ID proof.",
            ),

            const Divider(),

            _guideline(
              Icons.restaurant,
              "Eat a healthy meal before donating blood.",
            ),

            const Divider(),

            _guideline(
              Icons.water_drop,
              "Drink plenty of water before and after donation.",
            ),

            const Divider(),

            _guideline(
              Icons.hotel,
              "Get at least 8 hours of sleep before donating.",
            ),

            const Divider(),

            _guideline(
              Icons.favorite,
              "You must be at least 18 years old.",
            ),

            const Divider(),

            _guideline(
              Icons.monitor_weight,
              "Your weight should be at least 50 kg.",
            ),

            const Divider(),

            _guideline(
              Icons.smoke_free,
              "Avoid alcohol and smoking before donation.",
            ),

          ],
        ),
      ),
    );
  }

  Widget _guideline(
      IconData icon,
      String title,
      ) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 10),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [

          Icon(
            icon,
            color: const Color(0xffC62828),
          ),

          const SizedBox(width: 12),

          Expanded(
            child: Text(
              title,
              style: const TextStyle(
                fontSize: 15,
                height: 1.5,
              ),
            ),
          ),

        ],
      ),
    );
  }
}
