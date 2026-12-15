import 'package:flutter/material.dart';

import '../models/donor_profile_model.dart';
import '../services/donor_service.dart';

class DonorListScreen extends StatefulWidget {
  const DonorListScreen({super.key});

  @override
  State<DonorListScreen> createState() =>
      _DonorListScreenState();
}

class _DonorListScreenState
    extends State<DonorListScreen> {

  final DonorService donorService =
  DonorService();

  List<DonorProfileModel> donors = [];

  bool isLoading = true;

  @override
  void initState() {
    super.initState();

    loadDonors();
  }

  Future<void> loadDonors() async {
    try {
      final data = await donorService.getAllDonors();

      setState(() {
        donors = data;

        isLoading = false;
      });
    } catch (e) {
      setState(() {
        isLoading = false;
      });

      print(e);
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(

      appBar: AppBar(
        title: const Text("Find Donors"),
        backgroundColor: Colors.red,
        foregroundColor: Colors.white,
      ),

      body: isLoading

          ? const Center(
        child: CircularProgressIndicator(),
      )

          : ListView.builder(

        itemCount: donors.length,

        itemBuilder: (context, index) {
          final donor = donors[index];

          return Card(

            margin: const EdgeInsets.symmetric(
              horizontal: 12,
              vertical: 8,
            ),

            child: ListTile(

              leading: CircleAvatar(
                backgroundColor: Colors.red,
                child: Text(
                  donor.bloodGroup,
                  style: const TextStyle(
                    color: Colors.white,
                    fontSize: 12,
                  ),
                ),
              ),

              title: Text(donor.fullName),

              subtitle: Text(
                "${donor.city}\n${donor.phoneNumber}",
              ),

              isThreeLine: true,

              trailing: Icon(
                donor.eligible
                    ? Icons.check_circle
                    : Icons.cancel,
                color: donor.eligible
                    ? Colors.green
                    : Colors.red,
              ),

            ),

          );
        },

      ),

    );
  }
}