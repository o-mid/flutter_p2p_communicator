#import "FlutterP2pCommunicatorPlugin.h"
#if __has_include(<flutter_p2p_communicator/flutter_p2p_communicator-Swift.h>)
#import <flutter_p2p_communicator/flutter_p2p_communicator-Swift.h>
#else
// Support project import fallback if the generated compatibility header
// is not copied when this plugin is created as a library.
// https://forums.swift.org/t/swift-static-libraries-dont-copy-generated-objective-c-header/19816
#import "flutter_p2p_communicator-Swift.h"
#endif

@implementation FlutterP2pCommunicatorPlugin
+ (void)registerWithRegistrar:(NSObject<FlutterPluginRegistrar>*)registrar {
  [SwiftFlutterP2pCommunicatorPlugin registerWithRegistrar:registrar];
}
@end
