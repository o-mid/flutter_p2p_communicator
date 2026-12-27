import 'package:flutter/foundation.dart';
import 'package:flutter/services.dart';

import 'flutter_p2p_communicator_platform_interface.dart';

/// An implementation of [FlutterP2pCommunicatorPlatform] that uses method channels.
class MethodChannelFlutterP2pCommunicator extends FlutterP2pCommunicatorPlatform {
  /// The method channel used to interact with the native platform.
  @visibleForTesting
  final methodChannel = const MethodChannel('flutter_p2p_communicator');

  @override
  Future<String?> getPlatformVersion() async {
    final version = await methodChannel.invokeMethod<String>('getPlatformVersion');
    return version;
  }
}
