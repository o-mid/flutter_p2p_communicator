import 'dart:async';

import 'package:flutter_p2p_communicator/flutter_p2p_communicator.dart';
import 'package:flutter_p2p_communicator/model/req_res_model.dart';
import 'package:p2p_communicator_test/utils/events_tracker.dart';


class P2PNodeRequestStream {
  StreamSubscription<P2PReqResNodeModel?>? _nodeRequestSubscription;
  final EventsTracker tracker;
  P2PNodeRequestStream({required this.tracker});

  void setUp() {
    // listen to the events from the node side
    _setUpRequestStream();
  }

  void reset() {
    _nodeRequestSubscription?.cancel();
    _nodeRequestSubscription = null;
  }

  _setUpRequestStream() {
    _nodeRequestSubscription ??= FlutterP2pCommunicator.requestStream
        ?.distinct()
        .where((event) => event != null)
        .listen((event) async {
      _onNewRequestEvent(event!);
    });
  }

  _onNewRequestEvent(P2PReqResNodeModel event) async {

    // Send response to the received request
    await _sendResponse(event.name, event.id);
  }

  Future _sendResponse(P2PReqResNodeNames name, String? id) async {
    // Just send an empty response
    final response = P2PReqResNodeModel(
        name: name,
        body: {},
        id: id
    );
    await FlutterP2pCommunicator.sendResponse(
        info: response);
  }
}
