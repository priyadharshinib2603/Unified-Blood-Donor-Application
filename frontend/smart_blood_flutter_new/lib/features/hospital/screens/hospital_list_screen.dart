import 'package:flutter/material.dart';

import '../models/hospital_model.dart';
import '../services/hospital_api_service.dart';
import '../widgets/hospital_card.dart';
import 'donor_hospital_detail_screen.dart';
import 'hospital_detail_screen.dart';

class HospitalListScreen extends StatefulWidget {
  /// true = Donor Module
  /// false = Hospital/Admin Module
  final bool isDonor;

  const HospitalListScreen({
    super.key,
    this.isDonor = false,
  });

  @override
  State<HospitalListScreen> createState() =>
      _HospitalListScreenState();
}

class _HospitalListScreenState
    extends State<HospitalListScreen> {
  final HospitalApiService _apiService =
  HospitalApiService();

  List<HospitalModel> hospitals = [];

  bool isLoading = true;
  String? errorMessage;

  @override
  void initState() {
    super.initState();
    loadHospitals();
  }

  Future<void> loadHospitals() async {
    setState(() {
      isLoading = true;
      errorMessage = null;
    });

    try {
      final data = await _apiService.getAllHospitals();

      setState(() {
        hospitals = data;
      });
    } catch (e) {
      setState(() {
        errorMessage =
        "Unable to load hospitals.\nPlease try again.";
      });
    }

    setState(() {
      isLoading = false;
    });
  }

  void _navigateToDetails(HospitalModel hospital) {
    if (widget.isDonor) {
      Navigator.push(
        context,
        MaterialPageRoute(
          builder: (_) => DonorHospitalDetailScreen(
            hospital: hospital,
          ),
        ),
      );
    } else {
      Navigator.push(
        context,
        MaterialPageRoute(
          builder: (_) => HospitalDetailScreen(
            hospital: hospital,
          ),
        ),
      );
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text(
          widget.isDonor
              ? "Donation Centers"
              : "Hospitals",
        ),
        centerTitle: true,
      ),
      body: RefreshIndicator(
        onRefresh: loadHospitals,
        child: Builder(
          builder: (context) {
            if (isLoading) {
              return const Center(
                child: CircularProgressIndicator(),
              );
            }

            if (errorMessage != null) {
              return ListView(
                children: [
                  const SizedBox(height: 120),
                  Icon(
                    Icons.error_outline,
                    color: Colors.red.shade400,
                    size: 70,
                  ),
                  const SizedBox(height: 20),
                  Center(
                    child: Text(
                      errorMessage!,
                      textAlign: TextAlign.center,
                    ),
                  ),
                  const SizedBox(height: 20),
                  Center(
                    child: ElevatedButton(
                      onPressed: loadHospitals,
                      child: const Text("Retry"),
                    ),
                  ),
                ],
              );
            }

            if (hospitals.isEmpty) {
              return ListView(
                children: const [
                  SizedBox(height: 150),
                  Icon(
                    Icons.local_hospital_outlined,
                    size: 80,
                    color: Colors.grey,
                  ),
                  SizedBox(height: 20),
                  Center(
                    child: Text(
                      "No hospitals available",
                      style: TextStyle(
                        fontSize: 18,
                      ),
                    ),
                  ),
                ],
              );
            }

            return ListView.builder(
              physics:
              const AlwaysScrollableScrollPhysics(),
              itemCount: hospitals.length,
              itemBuilder: (context, index) {
                final hospital = hospitals[index];

                return HospitalCard(
                  hospital: hospital,
                  onTap: () => _navigateToDetails(hospital),
                );
              },
            );
          },
        ),
      ),
    );
  }
}