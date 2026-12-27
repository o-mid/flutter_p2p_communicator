import 'package:get/get.dart';
import 'package:connectivity_plus/connectivity_plus.dart';
import 'package:logger/logger.dart';
import 'package:p2p_communicator_test/p2p/p2p_node.dart';
import 'package:p2p_communicator_test/utils/events_tracker.dart';


class P2PNodeController extends GetxController {
  ConnectivityResult? _latestConnectivityStatus;
  final P2PNode p2pNode;
  final EventsTracker tracker;
  P2PNodeController({required this.p2pNode,required this.tracker});

  @override
  void onReady() async {
    Connectivity().onConnectivityChanged.listen((connectivityResult) async {

      final Logger logger = Logger(
        printer: PrettyPrinter(methodCount: 0),
      );

      logger.d("Connection Status: $connectivityResult");
      if (connectivityResult == ConnectivityResult.none) {
        tracker.reset();
        logger.e("Device not connected to any network");
      } else {
        if (_latestConnectivityStatus != null) {
          stopP2PNode();
        }
        logger.d("New Connection Status: $connectivityResult");
        _latestConnectivityStatus = connectivityResult;
      }
    });
    super.onReady();
  }

  stopP2PNode() {
    p2pNode.stop();
  }

  setUpP2PNode() {
    p2pNode.restart();
  }
}
