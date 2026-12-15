import 'package:flutter/material.dart';
import 'package:smart_blood_flutter_new/features/donors/widgets/eligibility_card.dart';
import 'package:smart_blood_flutter_new/features/donors/widgets/guideline_card.dart';
import 'package:smart_blood_flutter_new/features/hospital/screens/hospital_list_screen.dart';
import 'package:smart_blood_flutter_new/features/donors/models/donor_profile_model.dart';
import 'package:smart_blood_flutter_new/features/donors/services/donor_profile_api_service.dart';

class DonateBloodScreen extends StatefulWidget {
  const DonateBloodScreen({super.key});

  @override
  State<DonateBloodScreen> createState() =>
      _DonateBloodScreenState();
}

class _DonateBloodScreenState extends State<DonateBloodScreen> {
  final DonorProfileApiService _profileService =
  DonorProfileApiService();

  DonorProfileModel? donor;

  bool isLoading = true;
  @override
  void initState() {
    super.initState();
    loadDonor();
  }

  Future<void> loadDonor() async {
    try {
      donor = await _profileService.getProfile();
    } catch (e) {
      debugPrint(e.toString());
    }

    if (mounted) {
      setState(() {
        isLoading = false;
      });
    }
  }
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xffF7F7F7),

      appBar: AppBar(
        backgroundColor: const Color(0xffC62828),
        foregroundColor: Colors.white,
        elevation: 0,
        centerTitle: true,
        title: const Text(
          "Donate Blood",
          style: TextStyle(
            fontWeight: FontWeight.bold,
          ),
        ),
      ),
      body: isLoading
          ? const Center(
        child: CircularProgressIndicator(
          color: Color(0xffC62828),
        ),
      )
          : SafeArea(
        child: SingleChildScrollView(
          padding: const EdgeInsets.all(20),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [

              //==========================
              // Welcome Card
              //==========================

              Container(
                width: double.infinity,
                padding: const EdgeInsets.all(20),
                decoration: BoxDecoration(
                  color: Colors.white,
                  borderRadius: BorderRadius.circular(20),
                  boxShadow: const [
                    BoxShadow(
                      color: Colors.black12,
                      blurRadius: 5,
                    ),
                  ],
                ),
                child: const Column(
                  children: [

                    CircleAvatar(
                      radius: 35,
                      backgroundColor: Color(0xffFDECEA),
                      child: Icon(
                        Icons.favorite,
                        color: Color(0xffC62828),
                        size: 40,
                      ),
                    ),

                    SizedBox(height: 15),

                    Text(
                      "Become a Lifesaver",
                      style: TextStyle(
                        fontSize: 22,
                        fontWeight: FontWeight.bold,
                      ),
                    ),

                    SizedBox(height: 10),

                    Text(
                      "Every blood donation can save up to three lives. Your contribution helps patients during surgeries, emergencies, and critical treatments. Thank you for choosing to make a difference.",
                      textAlign: TextAlign.center,
                      style: TextStyle(
                        color: Colors.grey,
                        height: 1.5,
                      ),
                    ),
                  ],
                ),
              ),

              const SizedBox(height: 20),

              //==========================
              // Eligibility Card
              //==========================

              EligibilityCard(
                donor: donor!,
              ),

              const SizedBox(height: 20),

              //==========================
              // Donation Guidelines
              //==========================

              const GuidelineCard(),

              const SizedBox(height: 30),

              //==========================
              // Continue Button
              //==========================

              SizedBox(
                width: double.infinity,
                height: 55,
                child: ElevatedButton(
                  onPressed: () {
                    Navigator.push(
                      context,
                      MaterialPageRoute(
                        builder: (_) => const HospitalListScreen(
                          isDonor: true,
                        )
                      ),
                    );
                  },
                  style: ElevatedButton.styleFrom(
                    backgroundColor: const Color(0xffC62828),
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(15),
                    ),
                  ),
                  child: const Text(
                    "View Donation Centers",
                    style: TextStyle(
                      fontSize: 18,
                      color: Colors.white,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                ),
              ),

              const SizedBox(height: 20),
            ],
          ),
        ),
      ),
    );
  }
}