## 1.16.2  (2026-12-29)

- Drop malformed node packets instead of throwing on the request or response stream
- Keep a numeric packet id as text
- Return an error when sendReq or sendRes runs with no node
- Stop the previous node before startNode, and clear it after stopNode
- Deliver iOS request and response events on the main thread
- Deliver Android events on the main looper when the activity is not attached

## 1.16.1  (2026-12-27)

- Fix iOS `startNode` success and failure results, and stop answering the same method call twice
- Stop printing request and response payloads on Android
- Redact key fields in Dart logs
- Keep one request stream and one response stream
- Include `remotePeerID` in delegate transfer JSON when it is set
- Accept unused `enableProd` on `startNode` so older callers still compile
- Remove sample node keys from the example app
- Restore iOS framework symlinks that the SSD copy had stored as plain files

## 1.16.0  (2023-11-21)

- Updated Core: Added `enableStaticRelays = true` to `startNode()`
- Added `printTimeLog` to `startNode()` for time logging ("Responded after" section in logs)

## 1.15.0  (2023-10-23)

- Updated Core: **Breaking Changes:** `P2PTransferModel`
  and `DelegateRemoteModel` ([See Here](https://git.energy/corepass/flutter_p2p_communicator/-/tree/master?ref_type=heads#breaking-changes-from-1141-to-1150))

## 1.14.1  (2023-10-20)

- Feat: Whole new example app
- Feat: Add Logger (`startNode(printLogs = true/false)`)

## 1.12.1 (2023-10-06)

- Feat: signaling protocol
- Update: example due new protocol addition
- Update: Readme due new protocol addition

## 1.12.0 (2023-10-04)
- Feat: addDelegatedCoreID protocol
- Update: example due new protocol addition
- Update: Readme due new protocol addition

## 1.11.0 (2023-10-03)
- Change iOS build

## 1.10.1 (2023-10-03)
- New p2p used
- Vendors added
- Update Readme
- Update Licence
