import 'package:flutter/material.dart';

class RequestControllersWidget extends StatelessWidget {
  const RequestControllersWidget(
      {super.key,
      required this.onSignalingReq,
      required this.onLoginReq,
      required this.onRequestKYCReq,
      required this.onProviderKYCReq,
      required this.onTransmitKYCReq});

  final VoidCallback onSignalingReq;
  final VoidCallback onLoginReq;
  final VoidCallback onRequestKYCReq;
  final VoidCallback onProviderKYCReq;
  final VoidCallback onTransmitKYCReq;

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        Row(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Expanded(
                child: ElevatedButton(
                    onPressed: onLoginReq, child: const Text("Login"))),
            const SizedBox(width: 10),
            Expanded(
                child: ElevatedButton(
                    onPressed: onSignalingReq, child: const Text("Signaling"))),
          ],
        ),
        Row(
          children: [
            Expanded(
                child: ElevatedButton(
                    onPressed: onRequestKYCReq,
                    child: const Text("RequestKYC"))),
            const SizedBox(width: 10),
            Expanded(
                child: ElevatedButton(
                    onPressed: onProviderKYCReq,
                    child: const Text("ProvideKYC"))),
          ],
        ),
        Row(
          children: [
            Expanded(
              child: ElevatedButton(
                  onPressed: onTransmitKYCReq,
                  child: const Text("TransmitKYC")),
            ),
          ],
        ),
      ],
    );
  }
}
