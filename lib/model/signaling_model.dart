import 'package:flutter_p2p_communicator/model/transfer_model.dart';

class SignalingModel {
  final P2PTransferModel info;
  final SignalingPayloadModel payload;

  SignalingModel({required this.info, required this.payload});

  Map<String, dynamic> toJson() =>
      {"info": info.toJson(), "payload": payload.toJson()};

  factory SignalingModel.fromJSON(Map<String, dynamic> json) => SignalingModel(
      info: P2PTransferModel.fromJSON(Map<String, dynamic>.from(json["info"])),
      payload: SignalingPayloadModel.fromJSON(
          Map<String, dynamic>.from(json["payload"])));
}

class SignalingPayloadModel {
  final String data;

  SignalingPayloadModel({required this.data});

  toJson() => {
        "data": data,
      };

  factory SignalingPayloadModel.fromJSON(Map<String, dynamic> json) =>
      SignalingPayloadModel(
        data: json["data"],
      );
}
