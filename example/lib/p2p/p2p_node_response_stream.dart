import 'dart:async';
import 'package:flutter_p2p_communicator/flutter_p2p_communicator.dart';
import 'package:flutter_p2p_communicator/model/req_res_model.dart';
import 'package:p2p_communicator_test/p2p/p2p_communicator.dart';
import 'package:p2p_communicator_test/utils/events_tracker.dart';

class P2PNodeResponseStream {
  P2PNodeResponseStream({required this.tracker, required this.p2pCommunicator});

  StreamSubscription<P2PReqResNodeModel?>? _nodeResponseSubscription;
  bool isAdvertised = false;
  final EventsTracker tracker;
  final P2PCommunicator p2pCommunicator;

  void setUp() {
    _setUpResponseStream();
  }

  void reset() {
    isAdvertised = false;
    tracker.reset();
    _nodeResponseSubscription?.cancel();
    _nodeResponseSubscription = null;
  }

  _setUpResponseStream() {
    _nodeResponseSubscription ??= FlutterP2pCommunicator.responseStream
        ?.distinct()
        .where((event) => event != null)
        .listen((event) async => _onNewResponseEvent(event!));
  }

  _onNewResponseEvent(P2PReqResNodeModel event) async {
    //TODO: Check this logic usage
    tracker.status[event.id]?.value =
        (event.error == null && event.body?["error"] == null);

    // Add the response to the list to show in UI
    tracker.addEvent(event, isRequest: false);

    // If one of connect request succeeded, advertise the node
    if (event.name == P2PReqResNodeNames.connect &&
        event.error == null &&
        !isAdvertised) {
      isAdvertised = true;
      await p2pCommunicator.advertise();
    }
  }
}
