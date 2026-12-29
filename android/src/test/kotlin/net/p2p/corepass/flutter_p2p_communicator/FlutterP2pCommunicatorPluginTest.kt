package net.p2p.corepass.flutter_p2p_communicator

import io.flutter.plugin.common.MethodCall
import io.flutter.plugin.common.MethodChannel
import kotlin.test.Test
import org.mockito.Mockito

internal class FlutterP2pCommunicatorPluginTest {
  @Test
  fun onMethodCall_unknownMethod_returnsNotImplemented() {
    val plugin = FlutterP2pCommunicatorPlugin()

    val call = MethodCall("getPlatformVersion", null)
    val mockResult: MethodChannel.Result = Mockito.mock(MethodChannel.Result::class.java)
    plugin.onMethodCall(call, mockResult)

    Mockito.verify(mockResult).notImplemented()
  }

  @Test
  fun onMethodCall_sendReqWithoutData_returnsError() {
    val plugin = FlutterP2pCommunicatorPlugin()

    val call = MethodCall("sendReq", null)
    val mockResult: MethodChannel.Result = Mockito.mock(MethodChannel.Result::class.java)
    plugin.onMethodCall(call, mockResult)

    Mockito.verify(mockResult).error("400", "error, empty data", "error, empty data")
  }

  @Test
  fun onMethodCall_sendReqWithoutNode_returnsError() {
    val plugin = FlutterP2pCommunicatorPlugin()

    val call = MethodCall("sendReq", mapOf("data" to "{\"name\":\"peerID\"}"))
    val mockResult: MethodChannel.Result = Mockito.mock(MethodChannel.Result::class.java)
    plugin.onMethodCall(call, mockResult)

    Mockito.verify(mockResult).error("400", "node not started", "node not started")
  }

  @Test
  fun onMethodCall_startNodeWithoutSeed_returnsError() {
    val plugin = FlutterP2pCommunicatorPlugin()

    val call = MethodCall("startNode", mapOf("networkId" to "3"))
    val mockResult: MethodChannel.Result = Mockito.mock(MethodChannel.Result::class.java)
    plugin.onMethodCall(call, mockResult)

    Mockito.verify(mockResult).error("400", "missing startNode arguments", "missing startNode arguments")
  }
}
