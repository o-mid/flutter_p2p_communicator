# flutter_p2p_communicator
A Flutter plugin package for P2P (peer-to-peer) communication.

Credits: the original plugin comes from the CorePass team. The package name is `net.p2p.corepass.flutter_p2p_communicator`, and the original README points at `git.energy/corepass/flutter_p2p_communicator`.

The December 2026 work on this copy was done with AI assistance.

## History

This tree started as a local copy of version 1.16.0 dated 21 November 2023. The 1.0.1 tree named as the first source does not export `delegate_auth_model.dart` or `signaling_model.dart`, and it has no `addDelegatedCoreID` or `signaling` request names. Heyo imports those files and names, so 1.16.0 is the closest local copy.

The private git pin Heyo used, `3a386588` / package version 1.30.0, is not in any local git history that was checked. A stale `package_config.json` still named that cache folder, but the folder itself is gone.

In December 2026 the plugin was revisited: iOS start and result handling, payload logging, and a few Dart stream and JSON details were fixed. Sample node keys in the example app were removed before this copy was published. A later pass drops a packet the parser cannot read, and `sendReq` or `sendRes` now fail when the node is not started.

`startNode` still takes `enableStaticRelays`. An `enableProd` argument is accepted and ignored, because this native build has no such flag.

The example app still imports `core_web3dart` and `flutter_bip39`. Those private git dependencies were removed from `example/pubspec.yaml` so the plugin itself can resolve without that server. The example will not run until those packages are available another way.

The iOS `Mobilecommunicator.xcframework` binaries are stored with Git LFS. The 1.16.0 copy on the SSD had framework symlinks saved as plain files. Those links are restored here.

## Overview
This plugin provides a convenient way to facilitate peer-to-peer communication in Flutter applications.
It allows seamless communication between devices over a blockchain network.

## Features
- Easy integration and usage with Flutter applications.
- Simple and intuitive API for establishing P2P connections.
- Support for multiple blockchain networks.


## Breaking Changes from 1.14.1 to 1.15.0

- localCoreID removed from `DelegateRemoteModel` (Pass it to the P2PTransferModel directly, now).
- `DelegateRemoteModel` now, will have a `localDelegatedCoreID` in response cases (`fromJson()`)
- `delegatedCoreId` renamed to `remotedelegatedCoreID` in `DelegateRemoteModel`
- `delegateName` renamed to `remoteDelegateName` in `DelegateRemoteModel`

So, the old way in sending was: 
```dart
final P2PReqResNodeModel _info = P2PReqResNodeModel(
  name: P2PReqResNodeNames.oneOfProtocolNames,
  body: P2PRequestBodyModel(
    info: P2PTransferModel(
      delegateRemote: DelegateRemoteModel(
        localCoreID: localCoreId, // Your local CoreID as always
        delegatedCoreID: destinationCoreId, // Destination peer CorePass CoreID
        remoteDelegateName: DelegateName.heyo, // Destination peer delegateName
      )
    ), 
    payload: P2PRequestPayloadModel(
      // payload fields
    ),
  )
);

```
But from now on:
```dart
final P2PReqResNodeModel _info = P2PReqResNodeModel(
  name: P2PReqResNodeNames.oneOfProtocolNames,
  body: P2PRequestBodyModel(
    info: P2PTransferModel(
            
            localCoreID: localCoreId, // Your local CoreID as always
            
            delegateRemote: DelegateRemoteModel(
              remotedelegatedCoreID: destinationCoreId, // Destination peer CorePass CoreID
              remoteDelegateName: DelegateName.heyo, // Destination peer delegateName
      )
    ), 
    payload: P2PRequestPayloadModel(
      // payload fields
    ),
  )
);

await FlutterP2pCommunicator.sendRequest(info: _info);
```
## Installation
To use this plugin, add `flutter_p2p_communicator` as a dependency in your `pubspec.yaml` file.

