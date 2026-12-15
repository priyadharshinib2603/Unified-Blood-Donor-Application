import 'package:flutter/material.dart';

import '../models/emergency_request_model.dart';

class EmergencyInformationCard extends StatelessWidget {
  final EmergencyRequestModel request;

  const EmergencyInformationCard({
    super.key,
    required this.request,
  });

  Color _priorityColor() {
    switch (request.urgencyLevel.toUpperCase()) {
      case "CRITICAL":
        return Colors.red;

      case "HIGH":
        return Colors.orange;

      case "MEDIUM":
        return Colors.amber;

      default:
        return Colors.green;
    }
  }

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
                  Icons.warning_amber_rounded,
                  color: Color(0xffC62828),
                ),

                SizedBox(width: 10),

                Text(
                  "Emergency Information",
                  style: TextStyle(
                    fontSize: 18,
                    fontWeight: FontWeight.bold,
                  ),
                ),

              ],
            ),

            const SizedBox(height: 20),

            _infoTile(
              Icons.priority_high,
              "Priority",
                request.urgencyLevel,
              valueColor: _priorityColor(),
            ),

            const Divider(),

            _infoTile(
              Icons.bloodtype,
              "Blood Group",
              request.bloodGroup,
            ),

            const Divider(),

            _infoTile(
              Icons.opacity,
              "Units Required",
              "${request.unitsRequired} Unit(s)",
            ),

            const Divider(),

            _infoTile(
              Icons.schedule,
              "Required Before",
              request.requiredBefore,
            ),

            const Divider(),

            _infoTile(
              Icons.calendar_today,
              "Request Created",
              request.createdAt,
            ),

            const Divider(),

            _infoTile(
              Icons.info_outline,
              "Current Status",
              request.status,
              valueColor: Colors.green,
            ),

          ],
        ),
      ),
    );
  }

  Widget _infoTile(
      IconData icon,
      String title,
      String value, {
        Color valueColor = Colors.black,
      }) {
    return ListTile(
      contentPadding: EdgeInsets.zero,

      leading: Icon(
        icon,
        color: const Color(0xffC62828),
      ),

      title: Text(title),

      subtitle: Text(
        value,
        style: TextStyle(
          fontWeight: FontWeight.bold,
          color: valueColor,
        ),
      ),
    );
  }
}