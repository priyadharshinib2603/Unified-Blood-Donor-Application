import 'package:flutter/material.dart';
import '../models/hospital_model.dart';

class HospitalHeaderCard extends StatelessWidget {
  final HospitalModel hospital;

  const HospitalHeaderCard({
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
          children: [

            const CircleAvatar(
              radius: 40,
              backgroundColor: Color(0xffFDECEA),
              child: Icon(
                Icons.local_hospital,
                color: Color(0xffC62828),
                size: 42,
              ),
            ),

            const SizedBox(height: 15),

            Text(
              hospital.hospitalName,
              textAlign: TextAlign.center,
              style: const TextStyle(
                fontSize: 22,
                fontWeight: FontWeight.bold,
              ),
            ),

            const SizedBox(height: 10),

            Chip(
              label: Text(hospital.hospitalType),
            ),

            const SizedBox(height: 12),

            Row(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [

                const Icon(
                  Icons.star,
                  color: Colors.amber,
                ),

                const SizedBox(width: 5),

                Text(
                  hospital.hospitalRating.toStringAsFixed(1),
                  style: const TextStyle(
                    fontWeight: FontWeight.bold,
                  ),
                ),

              ],
            ),

          ],
        ),
      ),
    );
  }
}