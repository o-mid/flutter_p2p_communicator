import 'package:flutter_p2p_communicator/model/delegate_auth_model.dart';

class P2PTransferModel {
  final String? localCoreID;
  final String? remoteCoreID;
  final String? remotePeerID;
  final DelegateRemoteModel? delegateRemote;

  P2PTransferModel({
    this.remoteCoreID,
    this.localCoreID,
    this.remotePeerID,
    this.delegateRemote,
  });

  toJson() {
    if (delegateRemote != null) {
      // Delegate case values needed
      return {
        "localCoreID": localCoreID,
        if (remotePeerID != null) "remotePeerID": remotePeerID,
        ...delegateRemote!.toJson(),
      };
    } else if (remotePeerID == null) {
      // Remote coreID case values needed
      return {
        "localCoreID": localCoreID,
        "remoteCoreID": remoteCoreID,
      };
    } else {
      // Remote peerID case values needed
      return {
        "localCoreID": localCoreID,
        "remotePeerID": remotePeerID,
        "remoteCoreID": remoteCoreID,
      };
    }
  }

  factory P2PTransferModel.fromJSON(Map<String, dynamic> json) =>
      P2PTransferModel(
          localCoreID: json["localCoreID"],
          remotePeerID: json["remotePeerID"],
          remoteCoreID: json["remoteCoreID"],
          delegateRemote: json["remoteDelegateName"] != null
              ? DelegateRemoteModel.fromJSON(json)
              : null);
}

class DelegateRemoteModel {
  final String remoteDelegatedCoreID;
  late final String localDelegatedCoreID;
  final DelegateName remoteDelegateName;

  DelegateRemoteModel({
    required this.remoteDelegatedCoreID,
    required this.remoteDelegateName,
  });


  DelegateRemoteModel._FromResponse({
    required this.remoteDelegatedCoreID,
    required this.localDelegatedCoreID,
    required this.remoteDelegateName,
  });

  toJson() => {
        "remoteDelegatedCoreID": remoteDelegatedCoreID,
        "remoteDelegateName": remoteDelegateName.name,
      };

  factory DelegateRemoteModel.fromJSON(Map<String, dynamic> json) =>
      DelegateRemoteModel._FromResponse(
        remoteDelegatedCoreID: json["remoteDelegatedCoreID"],
        localDelegatedCoreID: json["localDelegatedCoreID"],
        remoteDelegateName: DelegateName.values.firstWhere(
            (element) => element.name == json["remoteDelegateName"]),
      );
}
