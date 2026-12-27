import 'dart:typed_data';

import 'package:flutter_file_dialog/flutter_file_dialog.dart';
import 'package:flutter_p2p_communicator/model/req_res_model.dart';
import 'package:flutter_p2p_communicator/utils/event_extension.dart';

import 'events_tracker.dart';

class LogExporter {
  String getFormattedLog(Event event) {
    final String logMessage = """
${event.isRequest ? "<<========================= Sending Request ==========================>>" : "======================>> New Response Received <<======================="}
Type: ${event.info.name.name}
Id: ${event.info.id}
Body: ${event.info.body}
${_putErrorEmoji(event.info)}Error: ${event.info.error}\n\n""";

    return logMessage;
  }

  String _putErrorEmoji(P2PReqResNodeModel eventInfo) =>
      eventInfo.hasError() ? "🛑🛑🛑 " : "";


  Future<void> exportToFile(Uint8List fileContent) async {
    final pickedDirectory = await FlutterFileDialog.pickDirectory();

    if (pickedDirectory != null) {
      FlutterFileDialog.saveFileToDirectory(
        directory: pickedDirectory,
        data: fileContent,
        fileName: "p2p_logs.txt",
        replace: true,
      );
    }
  }

}
