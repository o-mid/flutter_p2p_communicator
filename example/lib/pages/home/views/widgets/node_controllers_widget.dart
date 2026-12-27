import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:get/get_rx/src/rx_types/rx_types.dart';
import 'package:get/get_state_manager/src/rx_flutter/rx_obx_widget.dart';
import 'package:p2p_communicator_test/p2p/p2p_repository.dart';

class NodeControllersWidget extends StatelessWidget {
  NodeControllersWidget({super.key, required this.nodeCredentials, required this.onNodeSelected, required this.onStop});

  final void Function(NodeCredentials nodde) onNodeSelected;
  final void Function() onStop;
  Rx<NodeCredentials?> selectedNode = Rx<NodeCredentials?>(null);
  final List<NodeCredentials> nodeCredentials;

  @override
  Widget build(BuildContext context) {
    return ObxValue(
      (newSelectedNode) {
        return Column(
          children: [
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                DropdownMenu<NodeCredentials>(
                  width: MediaQuery.of(context).size.width * 0.725,
                  dropdownMenuEntries: nodeCredentials
                      .map((credential) => DropdownMenuEntry(
                          value: credential,
                          label:
                              "Node #${credential.id} - ID: ${credential.peerCoreID.substring(0, 15)}..."))
                      .toList(),
                  label: const Text("Select Node"),
                  onSelected: (selectedCredentials) {
                    selectedNode.value = selectedCredentials;
                  },
                ),
                ElevatedButton(
                    onPressed: newSelectedNode.value != null
                        ? () async {
                            onNodeSelected(selectedNode.value!);
                            ScaffoldMessenger.of(context).showSnackBar(
                                const SnackBar(content: Text("Node started")));
                          }
                        : null,
                    child: const Text("Start")),
              ],
            ),
            const SizedBox(
              height: 5,
            ),
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                ElevatedButton(
                    onPressed: newSelectedNode.value != null
                        ? () {
                            // Copy selected peer core id to clipboard
                            Clipboard.setData(ClipboardData(
                                text: selectedNode.value!.peerCoreID));
                          }
                        : null,
                    child: const Text("Copy ID")),
                ElevatedButton(
                    style: ElevatedButton.styleFrom(
                        backgroundColor: Colors.orange),
                    onPressed: newSelectedNode.value != null
                        ? () {
                            // Copy selected peer delegated core id to clipboard
                            Clipboard.setData(ClipboardData(
                                text: selectedNode.value!.peerDelegatedCoreID));
                          } //
                        : null,
                    child: const Text("Copy Delegated ID")),
                ElevatedButton(
                    style:
                        ElevatedButton.styleFrom(backgroundColor: Colors.red),
                    onPressed: newSelectedNode.value != null ? onStop : null,
                    child: const Text("Stop")),
              ],
            )
          ],
        );
      },
      selectedNode,
    );
  }
}
