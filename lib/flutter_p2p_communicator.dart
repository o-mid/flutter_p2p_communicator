import 'package:flutter_p2p_communicator/utils/event_extension.dart';
import 'flutter_p2p_communicator_platform_interface.dart';
import 'dart:async';
import 'dart:convert';

import 'package:flutter/services.dart';
import 'package:flutter_p2p_communicator/model/req_res_model.dart';
import 'package:flutter_p2p_communicator/utils/constants.dart';

class FlutterP2pCommunicator {
  Future<String?> getPlatformVersion() {
    return FlutterP2pCommunicatorPlatform.instance.getPlatformVersion();
  }

  static const MethodChannel _channel =
      MethodChannel('flutter_p2p_communicator');
  static const _requestStreamChannel = EventChannel(REQUEST_STREAM);
  static const _responseStreamChannel = EventChannel(RESPONSE_STREAM);
  static Stream<P2PReqResNodeModel?>? _requestStream;
  static Stream<P2PReqResNodeModel?>? _responseStream;
  static int _currentCommunicationID = 1;

  static bool _printLogs = true;
  static bool _printTimeLog = true;
  static Future<void> startNode({
    required String peerSeed,
    required String networkId,
    enableStaticRelays = true,
    printLogs = true,
    printTimeLog = true,
    // Accepted so callers written against a later private build still compile.
    // The 1.16.0 native node has no enableProd argument.
    enableProd,
  }) async {
    _printLogs = printLogs;
    _printTimeLog = printTimeLog;
    if (_printLogs) logger.d(nodeStartLog);
    await _channel.invokeMethod(START_NODE, {
      PEER_SEED: peerSeed,
      NETWORK_ID: networkId,
      ENABLE_STATIC_RELAYS: enableStaticRelays
    });
  }

  static Future<void> stopNode() async {
    if (_printLogs) logger.d(nodeStoppedLog);
    await _channel.invokeMethod(STOP_NODE);
  }

  static Future<String> sendRequest({
    required P2PReqResNodeModel info,
  }) async {
    _currentCommunicationID++;
    final name = info.name.name;
    final body = jsonEncode({
      "name": name,
      "id": info.id ?? getCurrentCommunicationId,
      "body": info.body
    });
    await _channel.invokeMethod(SEND_REQ, {DATA: body});
    if (_printLogs) {
      info.logSendingReq(getCurrentCommunicationId, printTime: _printTimeLog);
    }
    return getCurrentCommunicationId;
  }

  static Future<String> sendResponse({
    required P2PReqResNodeModel info,
  }) async {
    _currentCommunicationID++;
    final name = info.name.name;
    final body = jsonEncode({
      "name": name,
      "id": info.id ?? getCurrentCommunicationId,
      "body": info.body
    });
    await _channel.invokeMethod(SEND_RES, {DATA: body});
    if (_printLogs) info.logSendingRes(getCurrentCommunicationId);
    return getCurrentCommunicationId;
  }

  static Stream<P2PReqResNodeModel?>? get requestStream {
    _requestStream ??= _requestStreamChannel
        .receiveBroadcastStream(REQUEST_STREAM)
        .map((event) {
      if (event != null && event.toString().isNotEmpty) {
        final ev = jsonDecode(event);
        final receivedRequest = P2PReqResNodeModel.fromJSON(ev);
        if (_printLogs) receivedRequest.logReceivedRequest();
        return receivedRequest;
      } else {
        return null;
      }
    });
    return _requestStream;
  }

  static Stream<P2PReqResNodeModel?>? get responseStream {
    _responseStream ??= _responseStreamChannel
        .receiveBroadcastStream(RESPONSE_STREAM)
        .map((event) {
      if (event != null && event.toString().isNotEmpty) {
        final ev = jsonDecode(event);
        final receivedResponse = P2PReqResNodeModel.fromJSON(ev);
        if (_printLogs) receivedResponse.logReceivedResponse(_printTimeLog);
        return receivedResponse;
      } else {
        return null;
      }
    });
    return _responseStream;
  }

  static String get getCurrentCommunicationId =>
      _currentCommunicationID.toString();
}
