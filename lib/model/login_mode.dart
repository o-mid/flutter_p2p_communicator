import 'package:flutter_p2p_communicator/model/transfer_model.dart';

class P2PLoginPayloadModel {
  final String session;
  P2PLoginPayloadModel({required this.session});
  Map<String, dynamic> toJson() => {"session": session};
  factory P2PLoginPayloadModel.fromJSON(Map<String, dynamic> json) =>
      P2PLoginPayloadModel(session: json["session"]);
}

class P2PLoginBodyModel {
  final P2PTransferModel info;
  final P2PLoginPayloadModel payload;

  P2PLoginBodyModel({required this.info, required this.payload});
  Map<String, dynamic> toJson() =>
      {"info": info.toJson(), "payload": payload.toJson()};
  factory P2PLoginBodyModel.fromJSON(Map<String, dynamic> json) =>
      P2PLoginBodyModel(
          info: P2PTransferModel.fromJSON(
              Map<String, dynamic>.from(json["info"])),
          payload: P2PLoginPayloadModel.fromJSON(
              Map<String, dynamic>.from(json["payload"])));
}
