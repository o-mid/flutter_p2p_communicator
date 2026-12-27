import 'package:flutter_p2p_communicator/flutter_p2p_communicator.dart';
import 'package:p2p_communicator_test/p2p/p2p_communicator.dart';
import 'package:p2p_communicator_test/p2p/p2p_node_request_stream.dart';
import 'package:p2p_communicator_test/p2p/p2p_node_response_stream.dart';
import 'package:p2p_communicator_test/utils/events_tracker.dart';

class P2PNode {
  final EventsTracker tracker;
  P2PNodeRequestStream p2pNodeRequestStream;
  P2PNodeResponseStream p2pNodeResponseStream;
  P2PCommunicator p2pCommunicator;

  P2PNode({
    required this.p2pNodeRequestStream,
    required this.p2pNodeResponseStream,
    required this.tracker,
    required this.p2pCommunicator,
  });

  _setUpP2PNode() async {
    // setup the p2p ResponseStream and RequestStream and listen to them
    _listenToStreams();

    // start the p2p node process
    _startP2PNode();
  }

  _startP2PNode({int networkId = 3}) async {
    await FlutterP2pCommunicator.startNode(
        peerSeed: p2pCommunicator.localNode.peerSeed,
        networkId: networkId.toString(),
        printLogs: true);
    await p2pCommunicator.addPrivateKey();
    await p2pCommunicator.connect();
    await p2pCommunicator.addDelegateAuth();
    await p2pCommunicator.advertise();
  }

  _listenToStreams() {
    p2pNodeResponseStream.setUp();
    p2pNodeRequestStream.setUp();
  }

// stop P2P node process by resetting the streams and the state and stopping the node
// by using FlutterP2pCommunicator.stopNode
  void stop() {
    _stopP2PNode();
    tracker.reset();
    p2pNodeRequestStream.reset();
    p2pNodeResponseStream.reset();
    //TODO reset values
  }

  _stopP2PNode() async {
    await FlutterP2pCommunicator.stopNode();
  }

  void restart() {
    _setUpP2PNode();
  }
}
