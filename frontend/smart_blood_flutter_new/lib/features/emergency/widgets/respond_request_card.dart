import 'package:flutter/material.dart';

import '../models/emergency_request_model.dart';
import 'response_confirmation_dialog.dart';

class RespondRequestCard extends StatelessWidget {
  final EmergencyRequestModel request;
  final int donorId;

  const RespondRequestCard({
    super.key,
    required this.request,
    required this.donorId,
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
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // ==================================================
            // TITLE
            // ==================================================

            const Row(
              children: [
                Icon(
                  Icons.volunteer_activism,
                  color: Color(0xffC62828),
                ),
                SizedBox(width: 10),
                Text(
                  "Respond to Request",
                  style: TextStyle(
                    fontSize: 18,
                    fontWeight: FontWeight.bold,
                  ),
                ),
              ],
            ),

            const SizedBox(height: 20),

            // ==================================================
            // DESCRIPTION
            // ==================================================

            const Text(
              "Would you like to help this patient by donating blood?",
              style: TextStyle(
                fontSize: 16,
                fontWeight: FontWeight.w600,
              ),
            ),

            const SizedBox(height: 15),

            // ==================================================
            // INFORMATION POINTS
            // ==================================================

            _buildPoint(
              "Your contact details will be shared only with the requesting hospital.",
            ),

            const SizedBox(height: 10),

            _buildPoint(
              "The hospital will contact you to confirm your availability.",
            ),

            const SizedBox(height: 10),

            _buildPoint(
              "Please proceed only if you are willing and eligible to donate.",
            ),

            const SizedBox(height: 25),

            // ==================================================
            // ACCEPT BUTTON
            // ==================================================

            SizedBox(
              width: double.infinity,
              child: ElevatedButton.icon(
                icon: const Icon(
                  Icons.check_circle,
                ),
                label: const Text(
                  "Accept Request",
                ),
                style: ElevatedButton.styleFrom(
                  backgroundColor: Colors.green,
                  foregroundColor: Colors.white,
                  minimumSize: const Size(
                    double.infinity,
                    55,
                  ),
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(14),
                  ),
                ),
                onPressed: () {
                  showDialog(
                    context: context,
                    builder: (dialogContext) {
                      return ResponseConfirmationDialog(
                        request: request,
                        donorId: donorId,

                        // --------------------------------------
                        // ACCEPT RESPONSE
                        // --------------------------------------

                        responseStatus: "ACCEPTED",
                      );
                    },
                  );
                },
              ),
            ),

            const SizedBox(height: 15),

            // ==================================================
            // DECLINE BUTTON
            // ==================================================

            SizedBox(
              width: double.infinity,
              child: OutlinedButton.icon(
                icon: const Icon(
                  Icons.close,
                ),
                label: const Text(
                  "Decline Request",
                ),
                style: OutlinedButton.styleFrom(
                  foregroundColor: Colors.red,
                  side: const BorderSide(
                    color: Colors.red,
                  ),
                  minimumSize: const Size(
                    double.infinity,
                    55,
                  ),
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(14),
                  ),
                ),

                // ----------------------------------------------
                // IMPORTANT:
                // Do NOT simply close the card anymore.
                //
                // Open the confirmation dialog and send
                // REJECTED to the backend after confirmation.
                // ----------------------------------------------

                onPressed: () {
                  showDialog(
                    context: context,
                    builder: (dialogContext) {
                      return ResponseConfirmationDialog(
                        request: request,
                        donorId: donorId,

                        // --------------------------------------
                        // REJECT RESPONSE
                        // --------------------------------------

                        responseStatus: "REJECTED",
                      );
                    },
                  );
                },
              ),
            ),
          ],
        ),
      ),
    );
  }

  // ==========================================================
  // INFORMATION POINT
  // ==========================================================

  Widget _buildPoint(String text) {
    return Row(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        const Icon(
          Icons.check_circle,
          color: Colors.green,
          size: 20,
        ),
        const SizedBox(width: 10),
        Expanded(
          child: Text(
            text,
            style: const TextStyle(
              fontSize: 15,
              height: 1.5,
            ),
          ),
        ),
      ],
    );
  }
}