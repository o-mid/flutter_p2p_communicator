import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:p2p_communicator_test/pages/home/controllers/home_controller.dart';
import 'package:p2p_communicator_test/pages/home/views/controls_section.dart';
import 'package:p2p_communicator_test/pages/home/views/log_section.dart';

class HomeView extends GetView<HomeController> {
  const HomeView({Key? key}) : super(key: key);


  @override
  Widget build(BuildContext context) {
    return Scaffold(
        appBar: AppBar(
          title: const Text('Flutter P2P Communicator'),
          actions: [
            IconButton(
              onPressed: controller.exportLogs,
              icon: const Icon(Icons.save),
            ),
          ],
          // centerTitle: true,
        ),
        body: Padding(
          padding: const EdgeInsets.all(10.0),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              ControlsSection(
                nodeCredentials: controller.p2pRepository.generatedPeers,
                onNodeSelected: controller.onNewCredentialsSelected,
                onStop: controller.onNodeStop,
                onNewDestination: controller.destinationChanged,
                onSignalingReq: controller.sendSignalingReq,
                onLoginReq: controller.sendLoginReq,
                onRequestKYCReq: controller.sendRequestKYCReq,
                onProvideKYCReq: controller.sendProvideKYCReq,
                onTransmitKYCReq: controller.sendTransmitKYCReq,
              ),
              const Row(
                children: [
                  Text(
                    "Request(=>) & Response(<=) Logs: ",
                    style: TextStyle(
                        fontWeight: FontWeight.bold, color: Colors.white60),
                  ),
                  Expanded(
                      child: Divider(
                    color: Colors.white,
                    height: 40,
                  )),
                ],
              ),
              Expanded(
                child: Obx(
                    () => LogSection(events: controller.tracker.events.value)),
              ),
            ],
          ),
        ));
  }
}
