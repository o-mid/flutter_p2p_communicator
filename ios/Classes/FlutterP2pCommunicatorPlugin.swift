import Flutter
import UIKit
import Mobilecommunicator
enum ConstNames {
    static let responseStream = "responseStream";
    static let requestStream = "requestStream";
    static let startNode = "startNode";
    static let peerSeed = "peerSeed";
    static let networkId =  "networkId";
    static let enableStaticRelays =  "enableStaticRelays";
    static let stopNode = "stopNode";
    static let data = "data";
    static let sendReq = "sendReq";
    static let sendRes = "sendRes";
}
public class SwiftFlutterP2pCommunicatorPlugin: NSObject, FlutterPlugin,FlutterStreamHandler,MobilecommunicatorResponseCallbackProtocol,MobilecommunicatorRequestCallbackProtocol  {
    var  reqSink:FlutterEventSink? = nil;
    var  resSink:FlutterEventSink? = nil;
    var node:MobilecommunicatorNode?=nil

    public func onListen(withArguments arguments: Any?, eventSink events: @escaping FlutterEventSink) -> FlutterError? {
        let args:String = (arguments as? String) ?? "";
               if args == ConstNames.requestStream {
                       reqSink = events;
                   }
               if args == ConstNames.responseStream {
                       resSink = events;
                   }
               return nil
    }

    public func onCancel(withArguments arguments: Any?) -> FlutterError? {
        let args:String = (arguments as? String) ?? "";
        if args == ConstNames.requestStream {
            reqSink = nil;
        }
        if args == ConstNames.responseStream {
            resSink = nil;
        }
        return nil
    }

    private func emit(_ sink: FlutterEventSink?, _ payload: String) {
        if Thread.isMainThread {
            sink?(payload)
        } else {
            DispatchQueue.main.async {
                sink?(payload)
            }
        }
    }

    public func onResponse(_ p0: MobilecommunicatorNode?, p1: String?) {

        if p1 == nil {
            return;
        }
        emit(resSink, p1!)
    }

    public func onRequest(_ p0: MobilecommunicatorNode?, p1: String?) {

        if p1 == nil {
            return;
        }
        emit(reqSink, p1!)
    }
  public static func register(with registrar: FlutterPluginRegistrar) {
    let channel = FlutterMethodChannel(name: "flutter_p2p_communicator", binaryMessenger: registrar.messenger())
    let instance = SwiftFlutterP2pCommunicatorPlugin()
      let resStream = FlutterEventChannel(name: ConstNames.responseStream, binaryMessenger: registrar.messenger())
           resStream.setStreamHandler(instance)
      let reqStream = FlutterEventChannel(name: ConstNames.requestStream, binaryMessenger: registrar.messenger())
           reqStream.setStreamHandler(instance)
    registrar.addMethodCallDelegate(instance, channel: channel)
  }

  public func handle(_ call: FlutterMethodCall, result: @escaping FlutterResult) {
      let args = call.arguments as? Dictionary<String, Any>;
      var error: NSError?
      if call.method==ConstNames.startNode {
          guard let peerSeed = args?[ConstNames.peerSeed] as? String,
                let networkId = args?[ConstNames.networkId] as? String else {
              result(FlutterError(code: "400", message: "missing startNode arguments", details: nil));
              return;
          }
          let enableStaticRelays = (args?[ConstNames.enableStaticRelays] as? Bool) ?? true;

          if node != nil {
              try? node?.stop()
              node = nil
          }
          node = MobilecommunicatorNewNode(peerSeed,networkId, self, self, enableStaticRelays, &error);
          if node != nil {
              result("node started successfully");
          }
          else{
              result(FlutterError(code: "400", message: error?.localizedDescription ?? "node error", details: nil));
          }
          return;
      }
      if call.method==ConstNames.sendReq {
          guard let data = args?[ConstNames.data] as? String else {
              result(FlutterError(code: "400", message: "error, empty data", details: nil));
              return;
          }
          guard let current = node else {
              result(FlutterError(code: "400", message: "node not started", details: nil));
              return;
          }
          current.request(data)
          result("successful req")
          return;
      }
      if call.method==ConstNames.sendRes {
          guard let data = args?[ConstNames.data] as? String else {
              result(FlutterError(code: "400", message: "error, empty data", details: nil));
              return;
          }
          guard let current = node else {
              result(FlutterError(code: "400", message: "node not started", details: nil));
              return;
          }
          current.response(data)
          result("successful res")
          return;
      }
      if call.method==ConstNames.stopNode {
          if node != nil {
              do{
                  try node?.stop();
                  node = nil
                  result("node stopped");
              }
              catch{
                  result(FlutterError(code: "400", message: "error in stop node", details: nil));
              }
          }
          else{
              result(FlutterError(code: "400", message: "node not started", details: nil));
          }
          return;
      }

    result(FlutterMethodNotImplemented)
  }
}
