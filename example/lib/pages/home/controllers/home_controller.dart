import 'package:get/get.dart';
import 'package:p2p_communicator_test/p2p/p2p_communicator.dart';
import 'package:p2p_communicator_test/p2p/p2p_node_controller.dart';
import 'package:p2p_communicator_test/p2p/p2p_repository.dart';
import 'package:p2p_communicator_test/utils/events_tracker.dart';

class HomeController extends GetxController
    with GetSingleTickerProviderStateMixin {
  final EventsTracker tracker;
  final P2PCommunicator communicator;
  final P2PNodeController nodeController;
  final P2PRepository p2pRepository;

  HomeController(
      {required this.p2pRepository,
      required this.tracker,
      required this.communicator,
      required this.nodeController});

  void onNewCredentialsSelected(NodeCredentials credentials) {
    communicator.localNode = credentials;
    nodeController.setUpP2PNode();
  }

  void onNodeStop() {
    nodeController.stopP2PNode();
  }

  void destinationChanged(String destinationCoreID, {required bool isDelegated}) {
    if (isDelegated) {
      communicator.delegateDestination = destinationCoreID;
      return;
    }
    communicator.destination = destinationCoreID;
  }

  void sendSignalingReq() {
    communicator.sendSignalingRequest();
  }

  void sendLoginReq() {
    communicator.sendLoginRequest();
  }

  void sendRequestKYCReq() {
    communicator.sendRequestKYCRequest();
  }

  void sendProvideKYCReq() {
    communicator.sendProvideKYCRequest();
  }

  void sendTransmitKYCReq() {
    communicator.sendTransmitKYCRequest();
  }

  void exportLogs() => tracker.exportLogs();
}
