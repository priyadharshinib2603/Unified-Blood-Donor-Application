import 'package:flutter/material.dart';

import '../models/hospital_model.dart';
import '../widgets/blood_donation_information_card.dart';
import '../widgets/contact_information_card.dart';
import '../widgets/donation_guidelines_card.dart';
import '../widgets/hospital_action_buttons.dart';
import '../widgets/hospital_header_card.dart';

class DonorHospitalDetailScreen extends StatelessWidget {
  final HospitalModel hospital;

  const DonorHospitalDetailScreen({
    super.key,
    required this.hospital,
  });

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xffF7F7F7),

      appBar: AppBar(
        title: const Text("Hospital Details"),
        centerTitle: true,
        backgroundColor: const Color(0xffC62828),
        foregroundColor: Colors.white,
        elevation: 0,
      ),

      body: SafeArea(
        child: SingleChildScrollView(
          padding: const EdgeInsets.all(16),
          child: Column(
            children: [

              /// Hospital Header
              HospitalHeaderCard(
                hospital: hospital,
              ),

              const SizedBox(height: 16),

              /// Contact Information
              ContactInformationCard(
                hospital: hospital,
              ),

              const SizedBox(height: 16),

              /// Blood Donation Information
              BloodDonationInformationCard(
                hospital: hospital,
              ),

              const SizedBox(height: 16),

              /// Donation Guidelines
              const DonationGuidelinesCard(),

              const SizedBox(height: 20),

              /// Action Buttons
              HospitalActionButtons(
                hospital: hospital,
              ),

              const SizedBox(height: 25),
            ],
          ),
        ),
      ),
    );
  }
}