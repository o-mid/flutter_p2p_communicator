import 'package:flutter_p2p_communicator/flutter_p2p_communicator.dart';
import 'package:flutter_p2p_communicator/model/addr_model.dart';
import 'package:flutter_p2p_communicator/model/delegate_auth_model.dart';
import 'package:flutter_p2p_communicator/model/req_res_model.dart';
import 'package:flutter_p2p_communicator/model/signaling_model.dart';
import 'package:flutter_p2p_communicator/utils/constants.dart';
import 'package:flutter_p2p_communicator/model/transfer_model.dart';
import 'package:flutter_p2p_communicator/model/kyc_transmit_model.dart';
import 'package:flutter_p2p_communicator/model/login_mode.dart';
import 'package:flutter_p2p_communicator/model/provide_model.dart';
import 'package:flutter_p2p_communicator/model/req_model.dart';
import 'package:p2p_communicator_test/utils/events_tracker.dart';
import 'package:p2p_communicator_test/p2p/p2p_repository.dart';

class P2PCommunicator {
  final EventsTracker tracker;

  late NodeCredentials localNode;

  /// Could be either a CoreID or a Delegate CoreID
  late P2PTransferModel _destination;

  P2PCommunicator({required this.tracker});

  set destination(String coreId) {
    _destination = P2PTransferModel(
        localCoreID: localNode.peerCoreID, remoteCoreID: coreId);
  }

  set delegateDestination(String coreId) {
    _destination = P2PTransferModel(
      localCoreID: localNode.peerCoreID,
        delegateRemote: DelegateRemoteModel(
            remoteDelegatedCoreID: coreId,
            remoteDelegateName: DelegateName.heyo));
  }

  Future advertise() async {
    final request = P2PReqResNodeModel(name: P2PReqResNodeNames.advertise);
    await FlutterP2pCommunicator.sendRequest(info: request);

    tracker.addEvent(request);
  }

  Future sendRequestKYCRequest() async {
    final kycRequestObj = P2PRequestBodyModel(
        info: _destination,
        payload: P2PRequestPayloadModel(
          contract: "ab2694fac03b0cc9060e9183e6fef0e722996799c4af",
          requester: "ab2694fac03b0cc9060e9183e6fef0e722996799c4af",
          provider: "ab2694fac03b0cc9060e9183e6fef0e722996799c4af",
          nonce: "23",
          amount: "22",
          deadline: "2222",
          expiresAt: "1111",
          networkId: "3",
          fieldsHashes: ["ab2694fac03b0cc9060e9183e6fef0e722996799c4af"],
          chequeSignature: "ab2694fac03b0cc9060e9183e6fef0e722996799c4af",
          requestSignature: "ab2694fac03b0cc9060e9183e6fef0e722996799c4af",
        ));

    final request = P2PReqResNodeModel(
        name: P2PReqResNodeNames.requestKYC, body: kycRequestObj.toJson());
    await FlutterP2pCommunicator.sendRequest(info: request);

    tracker.addEvent(request);
  }

  Future sendLoginRequest() async {
    final loginObj = P2PLoginBodyModel(
        info: _destination,
        payload: P2PLoginPayloadModel(
            session:
                "0x0000000000000000000000000000000000000000000000000000000000000000"));

    final request = P2PReqResNodeModel(
        name: P2PReqResNodeNames.login, body: loginObj.toJson());

    await FlutterP2pCommunicator.sendRequest(info: request);
    tracker.addEvent(request);
  }

