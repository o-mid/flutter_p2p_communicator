import 'package:flutter_p2p_communicator/model/delegate_auth_model.dart';
import 'package:flutter_p2p_communicator/model/req_res_model.dart';
import 'package:flutter_p2p_communicator/model/signaling_model.dart';
import 'package:flutter_p2p_communicator/model/transfer_model.dart';
import 'package:flutter_p2p_communicator/utils/event_extension.dart';
import 'package:flutter_test/flutter_test.dart';

void main() {
  test('P2PReqResNodeModel reads signaling and delegated names', () {
    final signaling = P2PReqResNodeModel.fromJSON({
      'id': '2',
      'name': 'signaling',
      'body': {'payload': {'data': 'aa'}},
    });
    expect(signaling.name, P2PReqResNodeNames.signaling);
    expect(signaling.id, '2');

    final delegated = P2PReqResNodeModel.fromJSON({
      'name': 'addDelegatedCoreID',
      'body': {'localCoreId': 'abc'},
    });
    expect(delegated.name, P2PReqResNodeNames.addDelegatedCoreID);
  });

  test('delegate transfer json keeps remotePeerID when it is set', () {
    final json = P2PTransferModel(
      localCoreID: 'local',
      remotePeerID: 'peer-1',
      delegateRemote: DelegateRemoteModel(
        remoteDelegatedCoreID: 'remote',
        remoteDelegateName: DelegateName.heyo,
      ),
    ).toJson();

    expect(json['localCoreID'], 'local');
    expect(json['remotePeerID'], 'peer-1');
    expect(json['remoteDelegatedCoreID'], 'remote');
    expect(json['remoteDelegateName'], 'heyo');
  });

  test('signaling model round trip', () {
    final model = SignalingModel(
      info: P2PTransferModel(
        localCoreID: 'local',
        remotePeerID: 'peer-1',
        delegateRemote: DelegateRemoteModel(
          remoteDelegatedCoreID: 'remote',
          remoteDelegateName: DelegateName.heyo,
        ),
      ),
      payload: SignalingPayloadModel(data: 'abcd'),
    );

    final json = model.toJson();
    expect(json['payload']['data'], 'abcd');
    expect(json['info']['remotePeerID'], 'peer-1');
    expect(json['info']['remoteDelegatedCoreID'], 'remote');
    expect(json['info']['localCoreID'], 'local');
  });

  test('log redaction hides key material', () {
    final redacted = redactForLog({
      'privKey': 'should-not-appear',
      'nested': {'delegatedSignature': 'sig', 'ok': true},
    }) as Map;

    expect(redacted['privKey'], '<redacted>');
    expect((redacted['nested'] as Map)['delegatedSignature'], '<redacted>');
    expect((redacted['nested'] as Map)['ok'], true);
  });
}
