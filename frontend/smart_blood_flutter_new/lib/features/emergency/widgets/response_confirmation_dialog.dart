import 'package:flutter/material.dart';

import '../models/emergency_request_model.dart';
import '../services/donor_emergency_response_api_service.dart';

class ResponseConfirmationDialog extends StatefulWidget {

  final EmergencyRequestModel request;
  final int donorId;

  // ==========================================================
  // RESPONSE STATUS
  // ==========================================================
  //
  // ACCEPTED -> donor accepts request
  // REJECTED -> donor rejects request
  //
  // ==========================================================

  final String responseStatus;

  const ResponseConfirmationDialog({
    super.key,
    required this.request,
    required this.donorId,
    required this.responseStatus,
  });

  @override
  State<ResponseConfirmationDialog> createState() =>
      _ResponseConfirmationDialogState();
}


class _ResponseConfirmationDialogState
    extends State<ResponseConfirmationDialog> {

  final DonorEmergencyResponseApiService
  _responseService =
  DonorEmergencyResponseApiService();

  bool _isLoading = false;


  // ==========================================================
  // CONFIRM RESPONSE
  // ==========================================================

  Future<void> _confirmResponse() async {

    setState(() {
      _isLoading = true;
    });

    try {

      await _responseService.createResponse(

        donorId:
        widget.donorId,

        bloodRequestId:
        widget.request.id,

        responseStatus:
        widget.responseStatus,
      );


      if (!mounted) {
        return;
      }


      Navigator.pop(context);


      // ======================================================
      // SUCCESS MESSAGE
      // ======================================================

      final bool accepted =
          widget.responseStatus == "ACCEPTED";


      ScaffoldMessenger.of(context).showSnackBar(

        SnackBar(

          backgroundColor:
          accepted
              ? Colors.green
              : Colors.orange,

          content: Text(

            accepted
                ? "Emergency request accepted successfully."
                : "Emergency request declined successfully.",
          ),
        ),
      );

    } catch (e) {

      if (!mounted) {
        return;
      }


      setState(() {
        _isLoading = false;
      });


      ScaffoldMessenger.of(context).showSnackBar(

        SnackBar(

          backgroundColor: Colors.red,

          content: Text(
            e.toString().replaceFirst(
              "Exception: ",
              "",
            ),
          ),
        ),
      );
    }
  }


  // ==========================================================
  // BUILD
  // ==========================================================

  @override
  Widget build(BuildContext context) {

    final bool accepted =
        widget.responseStatus == "ACCEPTED";


    return AlertDialog(

      shape: RoundedRectangleBorder(
        borderRadius:
        BorderRadius.circular(18),
      ),

      // ======================================================
      // TITLE
      // ======================================================

      title: Row(
        children: [

          Icon(
            accepted
                ? Icons.volunteer_activism
                : Icons.cancel,
            color:
            accepted
                ? const Color(0xffC62828)
                : Colors.red,
          ),

          const SizedBox(width: 10),

          Text(
            accepted
                ? "Confirm Donation"
                : "Decline Request",
          ),
        ],
      ),


      // ======================================================
      // CONTENT
      // ======================================================

      content: Text(

        accepted

            ? "Are you sure you want to accept this emergency "
            "blood request?\n\n"
            "Your response will be shared with the requesting "
            "hospital so they can contact you."

            : "Are you sure you want to decline this emergency "
            "blood request?\n\n"
            "The requesting hospital will be notified that "
            "you are not available to donate.",
      ),


      // ======================================================
      // ACTIONS
      // ======================================================

      actions: [

        TextButton(

          onPressed:
          _isLoading
              ? null
              : () {
            Navigator.pop(context);
          },

          child: const Text(
            "Cancel",
          ),
        ),


        SizedBox(
          width: 120,

          child: ElevatedButton(

            style: ElevatedButton.styleFrom(

              backgroundColor:
              accepted
                  ? Colors.green
                  : Colors.red,

              foregroundColor:
              Colors.white,
            ),

            onPressed:
            _isLoading
                ? null
                : _confirmResponse,

            child:

            _isLoading

                ? const SizedBox(
              width: 20,
              height: 20,

              child:
              CircularProgressIndicator(
                strokeWidth: 2,
                color: Colors.white,
              ),
            )

                : Text(
              accepted
                  ? "Confirm"
                  : "Decline",
            ),
          ),
        ),
      ],
    );
  }
}