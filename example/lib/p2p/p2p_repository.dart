import 'package:core_web3dart/crypto.dart';
import 'package:core_web3dart/web3dart.dart';
import 'package:flutter_bip39/bip39.dart';
import 'package:flutter_bip39/src/models/seed_model.dart';
import 'package:p2p_communicator_test/constants/peer_constants.dart';

class P2PRepository {
  final List<NodeCredentials> _generatedNodeCredentials = [
    peer1,
    peer2,
    peer3,
    peer4,
    peer5,
    peer6,
    peer7,
    peer8,
    peer9,
    peer10,
  ];

  P2PRepository();

  get generatedPeers => _generatedNodeCredentials;

  SeedModel _generateNewSeed() {
    // Generating new Mnemonic
    final mnemonic = generateMnemonic();

    // Convert Mnemonic to Seed
    final seed = mnemonicToSeed(mnemonic);
    return seed;
  }

  String _generateNewPrivateKey(SeedModel seed) {
    // Convert GoldilockSeed to Private Key
    final privateKey =
        bytesToHex(generateNewPrivateKey(bytesToHex(seed.goldilockKeySeed), 0));

    return privateKey;
  }

  String _getCoreIDFromPrivKey(String privateKey, {int networkId = 3}) {
    // Network id: 4 => 0xce...
    // Network id: 3 => 0xab...
    // Network id: 2 => _
    // Network id: 1 => 0xcb...
    final address = XCBPrivateKey.fromHex(privateKey).extractAddress(networkId);
    return address.hexNo0x;
  }
}

class NodeCredentials {
  final int id;
  final String peerSeed;
  final String peerPrivateKey;
  final String peerCoreID;
  final String peerDelegatedSignature;
  final String peerDelegatedCoreID;

  NodeCredentials(
      {required this.id,
      required this.peerDelegatedSignature,
      required this.peerSeed,
      required this.peerPrivateKey,
      required this.peerCoreID,
      required this.peerDelegatedCoreID});
}
