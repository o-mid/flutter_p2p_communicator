import 'package:plugin_platform_interface/plugin_platform_interface.dart';

import 'flutter_p2p_communicator_method_channel.dart';

abstract class FlutterP2pCommunicatorPlatform extends PlatformInterface {
  /// Constructs a FlutterP2pCommunicatorPlatform.
  FlutterP2pCommunicatorPlatform() : super(token: _token);

  static final Object _token = Object();

  static FlutterP2pCommunicatorPlatform _instance = MethodChannelFlutterP2pCommunicator();

  /// The default instance of [FlutterP2pCommunicatorPlatform] to use.
  ///
  /// Defaults to [MethodChannelFlutterP2pCommunicator].
  static FlutterP2pCommunicatorPlatform get instance => _instance;

  /// Platform-specific implementations should set this with their own
  /// platform-specific class that extends [FlutterP2pCommunicatorPlatform] when
  /// they register themselves.
  static set instance(FlutterP2pCommunicatorPlatform instance) {
    PlatformInterface.verifyToken(instance, _token);
    _instance = instance;
  }

  Future<String?> getPlatformVersion() {
    throw UnimplementedError('platformVersion() has not been implemented.');
  }
}
