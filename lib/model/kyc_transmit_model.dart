import 'package:flutter_p2p_communicator/model/transfer_model.dart';

class P2PKYCTransmitPayloadModel {
  final String contract;
  final String transmission;
  final String networkId;

  /// hex of the values
  final List<P2PKYCTransmitValueModel> values;
  P2PKYCTransmitPayloadModel(
      {required this.contract,
      required this.transmission,
      required this.networkId,
      required this.values});
  Map<String, dynamic> toJson() => {
        "contract": contract,
        "transmission": transmission,
        "networkId": networkId,
        "values": values.map((e) => e.toJson()).toList()
      };
  factory P2PKYCTransmitPayloadModel.fromJSON(Map<String, dynamic> json) {
    return P2PKYCTransmitPayloadModel(
        contract: json["contract"],
        networkId: json["networkId"],
        transmission: json["transmission"],
        values: (json["values"] as List<dynamic>)
            .map((e) =>
                P2PKYCTransmitValueModel.fromJSON(Map<String, dynamic>.from(e)))
            .toList());
  }
}

class P2PKYCTransmitBodyModel {
  final P2PTransferModel info;
  final P2PKYCTransmitPayloadModel payload;

  P2PKYCTransmitBodyModel({required this.info, required this.payload});
  Map<String, dynamic> toJson() =>
      {"info": info.toJson(), "payload": payload.toJson()};
  factory P2PKYCTransmitBodyModel.fromJSON(Map<String, dynamic> json) =>
      P2PKYCTransmitBodyModel(
          info: P2PTransferModel.fromJSON(
              Map<String, dynamic>.from(json["info"])),
          payload: P2PKYCTransmitPayloadModel.fromJSON(
              Map<String, dynamic>.from(json["payload"])));
}

class P2PKYCTransmitValueModel {
  final String data;
  final String pepper;

  P2PKYCTransmitValueModel({required this.data, required this.pepper});
  factory P2PKYCTransmitValueModel.fromJSON(Map<String, dynamic> json) {
    return P2PKYCTransmitValueModel(data: json["data"], pepper: json["pepper"]);
  }
  Map<String, dynamic> toJson() => {"data": data, "pepper": pepper};
}
