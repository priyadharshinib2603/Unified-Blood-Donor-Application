import 'package:flutter/material.dart';
import 'package:url_launcher/url_launcher.dart';

import '../models/hospital_model.dart';

class HospitalActionButtons extends StatelessWidget {
  final HospitalModel hospital;

  const HospitalActionButtons({
    super.key,
    required this.hospital,
  });

  Future<void> _callHospital() async {
    final Uri phoneUri = Uri(
      scheme: 'tel',
      path: hospital.phoneNumber,
    );

    if (await canLaunchUrl(phoneUri)) {
      await launchUrl(phoneUri);
    }
  }

  Future<void> _emailHospital() async {
    final Uri emailUri = Uri(
      scheme: 'mailto',
      path: hospital.email,
    );

    if (await canLaunchUrl(emailUri)) {
      await launchUrl(emailUri);
    }
  }

  Future<void> _openGoogleMaps() async {
    final Uri mapsUri = Uri.parse(
      "https://www.google.com/maps/search/?api=1&query="
          "${hospital.latitude},${hospital.longitude}",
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
    return Column(
      children: [

        SizedBox(
          width: double.infinity,
          child: ElevatedButton.icon(
            onPressed: _callHospital,
            icon: const Icon(Icons.call),
            label: const Text("Call Hospital"),
            style: ElevatedButton.styleFrom(
              backgroundColor: const Color(0xffC62828),
              foregroundColor: Colors.white,
              minimumSize: const Size(double.infinity, 55),
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(14),
              ),
            ),
          ),
        ),

        const SizedBox(height: 12),

        SizedBox(
          width: double.infinity,
          child: ElevatedButton.icon(
            onPressed: _emailHospital,
            icon: const Icon(Icons.email),
            label: const Text("Send Email"),
            style: ElevatedButton.styleFrom(
              backgroundColor: Colors.blue,
              foregroundColor: Colors.white,
              minimumSize: const Size(double.infinity, 55),
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(14),
              ),
            ),
          ),
        ),

        const SizedBox(height: 12),

        SizedBox(
          width: double.infinity,
          child: OutlinedButton.icon(
            onPressed: _openGoogleMaps,
            icon: const Icon(Icons.location_on),
            label: const Text("Open in Google Maps"),
            style: OutlinedButton.styleFrom(
              foregroundColor: const Color(0xffC62828),
              side: const BorderSide(
                color: Color(0xffC62828),
              ),
              minimumSize: const Size(double.infinity, 55),
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(14),
              ),
            ),
          ),
        ),
      ],
    );
  }
}