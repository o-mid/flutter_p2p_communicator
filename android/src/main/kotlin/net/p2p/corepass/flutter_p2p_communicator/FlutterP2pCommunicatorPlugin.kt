package net.p2p.corepass.flutter_p2p_communicator

import android.app.Activity
import androidx.annotation.NonNull

import io.flutter.embedding.engine.plugins.FlutterPlugin
import io.flutter.embedding.engine.plugins.activity.ActivityAware
import io.flutter.embedding.engine.plugins.activity.ActivityPluginBinding
import io.flutter.plugin.common.EventChannel
import io.flutter.plugin.common.MethodCall
import io.flutter.plugin.common.MethodChannel
import io.flutter.plugin.common.MethodChannel.MethodCallHandler
import io.flutter.plugin.common.MethodChannel.Result
import mobilecommunicator.*

/** FlutterP2pCommunicatorPlugin */
class FlutterP2pCommunicatorPlugin: FlutterPlugin, MethodCallHandler,EventChannel.StreamHandler,
  ActivityAware,ResponseCallback,RequestCallback {
  val responseStream= "responseStream"
  val requestStream  = "requestStream"
  val startNode  = "startNode"
  val peerSeed  = "peerSeed"
  val networkId = "networkId"
  val enableStaticRelays = "enableStaticRelays"
  val stopNode = "stopNode"
  val data  = "data"
  val sendReq  = "sendReq"
  val sendRes  = "sendRes"
  private lateinit var channel : MethodChannel
  private lateinit var reqStream : EventChannel
  private var reqSink:EventChannel.EventSink? = null;
  private lateinit var resStream : EventChannel
  private var resSink:EventChannel.EventSink? = null;
  private var node:Node?=null
  private var  activity: Activity? = null;

  override fun onAttachedToEngine(@NonNull flutterPluginBinding: FlutterPlugin.FlutterPluginBinding) {
    channel = MethodChannel(flutterPluginBinding.binaryMessenger, "flutter_p2p_communicator")
    channel.setMethodCallHandler(this)
    resStream = EventChannel(flutterPluginBinding.binaryMessenger, responseStream)
    resStream.setStreamHandler(this)
    reqStream = EventChannel(flutterPluginBinding.binaryMessenger, requestStream)
    reqStream.setStreamHandler(this)
  }

  override fun onMethodCall(@NonNull call: MethodCall, @NonNull result: Result) {
    if (call.method == startNode) {
      val _seed = call.argument<String>(peerSeed)
      val _networkId = call.argument<String>(networkId)

      val _enableStaticRelays = call.argument<Boolean>(enableStaticRelays) ?: true

      node = Mobilecommunicator.newNode(_seed, _networkId, this, this, _enableStaticRelays);
      if (node == null) {
        result.error("400", "node not started", "node not started");
        return;
      }
      result.success("node started");
    }
    else if(call.method==sendReq){
      val _dt = call.argument<String>(data)
      if (_dt==null){
        result.error("400","error, empty data","error, empty data");
        return;
      }
      node?.request(_dt)
      result.success("successful req")
    }
    else if(call.method==sendRes){
      val _dt = call.argument<String>(data)
      if (_dt==null){
        result.error("400","error, empty data","error, empty data");
        return;
      }
      node?.response(_dt)
      result.success("successful res")
    }
    else if(call.method==stopNode){
      if (node==null){
        result.error("400","node not started","node not started");
        return ;
      }
      node?.stop();
      result.success("successful stop")

    }
    else {
      result.notImplemented()
    }
  }

  override fun onDetachedFromEngine(@NonNull binding: FlutterPlugin.FlutterPluginBinding) {
    channel.setMethodCallHandler(null)
  }

  override fun onListen(arguments: Any?, events: EventChannel.EventSink?) {
    if (arguments==requestStream){
      reqSink = events;
    }
    if (arguments==responseStream){
      resSink = events;
    }
  }

  override fun onCancel(arguments: Any?) {
    if (arguments==requestStream){
      reqSink = null;
    }
    if (arguments==responseStream){
      resSink = null;
    }
  }


  override fun onAttachedToActivity(binding: ActivityPluginBinding) {
    this.activity = binding.activity;

  }

  override fun onDetachedFromActivityForConfigChanges() {
  }

  override fun onReattachedToActivityForConfigChanges(binding: ActivityPluginBinding) {
  }

  override fun onDetachedFromActivity() {
    this.activity = null;
  }

  override fun onResponse(p0: Node?, p1: String?) {
    if (p1 == null){
      return;
    }

    activity?.runOnUiThread{
      resSink?.success(p1)
    }
  }

  override fun onRequest(p0: Node?, p1: String?) {
    if (p1 == null){
      return;
    }
    activity?.runOnUiThread{
      reqSink?.success(p1)
    }
  }
}
