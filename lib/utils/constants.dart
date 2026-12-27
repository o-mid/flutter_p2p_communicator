import 'package:flutter_p2p_communicator/model/addr_model.dart';

const RESPONSE_STREAM = "responseStream";
const REQUEST_STREAM = "requestStream";
const START_NODE = "startNode";
const PEER_SEED = "peerSeed";
const NETWORK_ID = "networkId";
const ENABLE_STATIC_RELAYS = "enableStaticRelays";
const STOP_NODE = "stopNode";
const DATA = "data";
const SEND_REQ = "sendReq";
const SEND_RES = "sendRes";
List<P2PAddrModel> P2P_Nodes = [
  P2PAddrModel(
      id: "QmaCpDMGvV2BGHeYERUEnRQAwe3N8SzbUtfsmvsqQLuvuJ",
      addrs: ["/ip4/104.131.131.82/tcp/4001"]),
  P2PAddrModel(
      id: "12D3KooWFNo8qMyiyrfGuQebqUmNn68PGbkENJHU4JRepUaP69qu",
      addrs: ["/ip4/168.119.107.100/tcp/50050"]),
  P2PAddrModel(
      id: "QmTdxazXmX1PUfKWUXGddDW4GeaktwKni8GSjjHhWi2Lgz",
      addrs: ["/ip4/5.196.67.240/tcp/4001"]),
  P2PAddrModel(
      id: "QmaCpDMGvV2BGHeYERUEnRQAwe3N8SzbUtfsmvsqQLuvuJ",
      addrs: ["/ip4/104.131.131.82/tcp/4001"]),
  P2PAddrModel(
      id: "12D3KooWLgEqrwG54MeV6Xz1JVAceE8HZnAMoDVFYtfFa7ynSmXz",
      addrs: [
        "/ip4/45.79.8.210/tcp/4001",
        "/ip6/2600:3c00::f03c:92ff:fe5d:3885/tcp/4001"
      ]),
  P2PAddrModel(
      id: "12D3KooWGuE8LtoGeXX2W1zDcWDiSK7YjTDaux529bHFjFpqg5A2",
      addrs: [
        "/ip4/185.130.44.171/tcp/4001",
        "/ip6/2a07:e01:3:53::1/tcp/4001"
      ]),
  P2PAddrModel(
      id: "QmPvnx72BkP8qvaJ6xWwQLUrCAxrn4mmy3AGM5BvEj5z4L",
      addrs: ["/ip4/42.98.63.45/tcp/51555"]),
  P2PAddrModel(
      id: "QmcFmLd5ySfk2WZuJ1mfSWLDjdmHZq7rSAua4GoeSQfs1z",
      addrs: ["/ip4/172.65.0.13/tcp/4003", "/ip6/2606:4700:60::6/tcp/4003"]),
  P2PAddrModel(id: "QmRzfM4kLwk6AjnZVmFra9RdMguWyjU4j8tctNz6dzxjxc", addrs: [
    "/ip6/2604:1380:4601:1800::7/tcp/4001",
    "/ip6/2604:1380:4601:1800::7/tcp/4002/ws",
    "/ip4/147.75.33.123/tcp/4002/ws",
    "/ip4/147.75.33.123/tcp/4001"
  ]),
  P2PAddrModel(
      id: "12D3KooWNAQ58KLwaFscST9fKmntK2AfSueu9HonWJqMFCrWs7rA",
      addrs: [
        "/ip6/2604:1380:4091:5700::3/tcp/4002/ws",
        "/ip4/145.40.93.99/tcp/4001",
        "/ip4/145.40.93.99/tcp/4002/ws",
        "/ip6/2604:1380:4091:5700::3/tcp/4001"
      ]),
  P2PAddrModel(
      id: "QmNnooDu7bfjPFoTZYxMNLWUQJyrVwtbZg5gBMjTezGAJN",
      addrs: ["/dnsaddr/bootstrap.libp2p.io/"]),
  P2PAddrModel(
      id: "QmQCU2EcMqAqQPR2i9bChDtGNJchTbq5TbXJJ16u19uLTa",
      addrs: ["/dnsaddr/bootstrap.libp2p.io/"]),
  P2PAddrModel(
      id: "QmbLHAnMoJPWSCR5Zhtx6BHJX9KiKNN6tpvbUcqanj75Nb",
      addrs: ["/dnsaddr/bootstrap.libp2p.io/"]),
  P2PAddrModel(
      id: "QmcZf59bWwK5XFi76CZX8cbJ4BhTzzA3gU1ZjYZcYW3dwt",
      addrs: ["/dnsaddr/bootstrap.libp2p.io/"]),
  P2PAddrModel(
      id: "QmaCpDMGvV2BGHeYERUEnRQAwe3N8SzbUtfsmvsqQLuvuJ",
      addrs: ["/ip4/104.131.131.82/tcp/4001/"]),
  P2PAddrModel(
      id: "12D3KooWCkp4e3botbFALo89sxunruzZk6jk6ML2QWZqCivKAEW4",
      addrs: ["/ip4/5.161.200.136/tcp/35957/ws/"])
];
