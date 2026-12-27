import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:get/get.dart';
import 'package:p2p_communicator_test/p2p/p2p_repository.dart';

class RemoteNodeWidget extends StatelessWidget {
  RemoteNodeWidget(
      {super.key,
      required this.onNewDestination,
      required this.nodeCredentials});

  final void Function(String destionationCoreID, {required bool isDelegated}) onNewDestination;
  final List<NodeCredentials> nodeCredentials;

  final Rx<NodeCredentials?> _selectedNode = Rx<NodeCredentials?>(null);

  final RxBool _delegatedMode = false.obs;

  final TextEditingController _controller = TextEditingController();

  void _onPaste() async {
    // Paste from clipboard
    await Clipboard.getData(Clipboard.kTextPlain).then((value) {
      _controller.text = value!.text!;
      _selectedNode.value = null;
      _changeDestination(Get.context!);
    });
  }

  _changeDestination(BuildContext context) {
    String? destinationAddress;

    if (_controller.text.isNotEmpty) {
      destinationAddress = _controller.text;
    }

    if (_selectedNode.value != null) {
      destinationAddress = _delegatedMode.value
          ? _selectedNode.value!.peerDelegatedCoreID
          : _selectedNode.value!.peerCoreID;
    }

    if (destinationAddress != null) onNewDestination(destinationAddress, isDelegated: _delegatedMode.value);

    ScaffoldMessenger.of(context).showSnackBar(SnackBar(
        content: Text(
      "Delegation Mode: ${_delegatedMode.value}\n\nAddress: ${destinationAddress ?? ""}",
      style: const TextStyle(
        fontWeight: FontWeight.bold,
      ),
    )));
  }

  @override
  Widget build(BuildContext context) {
    return ObxValue<RxBool>(
      (isDelegatedMode) {
        return Column(
          children: [
            SwitchListTile(
                title: Text(isDelegatedMode.value
                    ? "Delegated Remote"
                    : "Normal Remote"),
                subtitle: const Text("Remote Mode"),
                activeColor: Colors.orange,
                inactiveThumbColor: Colors.blue,
                value: isDelegatedMode.value,
                onChanged: (value) {
                  isDelegatedMode.value = value;
                  _changeDestination(context);
                }),
            DropdownMenu<int>(
              width: MediaQuery.of(context).size.width * 0.9525,
              dropdownMenuEntries: nodeCredentials
                  .map((credential) => DropdownMenuEntry(
                      value: credential.id,
                      label:
                          "Node #${credential.id}\n${"Core ID: ${credential.peerCoreID.substring(0, 15)}..."}\n${"Delegated Core ID: ${credential.peerDelegatedCoreID.substring(0, 15)}..."}\n"))
                  .toList(),
              label: Text(isDelegatedMode.value
                  ? "Select Delegate Remote"
                  : "Select Remote"),
              onSelected: (selectedNodeId) {
                // Find selected node
                _selectedNode.value = nodeCredentials
                    .firstWhere((node) => node.id == selectedNodeId);
                // Clear text field
                _controller.text = "";
                // Set new destination
                _changeDestination(context);
              },
            ),
            Container(
              height: 30,
              alignment: Alignment.center,
              child: const Text("OR"),
            ),
            TextField(
              controller: _controller,
              maxLines: 1,
              inputFormatters: [
                FilteringTextInputFormatter.allow(RegExp("[a-zA-Z0-9]")),
              ],
              contextMenuBuilder: (context, editableTextState) =>
                  AdaptiveTextSelectionToolbar.buttonItems(
                anchors: editableTextState.contextMenuAnchors,
                buttonItems: editableTextState.contextMenuButtonItems
                    .map((ContextMenuButtonItem buttonItem) {
                  var btn = buttonItem;
                  if (btn.type == ContextMenuButtonType.paste) {
                    btn = btn.copyWith(onPressed: _onPaste);
                  }
                  return btn;
                }).toList(),
              ),
              decoration: InputDecoration(
                suffixIcon: InkWell(
                  onTap: _onPaste,
                  child: const Icon(Icons.paste),
                ),
                labelText: isDelegatedMode.value
                    ? "Paste Delegated Remote Core ID"
                    : "Paste Remote Core ID",
                border: const OutlineInputBorder(),
              ),
              onChanged: (value) {},
            ),
          ],
        );
      },
      _delegatedMode,
    );
  }
}
