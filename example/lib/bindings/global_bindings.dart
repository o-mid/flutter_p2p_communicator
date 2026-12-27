import 'package:get/get.dart';
import 'package:p2p_communicator_test/p2p/p2p_communicator.dart';
import 'package:p2p_communicator_test/p2p/p2p_node.dart';
import 'package:p2p_communicator_test/p2p/p2p_node_controller.dart';
import 'package:p2p_communicator_test/p2p/p2p_node_request_stream.dart';
import 'package:p2p_communicator_test/p2p/p2p_node_response_stream.dart';
import 'package:p2p_communicator_test/p2p/p2p_repository.dart';
import 'package:p2p_communicator_test/utils/events_tracker.dart';

class GlobalBindings extends Bindings {
  // p2p related bindings
  static P2PRepository p2pRepository = P2PRepository();

  static EventsTracker tracker = EventsTracker();

  static P2PCommunicator p2pCommunicator = P2PCommunicator(tracker: tracker);

  static P2PNodeResponseStream p2pNodeResponseStream =
      P2PNodeResponseStream(tracker: tracker, p2pCommunicator: p2pCommunicator);

  @override
  void dependencies() {
    Get.put(P2PNodeRequestStream(tracker: tracker), permanent: true);
    // data base provider dependencies
    // p2p related dependencies
    Get.put<P2PNodeController>(
      P2PNodeController(
          p2pNode: P2PNode(
            p2pNodeRequestStream: Get.find(),
            p2pNodeResponseStream: p2pNodeResponseStream,
            tracker: tracker,
            p2pCommunicator: p2pCommunicator,
          ),
          tracker: tracker),
      permanent: true,
    );
  }
}
