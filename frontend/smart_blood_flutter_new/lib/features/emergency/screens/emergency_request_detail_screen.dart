import 'package:flutter/material.dart';

import '../../hospital/widgets/donation_guidelines_card.dart';

import '../models/emergency_request_model.dart';

import '../widgets/emergency_information_card.dart';
import '../widgets/hospital_information_card.dart';
import '../widgets/patient_information_card.dart';
import '../widgets/respond_request_card.dart';

class EmergencyRequestDetailScreen extends StatelessWidget {

  final EmergencyRequestModel request;
  final int donorId;

  const EmergencyRequestDetailScreen({
    super.key,
    required this.request,
    required this.donorId,
  });

  @override
  Widget build(BuildContext context) {

    return Scaffold(

      backgroundColor: const Color(0xffF7F7F7),

      appBar: AppBar(
        title: const Text(
          "Emergency Request",
        ),

        centerTitle: true,

        backgroundColor: const Color(0xffC62828),

        foregroundColor: Colors.white,
      ),

      body: SafeArea(

        child: SingleChildScrollView(

          padding: const EdgeInsets.all(16),

          child: Column(
            children: [

              PatientInformationCard(
                request: request,
              ),

              const SizedBox(height: 16),

              HospitalInformationCard(
                request: request,
              ),

              const SizedBox(height: 16),

              EmergencyInformationCard(
                request: request,
              ),

              const SizedBox(height: 16),

              const DonationGuidelinesCard(),

              const SizedBox(height: 20),

              RespondRequestCard(
                request: request,
                donorId: donorId,
              ),

              const SizedBox(height: 20),
            ],
          ),
        ),
      ),
    );
  }
}