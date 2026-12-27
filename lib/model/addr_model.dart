class P2PAddrModel {
  final String id;
  final List<String>? addrs;

  P2PAddrModel({required this.id, this.addrs});
  Map<String, dynamic> toJson() => {"id": id, "addrs": addrs};
  factory P2PAddrModel.fromJSON(Map<String, dynamic> json) => P2PAddrModel(
      id: json["id"],
      addrs: json["addrs"] != null
          ? (json["addrs"] as List).map((e) => e.toString()).toList()
          : null);
}
