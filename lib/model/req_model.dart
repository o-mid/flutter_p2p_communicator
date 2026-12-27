import 'package:flutter_p2p_communicator/model/transfer_model.dart';

class P2PRequestPayloadModel {
  final String networkId;
  final String contract;
  final String requester;
  final String provider;
  final String nonce;
  final String deadline;
  final List<String> fieldsHashes;
  final String chequeSignature;
  final String requestSignature;
  final String expiresAt;
  final String amount;

  P2PRequestPayloadModel(
      {required this.contract,
      required this.requester,
      required this.networkId,
      required this.provider,
      required this.nonce,
      required this.deadline,
      required this.expiresAt,
      required this.fieldsHashes,
      required this.amount,
      required this.chequeSignature,
      required this.requestSignature});

  Map<String, dynamic> toJson() => {
        "contract": contract,
        "requester": requester,
        "provider": provider,
        "nonce": nonce,
        "amount": amount,
        "deadline": deadline,
        "expiresAt": expiresAt,
        "fields": fieldsHashes,
        "chequeSignature": chequeSignature,
        "requestSignature": requestSignature,
        "networkId": networkId,
      };
  factory P2PRequestPayloadModel.fromJSON(Map<String, dynamic> json) {
    return P2PRequestPayloadModel(
      contract: json["contract"],
      networkId: json["networkId"],
      amount: json["amount"],
      requester: json["requester"].toString().toLowerCase(),
      provider: json["provider"].toString().toLowerCase(),
      nonce: json["nonce"],
      deadline: json["deadline"],
      fieldsHashes:
          (json["fields"] as List<dynamic>).map((e) => e.toString()).toList(),
      chequeSignature: json["chequeSignature"],
      expiresAt: json["expiresAt"],
      requestSignature: json["requestSignature"],
    );
  }
}

class P2PRequestBodyModel {
  final P2PTransferModel info;
  final P2PRequestPayloadModel payload;

  P2PRequestBodyModel({required this.info, required this.payload});
  Map<String, dynamic> toJson() =>
      {"info": info.toJson(), "payload": payload.toJson()};
  factory P2PRequestBodyModel.fromJSON(Map<String, dynamic> json) =>
      P2PRequestBodyModel(
          info: P2PTransferModel.fromJSON(
              Map<String, dynamic>.from(json["info"])),
          payload: P2PRequestPayloadModel.fromJSON(
              Map<String, dynamic>.from(json["payload"])));
}
