import 'package:flutter/material.dart';
import 'package:p2p_communicator_test/p2p/p2p_repository.dart';
import 'package:p2p_communicator_test/pages/home/views/widgets/node_controllers_widget.dart';
import 'package:p2p_communicator_test/pages/home/views/widgets/remote_node_widget.dart';
import 'package:p2p_communicator_test/pages/home/views/widgets/request_controllers_widget.dart';

class ControlsSection extends StatelessWidget {
  const ControlsSection(
      {super.key,
      required this.nodeCredentials,
      required this.onNodeSelected,
      required this.onStop,
      required this.onNewDestination,
      required this.onSignalingReq,
      required this.onLoginReq,
      required this.onRequestKYCReq,
      required this.onProvideKYCReq,
      required this.onTransmitKYCReq});

  final List<NodeCredentials> nodeCredentials;
  final void Function(NodeCredentials nodde) onNodeSelected;
  final void Function(String destionationCoreID, {required bool isDelegated}) onNewDestination;
  final VoidCallback onStop;
  final VoidCallback onSignalingReq;
  final VoidCallback onLoginReq;
  final VoidCallback onRequestKYCReq;
  final VoidCallback onProvideKYCReq;
  final VoidCallback onTransmitKYCReq;

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        NodeControllersWidget(
          nodeCredentials: nodeCredentials,
          onNodeSelected: onNodeSelected,
          onStop: () {
            onStop();
            ScaffoldMessenger.of(context)
                .showSnackBar(const SnackBar(content: Text("Node stopped")));
          },
        ),
        const Divider(
          color: Colors.white,
        ),
        RemoteNodeWidget(onNewDestination: onNewDestination, nodeCredentials: nodeCredentials),
        const Row(
          children: [
            Text(
              "Send Request: ",
              style: TextStyle(
                  fontWeight: FontWeight.bold, color: Colors.white60),
            ),
            Expanded(child: Divider(color: Colors.white, height: 35)),
          ],
        ),
        RequestControllersWidget(
            onSignalingReq: onSignalingReq,
            onLoginReq: onLoginReq,
            onRequestKYCReq: onRequestKYCReq,
            onProviderKYCReq: onProvideKYCReq,
            onTransmitKYCReq: onTransmitKYCReq)
      ],
    );
  }
}
