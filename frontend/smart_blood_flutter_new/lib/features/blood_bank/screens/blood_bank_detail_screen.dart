import 'package:flutter/material.dart';
import 'package:url_launcher/url_launcher.dart';

import '../models/blood_bank_model.dart';

class BloodBankDetailScreen extends StatelessWidget {
  final BloodBankModel bank;

  const BloodBankDetailScreen({
    super.key,
    required this.bank,
  });

  // ==========================
  // Call Blood Bank
  // ==========================
  Future<void> _callBloodBank() async {
    final Uri uri = Uri.parse("tel:${bank.phoneNumber}");

    if (await canLaunchUrl(uri)) {
      await launchUrl(uri);
    } else {
      throw Exception("Could not launch phone dialer");
    }
  }

  // ==========================
  // Send Email
  // ==========================
  Future<void> _emailBloodBank() async {
    final Uri uri = Uri.parse(
      "mailto:${bank.email}?subject=Blood Requirement",
    );

    if (await canLaunchUrl(uri)) {
      await launchUrl(uri);
    } else {
      throw Exception("Could not launch email app");
    }
  }

  // ==========================
  // Open Google Maps
  // ==========================
  Future<void> _openGoogleMaps() async {
    final Uri uri = Uri.parse(
      "https://www.google.com/maps/search/?api=1&query=${bank.latitude},${bank.longitude}",
    );

    if (await canLaunchUrl(uri)) {
      await launchUrl(
        uri,
        mode: LaunchMode.externalApplication,
      );
    } else {
      throw Exception("Could not open Google Maps");
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text(bank.bloodBankName),
        centerTitle: true,
      ),
      body: ListView(
        padding: const EdgeInsets.all(16),
        children: [

          Card(
            elevation: 3,
            shape: RoundedRectangleBorder(
              borderRadius: BorderRadius.circular(15),
            ),
            child: Padding(
              padding: const EdgeInsets.all(12),
              child: Column(
                children: [

                  ListTile(
                    leading: const Icon(
                      Icons.local_hospital,
                      color: Colors.red,
                    ),
                    title: const Text("Blood Bank"),
                    subtitle: Text(bank.bloodBankName),
                  ),

                  const Divider(),

                  ListTile(
                    leading: const Icon(Icons.category),
                    title: const Text("Type"),
                    subtitle: Text(bank.bloodBankType),
                  ),

                  const Divider(),

                  ListTile(
                    leading: const Icon(Icons.location_on),
                    title: const Text("Address"),
                    subtitle: Text(
                      "${bank.address}\n${bank.city}, ${bank.district}, ${bank.state} - ${bank.pincode}",
                    ),
                  ),

                  const Divider(),

                  ListTile(
                    leading: const Icon(Icons.phone),
                    title: const Text("Phone"),
                    subtitle: Text(bank.phoneNumber),
                  ),

                  const Divider(),

                  ListTile(
                    leading: const Icon(Icons.email),
                    title: const Text("Email"),
                    subtitle: Text(bank.email),
                  ),

                  const Divider(),

                  ListTile(
                    leading: const Icon(Icons.star),
                    title: const Text("Rating"),
                    subtitle: Text(
                      bank.bloodBankRating.toStringAsFixed(1),
                    ),
                  ),

                  const Divider(),

                  ListTile(
                    leading: const Icon(Icons.priority_high),
                    title: const Text("AI Priority Score"),
                    subtitle: Text(
                      bank.aiPriorityScore.toStringAsFixed(1),
                    ),
                  ),

                  const Divider(),

                  ListTile(
                    leading: const Icon(Icons.warning),
                    title: const Text("Emergency Level"),
                    subtitle: Text(
                      bank.emergencyLevel.toString(),
                    ),
                  ),

                  const SizedBox(height: 20),

                  Row(
                    children: [

                      Expanded(
                        child: ElevatedButton.icon(
                          onPressed: _callBloodBank,
                          icon: const Icon(Icons.call),
                          label: const Text("Call"),
                        ),
                      ),

                      const SizedBox(width: 10),

                      Expanded(
                        child: ElevatedButton.icon(
                          onPressed: _openGoogleMaps,
                          icon: const Icon(Icons.map),
                          label: const Text("Navigate"),
                        ),
                      ),

                    ],
                  ),

                  const SizedBox(height: 12),

                  SizedBox(
                    width: double.infinity,
                    child: OutlinedButton.icon(
                      onPressed: _emailBloodBank,
                      icon: const Icon(Icons.email),
                      label: const Text("Send Email"),
                    ),
                  ),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }
}