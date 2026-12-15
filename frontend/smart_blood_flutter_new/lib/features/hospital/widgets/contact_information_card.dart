import 'package:flutter/material.dart';
import '../models/hospital_model.dart';

class ContactInformationCard extends StatelessWidget {
  final HospitalModel hospital;

  const ContactInformationCard({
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
                  Icons.contact_phone,
                  color: Color(0xffC62828),
                ),
                SizedBox(width: 10),
                Text(
                  "Contact Information",
                  style: TextStyle(
                    fontSize: 18,
                    fontWeight: FontWeight.bold,
                  ),
                ),
              ],
            ),

            const SizedBox(height: 20),

            _infoTile(
              Icons.location_on,
              "Address",
              "${hospital.address}, ${hospital.city}, "
                  "${hospital.district}, ${hospital.state} - ${hospital.pincode}",
            ),

            const Divider(),

            _infoTile(
              Icons.phone,
              "Phone",
              hospital.phoneNumber,
            ),

            const Divider(),

            _infoTile(
              Icons.email,
              "Email",
              hospital.email,
            ),

            const Divider(),

            _infoTile(
              Icons.access_time,
              "Availability",
              hospital.is24x7Available
                  ? "24 × 7 Available"
                  : "Working Hours",
            ),
          ],
        ),
      ),
    );
  }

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
      subtitle: Text(value),
    );
  }
}