  Future sendProvideKYCRequest() async {
    final kycProvideObj = P2PProvideBodyModel(
        info: _destination,
        payload: P2PProvidePayloadModel(
          contract: "ab2694fac03b0cc9060e9183e6fef0e722996799c4af",
          requester: "ab2694fac03b0cc9060e9183e6fef0e722996799c4af",
          provider: "ab2694fac03b0cc9060e9183e6fef0e722996799c4af",
          nonce: "1",
          amount: "200",
          deadline: "1649288586",
          expiresAt: "1649288576",
          networkId: "3",
          fieldsHashes: [
            "729da02e66033b0ef8098a5a33fc49e9a802a58d3f726665a1a90da09dcabedd"
          ],
          chequeSignature:
              "465cc2125666f8b5e25fbfefc0ca6204d8006c3b83eb769f6fd837d1e4ec74b971c6870beb4eae16dc56f5592499ad1c33d2d1351533f88380fc0e753dcf9e55daf649e18425cedcfe8ad658a179f820ac5ec4c6148c75c1ae5f370b7717748387375080a22233920de4ac665e62c7983d00fc7aff151852419f8938dc59187cd5eee5b6fa0facf17235fdc03eaee5ede680afd0df94a2df7ade80a26dc1efa946f0c6bc379cbed06d1d00",
          provideSignature:
              "465cc2125666f8b5e25fbfefc0ca6204d8006c3b83eb769f6fd837d1e4ec74b971c6870beb4eae16dc56f5592499ad1c33d2d1351533f88380fc0e753dcf9e55daf649e18425cedcfe8ad658a179f820ac5ec4c6148c75c1ae5f370b7717748387375080a22233920de4ac665e62c7983d00fc7aff151852419f8938dc59187cd5eee5b6fa0facf17235fdc03eaee5ede680afd0df94a2df7ade80a26dc1efa946f0c6bc379cbed06d1d00",
        ));

    final request = P2PReqResNodeModel(
        name: P2PReqResNodeNames.provideKYC, body: kycProvideObj.toJson());

    await FlutterP2pCommunicator.sendRequest(info: request);
    tracker.addEvent(request);
  }

  Future sendTransmitKYCRequest() async {
    final kycTransmitObj = P2PKYCTransmitBodyModel(
        info: _destination,
        payload: P2PKYCTransmitPayloadModel(
            contract: "ab2694fac03b0cc9060e9183e6fef0e722996799c4af",
            networkId: "3",
            values: [
              P2PKYCTransmitValueModel(
                  data: "6d6f6a74616261706172766172393240676d61696c2e636f6d",
                  pepper:
                      "80aab3cb8f98c940fab64c497bf91c00585a7b6505973a3c82d6f5f4befe5ef91218d8648faf945c374e74264d4b315a3878652576696e5238256947683643632a626d4a4f404846707247796c6a76686c6d675946654a46340000000000000000")
            ],
            transmission:
                "0x729da02e66033b0ef8098a5a33fc49e9a802a58d3f726665a1a90da09dcabedd"));

    final request = P2PReqResNodeModel(
        name: P2PReqResNodeNames.transmitKYC, body: kycTransmitObj.toJson());

    await FlutterP2pCommunicator.sendRequest(info: request);

    tracker.addEvent(request);
  }

  Future addPrivateKey() async {
    final request = P2PReqResNodeModel(
        name: P2PReqResNodeNames.addCoreID,
        body: {"privKey": localNode.peerPrivateKey});

    await FlutterP2pCommunicator.sendRequest(info: request);

    tracker.addEvent(request);
  }

  Future requestPeerId() async {
    final request = P2PReqResNodeModel(name: P2PReqResNodeNames.peerID);

    await FlutterP2pCommunicator.sendRequest(info: request);

    tracker.addEvent(request);
  }

  Future requestAddresses() async {
    final request = P2PReqResNodeModel(name: P2PReqResNodeNames.addrs);

    await FlutterP2pCommunicator.sendRequest(info: request);

    tracker.addEvent(request);
  }

  Future requestCoreIds() async {
    final request = P2PReqResNodeModel(name: P2PReqResNodeNames.coreIDs);

    await FlutterP2pCommunicator.sendRequest(info: request);

    tracker.addEvent(request);
  }

  Future<void> connect() async {
    await Future.forEach(P2P_Nodes, (P2PAddrModel bootstrapNode) async {
      final request = P2PReqResNodeModel(
          name: P2PReqResNodeNames.connect, body: bootstrapNode.toJson());

      await FlutterP2pCommunicator.sendRequest(info: request);
      tracker.addEvent(request);
    });
  }

  Future<void> addDelegateAuth() async {
    final request = P2PReqResNodeModel(
        name: P2PReqResNodeNames.addDelegatedCoreID,
        body: DelegateAuthModel(
                localCoreId: localNode.peerCoreID,
                delegateName: DelegateName.heyo,
                delegatedSignature: localNode.peerDelegatedSignature)
            .toJson());

    await FlutterP2pCommunicator.sendRequest(info: request);
    tracker.addEvent(request);
  }

  Future<void> sendSignalingRequest() async {
    final request = P2PReqResNodeModel(
        name: P2PReqResNodeNames.signaling,
        body: SignalingModel(
                info: _destination,
                payload: SignalingPayloadModel(
                    data:
                        "729da02e66033b0ef8098a5a33fc49e9a802a58d3f726665a1a90da09dcabedd"))
            .toJson());

    await FlutterP2pCommunicator.sendRequest(info: request);
    tracker.addEvent(request);
  }
}
