class P2PReqResNodeModel {
  final P2PReqResNodeNames name;
  final Map<String, dynamic>? body;
  final String? error;
  String? id;

  P2PReqResNodeModel({required this.name, this.body, this.id, this.error});

  factory P2PReqResNodeModel.fromJSON(Map<String, dynamic> json) {
    final parsed = tryFromJSON(json);
    if (parsed == null) {
      throw const FormatException('bad p2p packet');
    }
    return parsed;
  }

  /// Returns null when the packet cannot be read. Callers drop those packets
  /// so one bad event does not close the request or response stream.
  static P2PReqResNodeModel? tryFromJSON(Map<String, dynamic> json) {
    final rawName = json['name'];
    if (rawName is! String) {
      return null;
    }
    P2PReqResNodeNames? name;
    for (final value in P2PReqResNodeNames.values) {
      if (value.name == rawName) {
        name = value;
        break;
      }
    }
    if (name == null) {
      return null;
    }

    Map<String, dynamic>? body;
    final rawBody = json['body'];
    if (rawBody == null) {
      body = null;
    } else if (rawBody is Map<String, dynamic>) {
      body = rawBody;
    } else if (rawBody is Map) {
      body = Map<String, dynamic>.from(rawBody);
    } else {
      return null;
    }

    final error = json['error']?.toString();
    final id = json['id']?.toString();

    return P2PReqResNodeModel(
      id: id,
      name: name,
      body: body,
      error: error,
    );
  }
}

enum P2PReqResNodeNames {
  peerID,
  addCoreID,
  addDelegatedCoreID,
  coreIDs,
  addrs,
  connect,
  advertise,
  login,
  signaling,
  requestKYC,
  provideKYC,
  transmitKYC,
}
