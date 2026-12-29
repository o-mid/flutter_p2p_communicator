import 'dart:convert';

import 'package:flutter_p2p_communicator/model/req_res_model.dart';

/// Decode one native event. A bad packet returns null instead of throwing.
P2PReqResNodeModel? parseNodeEvent(dynamic event) {
  if (event == null) {
    return null;
  }
  final text = event is String ? event : event.toString();
  if (text.isEmpty) {
    return null;
  }
  try {
    final decoded = jsonDecode(text);
    if (decoded is Map<String, dynamic>) {
      return P2PReqResNodeModel.tryFromJSON(decoded);
    }
    if (decoded is Map) {
      return P2PReqResNodeModel.tryFromJSON(Map<String, dynamic>.from(decoded));
    }
    return null;
  } catch (_) {
    return null;
  }
}
