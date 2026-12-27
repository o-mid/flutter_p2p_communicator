import 'package:flutter_test/flutter_test.dart';
import 'package:flutter_p2p_communicator/flutter_p2p_communicator.dart';
import 'package:flutter_p2p_communicator/flutter_p2p_communicator_platform_interface.dart';
import 'package:flutter_p2p_communicator/flutter_p2p_communicator_method_channel.dart';
import 'package:plugin_platform_interface/plugin_platform_interface.dart';

class MockFlutterP2pCommunicatorPlatform
    with MockPlatformInterfaceMixin
    implements FlutterP2pCommunicatorPlatform {

  @override
  Future<String?> getPlatformVersion() => Future.value('42');
}

void main() {
  final FlutterP2pCommunicatorPlatform initialPlatform = FlutterP2pCommunicatorPlatform.instance;

  test('$MethodChannelFlutterP2pCommunicator is the default instance', () {
    expect(initialPlatform, isInstanceOf<MethodChannelFlutterP2pCommunicator>());
  });

  test('getPlatformVersion', () async {
    FlutterP2pCommunicator flutterP2pCommunicatorPlugin = FlutterP2pCommunicator();
    MockFlutterP2pCommunicatorPlatform fakePlatform = MockFlutterP2pCommunicatorPlatform();
    FlutterP2pCommunicatorPlatform.instance = fakePlatform;

    expect(await flutterP2pCommunicatorPlugin.getPlatformVersion(), '42');
  });
}
