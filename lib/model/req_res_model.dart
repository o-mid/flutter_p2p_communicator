
class P2PReqResNodeModel {
  final P2PReqResNodeNames name;
  final Map<String, dynamic>? body;
  final String? error;
  String? id;

  P2PReqResNodeModel({required this.name, this.body, this.id, this.error});
  factory P2PReqResNodeModel.fromJSON(Map<String, dynamic> json) {
    return P2PReqResNodeModel(
        id: json["id"],
        name: P2PReqResNodeNames.values.byName(json["name"]),
        body: json["body"],
        error: json["error"]);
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
