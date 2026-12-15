import 'package:flutter/material.dart';
import 'package:url_launcher/url_launcher.dart';

import '../models/hospital_model.dart';

class HospitalDetailScreen extends StatelessWidget {
  final HospitalModel hospital;

  const HospitalDetailScreen({
    super.key,
    required this.hospital,
  });

  Future<void> _callHospital() async {
    final Uri uri = Uri.parse("tel:${hospital.phoneNumber}");

    if (await canLaunchUrl(uri)) {
      await launchUrl(uri);
    }
  }

  Future<void> _emailHospital() async {
    final Uri uri = Uri.parse(
      "mailto:${hospital.email}",
    );

    if (await canLaunchUrl(uri)) {
      await launchUrl(uri);
    }
  }

  Future<void> _openMap() async {
    final Uri uri = Uri.parse(
      "https://www.google.com/maps/search/?api=1&query=${hospital.latitude},${hospital.longitude}",
    );

    if (await canLaunchUrl(uri)) {
      await launchUrl(uri);
    }
  }

  Widget buildTile(
      IconData icon,
      String title,
      String value,
      ) {
    return ListTile(
      leading: Icon(icon, color: Colors.red),
      title: Text(title),
      subtitle: Text(value),
    );
  }

  Widget buildFacility(
      String title,
      bool available,
      ) {
    return Card(
      child: ListTile(
        leading: Icon(
          available
              ? Icons.check_circle
              : Icons.cancel,
          color:
          available ? Colors.green : Colors.red,
        ),
        title: Text(title),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text(hospital.hospitalName),
      ),
      body: ListView(
        padding: const EdgeInsets.all(16),
        children: [

          Card(
            elevation: 3,
            child: Padding(
              padding: const EdgeInsets.all(20),
              child: Column(
                children: [

                  const CircleAvatar(
                    radius: 42,
                    backgroundColor:
                    Color(0xffFCE4EC),
                    child: Icon(
                      Icons.local_hospital,
                      size: 42,
                      color: Colors.red,
                    ),
                  ),

                  const SizedBox(height: 15),

                  Text(
                    hospital.hospitalName,
                    style: const TextStyle(
                      fontSize: 22,
                      fontWeight: FontWeight.bold,
                    ),
                    textAlign: TextAlign.center,
                  ),

                  const SizedBox(height: 8),

                  Chip(
                    label:
                    Text(hospital.hospitalType),
                  ),

                  const SizedBox(height: 10),

                  Row(
                    mainAxisAlignment:
                    MainAxisAlignment.center,
                    children: [

                      const Icon(
                        Icons.star,
                        color: Colors.amber,
                      ),

                      const SizedBox(width: 5),

                      Text(
                        hospital.hospitalRating
                            .toStringAsFixed(1),
                      ),
                    ],
                  )
                ],
              ),
            ),
          ),

          const SizedBox(height: 20),

          buildTile(
            Icons.location_on,
            "Address",
            "${hospital.address}, ${hospital.city}, ${hospital.district}, ${hospital.state} - ${hospital.pincode}",
          ),

          buildTile(
            Icons.phone,
            "Phone",
            hospital.phoneNumber,
          ),

          buildTile(
            Icons.local_phone,
            "Emergency Contact",
            hospital.emergencyContact,
          ),

          buildTile(
            Icons.email,
            "Email",
            hospital.email,
          ),

          buildTile(
            Icons.app_registration,
            "Registration Number",
            hospital.registrationNumber,
          ),

          buildTile(
            Icons.verified_user,
            "License Number",
            hospital.licenseNumber,
          ),

          const SizedBox(height: 20),

          const Text(
            "Facilities",
            style: TextStyle(
              fontWeight: FontWeight.bold,
              fontSize: 18,
            ),
          ),

          const SizedBox(height: 10),

          buildFacility(
            "Blood Bank",
            hospital.bloodBankAvailable,
          ),

          buildFacility(
            "Emergency",
            hospital.emergencyAvailable,
          ),

          buildFacility(
            "Trauma Center",
            hospital.traumaCenter,
          ),

          buildFacility(
            "ICU",
            hospital.icuAvailable,
          ),

          buildFacility(
            "Organ Donation",
            hospital.organDonationCenter,
          ),

          buildFacility(
            "Accepts Emergency Requests",
            hospital.acceptsEmergencyRequests,
          ),

          buildFacility(
            "24×7 Available",
            hospital.is24x7Available,
          ),

          const SizedBox(height: 20),

          const Text(
            "Hospital Capacity",
            style: TextStyle(
              fontWeight: FontWeight.bold,
              fontSize: 18,
            ),
          ),

          Card(
            child: Column(
              children: [

                ListTile(
                  title: const Text(
                    "Total Beds",
                  ),
                  trailing:
                  Text("${hospital.totalBeds}"),
                ),

                ListTile(
                  title: const Text(
                    "ICU Beds",
                  ),
                  trailing:
                  Text("${hospital.icuBeds}"),
                ),

                ListTile(
                  title: const Text(
                    "Blood Storage",
                  ),
                  trailing: Text(
                    "${hospital.bloodStorageCapacity}",
                  ),
                ),
              ],
            ),
          ),

          const SizedBox(height: 20),

          const Text(
            "Statistics",
            style: TextStyle(
              fontWeight: FontWeight.bold,
              fontSize: 18,
            ),
          ),

          Card(
            child: Column(
              children: [

                ListTile(
                  title: const Text(
                      "Blood Requests"),
                  trailing: Text(
                      "${hospital.totalBloodRequests}"),
                ),

                ListTile(
                  title: const Text(
                      "Successful Matches"),
                  trailing: Text(
                      "${hospital.successfulMatches}"),
                ),

                ListTile(
                  title: const Text(
                      "Average Response"),
                  trailing: Text(
                      "${hospital.averageResponseTimeMinutes} mins"),
                ),

                ListTile(
                  title: const Text(
                      "AI Priority Score"),
                  trailing: Text(
                    hospital.aiPriorityScore
                        .toStringAsFixed(1),
                  ),
                ),
              ],
            ),
          ),

          const SizedBox(height: 20),

          ElevatedButton.icon(
            onPressed: _callHospital,
            icon: const Icon(Icons.call),
            label: const Text("Call Hospital"),
          ),

          const SizedBox(height: 10),

          ElevatedButton.icon(
            onPressed: _emailHospital,
            icon: const Icon(Icons.email),
            label: const Text("Send Email"),
          ),

          const SizedBox(height: 10),

          ElevatedButton.icon(
            onPressed: _openMap,
            icon: const Icon(Icons.map),
            label:
            const Text("Open in Google Maps"),
          ),

          const SizedBox(height: 30),
        ],
      ),
    );
  }
}