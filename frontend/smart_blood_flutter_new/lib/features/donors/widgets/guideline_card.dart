import 'package:flutter/material.dart';

class GuidelineCard extends StatelessWidget {
  const GuidelineCard({super.key});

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
      child: const Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [

          Row(
            children: [

              Icon(
                Icons.info,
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

          SizedBox(height: 20),

          _GuidelineItem(
            icon: Icons.restaurant,
            title: "Eat a healthy meal before donating.",
          ),

          Divider(),

          _GuidelineItem(
            icon: Icons.water_drop,
            title: "Drink plenty of water before and after donation.",
          ),

          Divider(),

          _GuidelineItem(
            icon: Icons.badge,
            title: "Carry a valid Government ID proof.",
          ),

          Divider(),

          _GuidelineItem(
            icon: Icons.hotel,
            title: "Get at least 8 hours of sleep before donation.",
          ),

          Divider(),

          _GuidelineItem(
            icon: Icons.smoke_free,
            title: "Avoid alcohol and smoking before donating.",
          ),

        ],
      ),
    );
  }
}

class _GuidelineItem extends StatelessWidget {
  final IconData icon;
  final String title;

  const _GuidelineItem({
    required this.icon,
    required this.title,
  });

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 8),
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