import 'package:flutter/material.dart';

import '../models/blood_bank_model.dart';

class BloodBankCard extends StatelessWidget {
  final BloodBankModel bank;
  final VoidCallback onTap;

  const BloodBankCard({
    super.key,
    required this.bank,
    required this.onTap,
  });

  Color _typeColor() {
    switch (bank.bloodBankType) {
      case "GOVERNMENT":
        return Colors.green;
      case "PRIVATE":
        return Colors.blue;
      case "RED_CROSS":
        return Colors.red;
      case "CHARITABLE":
        return Colors.orange;
      case "HOSPITAL_BASED":
        return Colors.purple;
      default:
        return Colors.grey;
    }
  }

  @override
  Widget build(BuildContext context) {
    return InkWell(
      borderRadius: BorderRadius.circular(18),
      onTap: onTap,
      child: Card(
        margin: const EdgeInsets.symmetric(
          horizontal: 16,
          vertical: 8,
        ),
        elevation: 4,
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(18),
        ),
        child: Padding(
          padding: const EdgeInsets.all(16),
          child: Column(
            crossAxisAlignment:
            CrossAxisAlignment.start,
            children: [

              Row(
                children: [

                  CircleAvatar(
                    radius: 26,
                    backgroundColor:
                    Colors.red.shade50,
                    child: const Icon(
                      Icons.bloodtype,
                      color: Colors.red,
                    ),
                  ),

                  const SizedBox(width: 14),

                  Expanded(
                    child: Text(
                      bank.bloodBankName,
                      style: const TextStyle(
                        fontSize: 19,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                  ),

                ],
              ),

              const SizedBox(height: 16),

              Row(
                children: [

                  const Icon(
                    Icons.location_on,
                    color: Colors.red,
                    size: 18,
                  ),

                  const SizedBox(width: 5),

                  Expanded(
                    child: Text(
                      "${bank.city}, ${bank.state}",
                    ),
                  ),
                ],
              ),

              const SizedBox(height: 10),

              Row(
                children: [

                  Chip(
                    backgroundColor:
                    _typeColor().withOpacity(.12),
                    label: Text(
                      bank.bloodBankType,
                      style: TextStyle(
                        color: _typeColor(),
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                  ),

                  const Spacer(),

                  const Icon(
                    Icons.star,
                    color: Colors.amber,
                    size: 18,
                  ),

                  Text(
                    bank.bloodBankRating
                        .toStringAsFixed(1),
                  ),
                ],
              ),

              const Divider(),

              Row(
                children: [

                  const Icon(
                    Icons.phone,
                    size: 18,
                    color: Colors.red,
                  ),

                  const SizedBox(width: 6),

                  Text(bank.phoneNumber),

                  const Spacer(),

                  const Icon(
                    Icons.arrow_forward_ios,
                    size: 16,
                    color: Colors.grey,
                  ),

                ],
              )

            ],
          ),
        ),
      ),
    );
  }
}