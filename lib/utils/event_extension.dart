import 'package:flutter_p2p_communicator/model/req_res_model.dart';

import 'package:logger/logger.dart';

final Logger logger = Logger(
  printer: PrettyPrinter(methodCount: 0),
);
const String nodeStartLog = "^^^ Node Started ^^^";
const String nodeStoppedLog = "___ Node Stopped ___";

const _secretKeys = {
  'privKey',
  'privateKey',
  'peerSeed',
  'seed',
  'delegatedSignature',
  'signature',
};

dynamic redactForLog(dynamic value) {
  if (value is Map) {
    return value.map((key, nested) {
      final name = key.toString();
      if (_secretKeys.contains(name)) {
        return MapEntry(key, '<redacted>');
      }
      return MapEntry(key, redactForLog(nested));
    });
  }
  if (value is List) {
    return value.map(redactForLog).toList();
  }
  return value;
}

extension EventLog on P2PReqResNodeModel {
  static final Map<String, DateTime> _requestTimestamps = {};

  logReceivedResponse(bool printTime) {
    String message = """
    ========================>> New Response Received <<======================== 
    Type: ${name.name}
    Id: $id
    Body: ${redactForLog(body)}
    Error: $error""";
    if (printTime) {
      message += """
      
    Responded After: ${_calculateRespondedAfter()} Seconds""";
    }
    _log(message);
  }

  logReceivedRequest() {
    final message = """
    ========================>> New Request Received <<======================== 
    Type: ${name.name}
    Id: $id
    Body: ${redactForLog(body)}
    Error: $error""";
    _log(message);
  }

  logSendingReq(String id, {required bool printTime}) {
    if (printTime) _requestTimestamps[id] = DateTime.now();

    final message = """
    <<======================== Sending Request ========================>>
    Type: ${name.name}
    Id: $id
    Body: ${redactForLog(body)}""";
    _log(message);
  }

  logSendingRes(String id) {
    final message = """
    <<======================== Sending Response ========================>>
    Type: ${name.name}
    Id: $id
    Body: ${redactForLog(body)}""";
    _log(message);
  }

  String _calculateRespondedAfter() {
    if (_requestTimestamps.containsKey(id)) {
      final requestTime = _requestTimestamps.remove(id)!;
      final responseTime = DateTime.now();
      final durationInMilliseconds =
          responseTime.difference(requestTime).inMilliseconds;
      final respondedAfter = (durationInMilliseconds / 1000).toStringAsFixed(2);
      return respondedAfter;
    } else {
      return "Unknown";
    }
  }

  _log(String message) {
    if (hasError()) {
      logger.e(message);
      return;
    }
    logger.i(message);
  }

  bool hasError() => error != null || body.toString().contains("error");
}
