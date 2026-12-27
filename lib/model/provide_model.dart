import 'package:flutter_p2p_communicator/model/transfer_model.dart';

class P2PProvidePayloadModel {
  final String networkId;

  final String contract;
  final String requester;
  final String provider;
  final String nonce;
  final String deadline;
  final List<String> fieldsHashes;
  final String chequeSignature;
  final String provideSignature;
  final String expiresAt;
  final String amount;

  P2PProvidePayloadModel(
      {required this.contract,
      required this.requester,
      required this.networkId,
      required this.provider,
      required this.nonce,
      required this.deadline,
      required this.amount,
      required this.fieldsHashes,
      required this.chequeSignature,
      required this.provideSignature,
      required this.expiresAt});

  Map<String, dynamic> toJson() => {
        "contract": contract,
        "requester": requester,
        "networkId": networkId,
        "provider": provider,
        "nonce": nonce,
        "deadline": deadline,
        "amount": amount,
        "fields": fieldsHashes,
        "expiresAt": expiresAt,
        "chequeSignature": chequeSignature,
        "provideSignature": provideSignature,
      };
  factory P2PProvidePayloadModel.fromJSON(Map<String, dynamic> json) {
    return P2PProvidePayloadModel(
      contract: json["contract"],
      networkId: json["networkId"],
      requester: json["requester"].toString().toLowerCase(),
      provider: json["provider"].toString().toLowerCase(),
      nonce: json["nonce"],
      expiresAt: json["expiresAt"],
      amount: json["amount"],
      deadline: json["deadline"],
      fieldsHashes:
          (json["fields"] as List<dynamic>).map((e) => e.toString()).toList(),
      chequeSignature: json["chequeSignature"],
      provideSignature: json["provideSignature"],
    );
  }
}

class P2PProvideBodyModel {
  final P2PTransferModel info;
  final P2PProvidePayloadModel payload;

  P2PProvideBodyModel({required this.info, required this.payload});
  Map<String, dynamic> toJson() =>
      {"info": info.toJson(), "payload": payload.toJson()};
  factory P2PProvideBodyModel.fromJSON(Map<String, dynamic> json) =>
      P2PProvideBodyModel(
          info: P2PTransferModel.fromJSON(
              Map<String, dynamic>.from(json["info"])),
          payload: P2PProvidePayloadModel.fromJSON(
              Map<String, dynamic>.from(json["payload"])));
}