```yaml
dependencies:
  flutter_p2p_communicator:
    git:
      url: https://github.com/o-mid/flutter_p2p_communicator.git
      ref: main
```
Then run:
```bash
flutter pub get
```
## Usage
Import the package in your Dart files:

```dart
import 'package:flutter_p2p_communicator/flutter_p2p_communicator.dart';
```

### Initializing

To start the P2P node and initialize the plugin, first you need to prepare a seed for your node (using [`flutter_bip39`](https://git.energy/corepass/flutter_bip39) and [`core_web3dart`](https://git.energy/corepass/core-web3dart) packages).
You can use the following code snippet:

```dart
void main() async {
  // Generate a mnemonic and convert it to a seed
  final mnemonic = generateMnemonic();
  final seed = mnemonicToSeed(mnemonic);

  // Convert the seed to hexadecimal
  final peerSeed = bytesToHex(seed.goldilockKeySeed);

  // Specify the network ID
  final networkId = 3;

  // Start the P2P node
  await FlutterP2pCommunicator.startNode(
    peerSeed: peerSeed,
    networkId: networkId.toString(),
    enableStaticRelays: false,
    // Default is [true]
    printLogs: false,
    // Default is [true]
    printTimeLog: false, // Default is [true]
  );
}
```

In this example, we first generate a mnemonic using the `generateMnemonic()` function. Then, we convert the mnemonic to a seed using the `mnemonicToSeed()` function. Next, we convert the seed to hexadecimal using the `bytesToHex()` function. Finally, we start the P2P node by calling `FlutterP2pCommunicator.startNode()` with the peer seed and network ID as parameters.

Tip: Pass `printLogs = true` (the default value) to have detailed printing logs in the console for each sending/receiving request/response.
### Listen to events streams

This plugin provides two streams of data: `requestStream` and `responseStream`. The emitted events in these two streams follow the `P2PReqResNodeModel` model. Here is the code for the model:

```dart
class P2PReqResNodeModel {
  final P2PReqResNodeNames name;
  final Map<String, dynamic>? body;
  final String? error;
  String? id;
  
  /// Other method
}

// All the possible event name (aka Protocols)
enum P2PReqResNodeNames {
  peerID,
  addCoreID,
  addDelegatedCoreID,
  coreIDs,
  addrs,
  connect,
  advertise,
  login,
  requestKYC,
  provideKYC,
  transmitKYC,
  signaling
}
```

In the `requestStream`, the requests from other nodes will be emitted. Upon receiving a request, you can use the `sendResponse` method of `flutter_p2p_communicator` to send a response.

In the `responseStream`, the responses from other peers to our `sendRequest` calls will be emitted. This means that we use the `sendRequest` method in this stream.

#### Example:

```dart
void main() {
  
  // ... After Initializing the node

  // Receive requests from other nodes
  FlutterP2pCommunicator.requestStream.listen((event) {
    // Handle the received request
    print('Received request: $event');

    // Send a response
    FlutterP2pCommunicator.sendResponse();
  });

  // Receive responses from other peers
  FlutterP2pCommunicator.responseStream.listen((event) {
    // Handle the received response
    print('Received response: $event');
    
    // Send request
    FlutterP2pCommunicator.sendRequest();
  });
}
```

### Register and Connect our peer through the network

After initializing our listeners to events streams, we have to generate and add a private key to our node and send connect requests to each bootstrap node of the network, you can use the following code:

```dart
    // Convert Seed GoldilockSeed to Private Key
final privateKey =
bytesToHex(generateNewPrivateKey(bytesToHex(seed.goldilockKeySeed), 0));

// Send an "addCoreID" request to add the private key to your node
final P2PReqResNodeModel _privToAdd = P2PReqResNodeModel(
  name: P2PReqResNodeNames.addCoreID,
  body: {"privKey": privateKey},
);

await FlutterP2pCommunicator.sendRequest(info: _privToAdd);

// Iterate through the P2P_Nodes (bootstraps nodes in network pre-defined in the package) and send a "connect" request to each node
await Future.forEach(P2P_Nodes, (P2PAddrModel bootstrapNode) async {
  final P2PReqResNodeModel _info = P2PReqResNodeModel(
    name: P2PReqResNodeNames.connect,
    body: bootstrapNode.toJson()
);
  await FlutterP2pCommunicator.sendRequest(info: _info);
});
```

### Advertise our peer through the network
Now we need to advertise the node, So in the body of our responseStream listener we will wait for the response to the connect requests that we made just now, and after that, we will advertise our node to get peer ID and addresses:
```dart
// Receive responses from other peers
FlutterP2pCommunicator.responseStream.listen((event) {
    
    // ...
    // Other code
    // ...
    
    // Wait for the response to the connect request
    // Advertise our node
    if (event.name == P2PReqResNodeNames.connect && event.error == null) {
      
      final _info = P2PReqResNodeModel(name: P2PReqResNodeNames.advertise);
      await FlutterP2pCommunicator.sendRequest(info: _info);
      
      /* -------------------------------------------------------------------------- */
      /*        request our associated peerID, General Addresses and CoreID         */
      /* -------------------------------------------------------------------------- */
      await FlutterP2pCommunicator.sendRequest(
        info: P2PReqResNodeModel(name: P2PReqResNodeNames.peerID),
      );
      await FlutterP2pCommunicator.sendRequest(
        info: P2PReqResNodeModel(name: P2PReqResNodeNames.addrs),
      );
      await FlutterP2pCommunicator.sendRequest(
        info: P2PReqResNodeModel(name: P2PReqResNodeNames.coreIDs),
      );
  }
});
```
Now, our node is ready and advertised in the network, and we can use it to communicate with other peers.
### Stop the node
Also, you can stop the node by calling `stopNode` method.
```dart
await FlutterP2pCommunicator.stopNode();
```

## Delegate Authentication Using CorePass
Imagine an app that wants to use another user's corepass ID to connect with him (because he has his friend's corepass ID and has already received his KYC info in his CorePass).
Now, since the app does not have the private key of CorePass, it cannot run the P2P node for the CorePass ID and, hence, cannot connect to a peer using the CorePass ID.

So, Delegate Authentication is a way to authenticate a user/app without the need to share the private key of CorePass and still be able to communicate with other nodes using their CorePass ID.
To use this feature, you need to follow these steps:

#### 1. Sign your received coreID (from coreIDs request in [Advertise](#advertise-our-peer-through-the-network) step) using CorePass (by calling [this scheme](https://docs.corepass.net/docs/corepass-protocol/CorePassProtocol#request-signature)) and CorePass will return the signed address to your app.

* Example REQUEST:
```
corepass:sign/?data=cb105410c9f8a280bfcf982c928ac74a1d42505df36c&conn=p2p:&dl=1696778201&type=app-link
```
* Example RESPONSE:
```
signature=0x2a5b57e5246f0fe845a548174edd602e6205979063ad60208f29f0473639f5f6a82d2acbe11f0d761d0310a6640f88ed5d47419cf3d6acab002e72559d6931d0e7ca13566a5859fa42bb6ea123d88ba2e98b22f99d0bbee783159faa86499c63d6f3df313ff5d5c373937e00d6ec6c732b00969059ca52404f1069d7b573ee052fec72c82a87d02c4964b46b0e9b85a39bf79c56fb12b35cc49ee0a17cadd5519a44bdac457703bad90000&coreID=cb275070c9f8a280bfcf982c928ac74a1d42505df36c
```
With the signature and CorePass's node coreID, you are ready to move forward.

#### 2. After that, your app should add this created signature to its node using [addDelegatedCoreID protocol](#3-adddelegatedcoreid) to be able to communicate with other peers using this signature.
#### 3. Now you have delegated authentication from CorePass, so now you can communicate with other peers using your `CorePass CoreId` and other peer's `CorePass CoreId` **(as long as they also have done delegated authentication from CorePass)**.
#### 4. So, now you can use this information to send requests to other peers like this:
```json lines
{
      "name": "oneOfProtocolNames",
      "id": "10",
      "body": {
        "info": {
          // Important part of the request
          "localCoreID": "cb105410c9f8a280bfcf982c928ac74a1d42505df36c", // Your local CoreID as always
          "delegatedCoreID": "ce069dd5c64be792ead656ce868b49b67cf8160a8729", // Destination peer CorePass CoreID
          "delegateName": "heyo" // Destination peer delegateName
        },
        "payload": {
          // payload fields
        }
      }
}
```
(**Deprecated in 1.15.0 [Use this instead](#breaking-changes-from-1141-to-1150)**) Also, in code, you can use the provided models to send desired requests:
```dart
final P2PReqResNodeModel _info = P2PReqResNodeModel(
  name: P2PReqResNodeNames.oneOfProtocolNames,
  body: P2PRequestBodyModel(
    info: P2PTransferModel(
      delegateRemote: DelegateRemoteModel(
        localCoreID: localCoreId, // Your local CoreID as always
        delegatedCoreID: destinationCoreId, // Destination peer CorePass CoreID
        delegateName: DelegateName.heyo, // Destination peer delegateName
      )
    ), 
    payload: P2PRequestPayloadModel(
      // payload fields
    ),
  )
);

await FlutterP2pCommunicator.sendRequest(info: _info);
```

## Request and Response names (Protocols)
As we've seen in (`P2PReqResNodeNames` enum) this plugin uses a protocol to communicate between peers, and we use this protocol as a name for requests and responses. Here is the list of all the possible protocols:
### 1. peerID
It is used to request the peerID of the node from the network.
example:
```dart
await FlutterP2pCommunicator.sendRequest(
  info: P2PReqResNodeModel(name: P2PReqResNodeNames.peerID));
```
### 2. addCoreID
It is used to add a private key to the node.
example:
```dart
final P2PReqResNodeModel _privToAdd = P2PReqResNodeModel(
  name: P2PReqResNodeNames.addCoreID,
  body: {"privKey": _yourNodePrivateKey},
);
await FlutterP2pCommunicator.sendRequest(info: _privToAdd);
```

### 3. addDelegatedCoreID
It is used to add a delegated authenticate key to the node. the signature should be provided from CorePass by calling this [deeplink](https://docs.corepass.net/docs/corepass-protocol/CorePassProtocol/#request-signature), and then you have can add it to the peer.
example:
```dart
final delegatedAuth = DelegateAuthModel(
    localCoreId: localCoreId,
    delegateName: DelegateName.heyo,
    delegatedSignature: 'signedAddressByCorePass');

await FlutterP2pCommunicator.sendRequest(
  info: P2PReqResNodeModel(
    name: P2PReqResNodeNames.addDelegatedCoreID,
    body: delegatedAuth.toJson())
);
```
### 4. coreIDs
It is used to get all the core id of the node.
example:
```dart
await FlutterP2pCommunicator.sendRequest(
  info: P2PReqResNodeModel(name: P2PReqResNodeNames.coreIDs));
```
### 5. addrs
It is used to get all the node addresses so the node will be accessible through these addresses.
example:
```dart
await FlutterP2pCommunicator.sendRequest(
  info: P2PReqResNodeModel(name: P2PReqResNodeNames.addrs));
```
### 6. connect
It is used to connect to a bootstrap node. example:
```dart
final P2PReqResNodeModel _info = P2PReqResNodeModel(
  name: P2PReqResNodeNames.connect,
    
  // This is a bootstrap node. You should use P2P_Nodes to get the list of all the bootstrap nodes.
  body: P2PAddrModel(
      id: "QmaCpDMGvV2BGHeYERUEnRQAwe3N8SzbUtfsmvsqQLuvuJ", 
      addrs: ["/ip4/104.131.131.82/tcp/4001"]).toJson(),
  );
// 
await FlutterP2pCommunicator.sendRequest(info: _info);
```
### 7. advertise
It is used to advertise the node. example:
```dart
final _info = P2PReqResNodeModel(name: P2PReqResNodeNames.advertise);
await FlutterP2pCommunicator.sendRequest(info: _info);
```
### 8. login
It is used to login to a node.
example:
```dart 
  // Body object
final _loginObj = P2PLoginBodyModel(
    info: P2PTransferModel(
        localCoreID: localCoreId, remoteCoreID: destinationCoreId), 
    payload: P2PLoginPayloadModel(
        session: "0xcb347327926beb594903ddd8b2100d0570e85d70914d"));
  
  // Sending Login Request
await FlutterP2pCommunicator.sendRequest(
  info: P2PReqResNodeModel(
    name: P2PReqResNodeNames.login, body: _loginObj.toJson()));
```
### 9. requestKYC
It is used to request a KYC from a receiving node. example:
```dart
// KYC Request Object
final _kycRequestObj = P2PRequestBodyModel(
    info: P2PTransferModel(
        localCoreID: localCoreId, remoteCoreID: destinationCoreId),
    payload: P2PRequestPayloadModel(
      contract: "cb347327926beb594903ddd8b2100d0570e85d70914d",
      requester: "cb347327926beb594903ddd8b2100d0570e85d70914d",
      provider: "cb347327926beb594903ddd8b2100d0570e85d70914d",
      nonce: "23",
      amount: "22",
      deadline: "2222",
      expiresAt: "1111",
      networkId: "1",
      fieldsHashes: ["cb347327926beb594903ddd8b2100d0570e85d70914d"],
      chequeSignature: "cb347327926beb594903ddd8b2100d0570e85d70914d",
      requestSignature: "cb347327926beb594903ddd8b2100d0570e85d70914d",
));

// Sending KYC Request
await FlutterP2pCommunicator.sendRequest(
  info: P2PReqResNodeModel(
    name: P2PReqResNodeNames.requestKYC,
    body: _kycRequestObj.toJson()
  )
);
```
### 10. provideKYC
It is used to provide a KYC to a requesting node. example:
```dart
final _kycProvideObj = P2PProvideBodyModel(
    info: P2PTransferModel(localCoreID: localCoreId, remoteCoreID: destinationCoreId),
    payload: P2PProvidePayloadModel(
      contract: "cb347327926beb594903ddd8b2100d0570e85d70914d",
      requester: "cb347327926beb594903ddd8b2100d0570e85d70914d",
      provider: "cb347327926beb594903ddd8b2100d0570e85d70914d",
      nonce: "23",
      amount: "22",
      deadline: "2222",
      expiresAt: "1111",
      networkId: "1",
      fieldsHashes: ["cb347327926beb594903ddd8b2100d0570e85d70914d"],
      chequeSignature: "cb347327926beb594903ddd8b2100d0570e85d70914d",
      provideSignature: "cb347327926beb594903ddd8b2100d0570e85d70914d",
));

// Sending KYC Provide Request 
await FlutterP2pCommunicator.sendRequest(
  info: P2PReqResNodeModel(
    name: P2PReqResNodeNames.provideKYC,
    body: _kycProvideObj.toJson())
);
```
### 11. transmitKYC
It is used to transmit a KYC to a receiving node. example:
```dart
// KYC Transmit Object
final _kycTransmitObj = P2PKYCTransmitBodyModel(
    info: P2PTransferModel(localCoreID: localCoreId, remoteCoreID: destinationCoreId),
    payload: P2PKYCTransmitPayloadModel(
        contract: "cb347327926beb594903ddd8b2100d0570e85d70914d",
        networkId: "1",
        values: [
        P2PKYCTransmitValueModel(
        data: "6d6f6a74616261706172766172393240676d61696c2e636f6d",
        pepper: "80aab3cb8f98c940fab64c497bf91c00585a7b6505973a3c82d6f5f4befe5ef91218d8648faf945c374e74264d4b315a3878652576696e5238256947683643632a626d4a4f404846707247796c6a76686c6d675946654a46340000000000000000")
        ],
        transmission: "0x729da02e66033b0ef8098a5a33fc49e9a802a58d3f726665a1a90da09dcabedd"));

// Sending KYC Transmit Request
await FlutterP2pCommunicator.sendRequest(
  info: P2PReqResNodeModel(
    name: P2PReqResNodeNames.transmitKYC,
    body: _kycTransmitObj.toJson())
);
```
### 12. signaling
It is used to send a signaling request to a receiving node. example:
```dart
// Signaling Object
final p2pSignalingObj = SignalingModel(
        info: P2PTransferModel(
          localCoreID: localCoreId,
          remoteCoreID: destinationCoreId,
        ), 
        payload: SignalingPayloadModel(
                data:
                "729da02e66033b0ef8098a5a33fc49e9a802a58d3f726665a1a90da09dcabedd"));

// Sending KYC Transmit Request
await FlutterP2pCommunicator.sendRequest(
  info: P2PReqResNodeModel(
    name: P2PReqResNodeNames.signaling,
    body: p2pSignalingObj.toJson())
);
```

## Error handling
Errors will specify in `P2PReqResNodeModel` model.

There are two types of errors:  Immediate & Receiving Party error.

- Immediate Error: This error is from your side and happens when something was expected, and the passed data was something else. This kind of error will be in the `error` field of `P2PReqResNodeModel` model.
  For example, when you are about to use the `login` request, you should pass a session ID as a hexadecimal string. If you pass something wrong, the `error` field will be filled with an error message like this `encoding/hex: invalid byte: U+0073'`.

```dart
// Receive responses from other peers
FlutterP2pCommunicator.responseStream.listen((event) {
  
  print(event.error); // encoding/hex: invalid byte: U+0073 's'

});
```
- Receiving Party Error: This type of error is from the receiving party and happens when the receiving party cannot handle the request. This kind of error will be in the body of `P2PReqResNodeModel` model (Not in the dedicated `error` field).
  For example, when you are about to send `requestKYC` request but the receiving party determines that this KYC is expired, so as response to this request, the body of `P2PReqResNodeModel` model will be filled with the error message like this `{"error": "this kyc is expired"}`.

```dart
// Receive responses from other peers
FlutterP2pCommunicator.responseStream.listen((event) {
  
  print(event.body); // {"error":"this kyc is expired"}

});
```

## Request Retrying Mechanism
As there is no guarantee that the communication will happen 100% of the time and the receiving party will be able to receive your request, you should include a retry mechanism in your code. To ensure communication, it is recommended to call `sendRequest`s at least 5-10 times (with 3-5 second intervals in between). As an example:

```dart
int numOfTries = 0;

await Future.doWhile(() async {
  numOfTries++;
  await FlutterP2pCommunicator.sendRequest(
    info: P2PReqResNodeModel(
      name: P2PReqResNodeNames.onOfProtocolsName,
      body: object.toJson(),
    ),
  );
  await Future.delayed(const Duration(seconds: 5));

  if (yourRequestTracker == true) {
    return;
  } else {
    if (numOfTries > RETRY_LIMIT) { // RETRY_LIMIT = 10
      showSomeError("Maybe the receiving party is offline");
      return;
    } else {
      await Future.delayed(const Duration(seconds: 5));
      return;
    }
  }
});
```

## Example
A complete example is in the [`example`](https://git.energy/corepass/flutter_p2p_communicator/-/tree/master/example) folder.




