import 'package:flutter/material.dart';

import '../models/hospital_model.dart';

class HospitalCard extends StatelessWidget {
  final HospitalModel hospital;
  final VoidCallback onTap;

  const HospitalCard({
    super.key,
    required this.hospital,
    required this.onTap,
  });

  Color _statusColor() {
    switch (hospital.hospitalStatus.toUpperCase()) {
      case "ACTIVE":
        return Colors.green;
      case "INACTIVE":
        return Colors.red;
      case "UNDER_REVIEW":
        return Colors.orange;
      default:
        return Colors.grey;
    }
  }

  Color _verificationColor() {
    switch (hospital.verificationStatus.toUpperCase()) {
      case "VERIFIED":
        return Colors.green;
      case "PENDING":
        return Colors.orange;
      case "REJECTED":
        return Colors.red;
      default:
        return Colors.grey;
    }
  }

  Color _typeColor() {
    switch (hospital.hospitalType.toUpperCase()) {
      case "GOVERNMENT":
        return Colors.green;
      case "PRIVATE":
        return Colors.blue;
      case "TRUST":
        return Colors.orange;
      case "MEDICAL_COLLEGE":
        return Colors.purple;
      default:
        return Colors.grey;
    }
  }

  Widget _facilityChip(
      IconData icon,
      String label,
      bool available,
      ) {
    return Chip(
      visualDensity: VisualDensity.compact,
      avatar: Icon(
        icon,
        size: 16,
        color: available ? Colors.green : Colors.red,
      ),
      label: Text(
        label,
        style: const TextStyle(fontSize: 11),
      ),
      backgroundColor:
      available ? Colors.green.shade50 : Colors.red.shade50,
    );
  }

  @override
  Widget build(BuildContext context) {
    return Card(
      elevation: 4,
      margin: const EdgeInsets.symmetric(
        horizontal: 16,
        vertical: 8,
      ),
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(18),
      ),
      child: InkWell(
        borderRadius: BorderRadius.circular(18),
        onTap: onTap,
        child: Padding(
          padding: const EdgeInsets.all(16),
          child: Column(
            crossAxisAlignment:
            CrossAxisAlignment.start,
            children: [

              Row(
                children: [

                  CircleAvatar(
                    radius: 28,
                    backgroundColor: Colors.red.shade100,
                    child: const Icon(
                      Icons.local_hospital,
                      color: Colors.red,
                      size: 30,
                    ),
                  ),

                  const SizedBox(width: 15),

                  Expanded(
                    child: Column(
                      crossAxisAlignment:
                      CrossAxisAlignment.start,
                      children: [

                        Text(
                          hospital.hospitalName,
                          style: const TextStyle(
                            fontSize: 18,
                            fontWeight:
                            FontWeight.bold,
                          ),
                        ),

                        const SizedBox(height: 4),

                        Text(
                          "${hospital.city}, ${hospital.district}",
                          style: TextStyle(
                            color:
                            Colors.grey.shade700,
                          ),
                        ),
                      ],
                    ),
                  ),
                ],
              ),

              const SizedBox(height: 15),

              Wrap(
                spacing: 8,
                runSpacing: 8,
                children: [

                  Chip(
                    label:
                    Text(hospital.hospitalType),
                    backgroundColor:
                    _typeColor().withOpacity(.15),
                  ),

                  Chip(
                    avatar: const Icon(
                      Icons.star,
                      color: Colors.amber,
                      size: 18,
                    ),
                    label: Text(
                      hospital.hospitalRating
                          .toStringAsFixed(1),
                    ),
                  ),

                  Chip(
                    label: Text(
                      hospital.hospitalStatus,
                    ),
                    backgroundColor:
                    _statusColor()
                        .withOpacity(.15),
                  ),

                  Chip(
                    avatar: Icon(
                      Icons.verified,
                      color:
                      _verificationColor(),
                      size: 18,
                    ),
                    label: Text(
                      hospital
                          .verificationStatus,
                    ),
                    backgroundColor:
                    _verificationColor()
                        .withOpacity(.15),
                  ),
                ],
              ),

              const SizedBox(height: 12),

              Wrap(
                spacing: 8,
                runSpacing: 8,
                children: [

                  _facilityChip(
                    Icons.bloodtype,
                    "Blood Bank",
                    hospital.bloodBankAvailable,
                  ),

                  _facilityChip(
                    Icons.emergency,
                    "Emergency",
                    hospital.emergencyAvailable,
                  ),

                  _facilityChip(
                    Icons.access_time,
                    "24×7",
                    hospital.is24x7Available,
                  ),

                  _facilityChip(
                    Icons.monitor_heart,
                    "ICU",
                    hospital.icuAvailable,
                  ),
                ],
              ),

              const SizedBox(height: 15),

              Row(
                children: [

                  const Icon(
                    Icons.phone,
                    size: 18,
                  ),

                  const SizedBox(width: 6),

                  Expanded(
                    child: Text(
                      hospital.phoneNumber,
                    ),
                  ),

                  const Icon(
                    Icons.arrow_forward_ios,
                    size: 18,
                  ),
                ],
              ),
            ],
          ),
        ),
      ),
    );
  }
}