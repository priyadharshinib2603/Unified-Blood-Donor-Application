import 'package:flutter/material.dart';
import 'package:url_launcher/url_launcher.dart';

import '../models/emergency_request_model.dart';

class HospitalInformationCard extends StatelessWidget {
  final EmergencyRequestModel request;

  const HospitalInformationCard({
    super.key,
    required this.request,
  });

  // ==========================================================
  // CALL HOSPITAL
  // ==========================================================

  Future<void> _callHospital() async {
    if (request.contactPersonMobile.isEmpty) {
      return;
    }

    final Uri phoneUri = Uri(
      scheme: 'tel',
      path: request.contactPersonMobile,
    );

    if (await canLaunchUrl(phoneUri)) {
      await launchUrl(phoneUri);
    }
  }

  // ==========================================================
  // OPEN GOOGLE MAPS
  // ==========================================================
  //
  // Current EmergencyRequestModel does not contain
  // latitude / longitude / hospital address.
  //
  // So we search Google Maps using the hospital name.
  //
  // ==========================================================

  Future<void> _openGoogleMaps() async {
    final String query =
    Uri.encodeComponent(request.hospitalName);

    final Uri mapsUri = Uri.parse(
      'https://www.google.com/maps/search/?api=1&query=$query',
    );

    if (await canLaunchUrl(mapsUri)) {
      await launchUrl(
        mapsUri,
        mode: LaunchMode.externalApplication,
      );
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

            // ==================================================
            // HEADER
            // ==================================================

            const Row(
              children: [

                Icon(
                  Icons.local_hospital,
                  color: Color(0xffC62828),
                ),

                SizedBox(width: 10),

                Text(
                  "Hospital Information",
                  style: TextStyle(
                    fontSize: 18,
                    fontWeight: FontWeight.bold,
                  ),
                ),
              ],
            ),

            const SizedBox(height: 20),

            // ==================================================
            // HOSPITAL NAME
            // ==================================================

            _infoTile(
              Icons.local_hospital,
              "Hospital Name",
              request.hospitalName,
            ),

            const Divider(),

            // ==================================================
            // HOSPITAL ID
            // ==================================================

            _infoTile(
              Icons.badge,
              "Hospital ID",
              request.hospitalId.toString(),
            ),

            const Divider(),

            // ==================================================
            // CONTACT PERSON
            // ==================================================

            _infoTile(
              Icons.person,
              "Contact Person",
              request.contactPersonName,
            ),

            const Divider(),

            // ==================================================
            // CONTACT NUMBER
            // ==================================================

            _infoTile(
              Icons.phone,
              "Contact Number",
              request.contactPersonMobile,
            ),

            const SizedBox(height: 25),

            // ==================================================
            // CALL BUTTON
            // ==================================================

            SizedBox(
              width: double.infinity,
              child: ElevatedButton.icon(
                onPressed:
                request.contactPersonMobile.isEmpty
                    ? null
                    : _callHospital,
                icon: const Icon(Icons.call),
                label: const Text("Call Hospital"),
                style: ElevatedButton.styleFrom(
                  backgroundColor:
                  const Color(0xffC62828),
                  foregroundColor: Colors.white,
                  minimumSize: const Size(
                    double.infinity,
                    55,
                  ),
                  shape: RoundedRectangleBorder(
                    borderRadius:
                    BorderRadius.circular(14),
                  ),
                ),
              ),
            ),

            const SizedBox(height: 15),

            // ==================================================
            // GOOGLE MAPS BUTTON
            // ==================================================

            SizedBox(
              width: double.infinity,
              child: OutlinedButton.icon(
                onPressed: request.hospitalName.isEmpty
                    ? null
                    : _openGoogleMaps,
                icon: const Icon(
                  Icons.location_on,
                ),
                label: const Text(
                  "Open in Google Maps",
                ),
                style: OutlinedButton.styleFrom(
                  foregroundColor:
                  const Color(0xffC62828),
                  side: const BorderSide(
                    color: Color(0xffC62828),
                  ),
                  minimumSize: const Size(
                    double.infinity,
                    55,
                  ),
                  shape: RoundedRectangleBorder(
                    borderRadius:
                    BorderRadius.circular(14),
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