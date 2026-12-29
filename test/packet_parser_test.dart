import 'package:flutter_p2p_communicator/model/packet_parser.dart';
import 'package:flutter_p2p_communicator/model/req_res_model.dart';
import 'package:flutter_test/flutter_test.dart';

void main() {
  test('a signaling packet still parses', () {
    final parsed = parseNodeEvent(
      '{"id":"2","name":"signaling","body":{"payload":{"data":"aa"}}}',
    );
    expect(parsed, isNotNull);
    expect(parsed!.name, P2PReqResNodeNames.signaling);
    expect(parsed.id, '2');
  });

  test('a numeric id is kept as text', () {
    final parsed = parseNodeEvent('{"id":7,"name":"peerID"}');
    expect(parsed, isNotNull);
    expect(parsed!.id, '7');
  });

  test('malformed json is dropped', () {
    expect(parseNodeEvent('{'), isNull);
    expect(parseNodeEvent(''), isNull);
    expect(parseNodeEvent(null), isNull);
  });

  test('an unknown protocol name is dropped', () {
    expect(
      parseNodeEvent('{"id":"1","name":"notAProtocol","body":{}}'),
      isNull,
    );
  });

  test('a non-map body is dropped', () {
    expect(
      parseNodeEvent('{"id":"1","name":"peerID","body":"oops"}'),
      isNull,
    );
  });

  test('fromJSON still throws on a bad packet', () {
    expect(
      () => P2PReqResNodeModel.fromJSON({'name': 'notAProtocol'}),
      throwsFormatException,
    );
  });
}
