import 'dart:convert';
import 'dart:typed_data';

import 'package:flutter_p2p_communicator/model/req_res_model.dart';
import 'package:get/get.dart';
import 'package:p2p_communicator_test/utils/log_exporter.dart';

class Event {
  final P2PReqResNodeModel info;
  final bool isRequest;

  Event({required this.info, required this.isRequest});
}

class EventsTracker extends GetxController {
  final RxList<Event> _events = RxList();
  final _logExporter = LogExporter();

  RxList<Event> get events => _events;

  void addEvent(P2PReqResNodeModel event, {bool isRequest = true}) =>
      _events.add(Event(info: event, isRequest: isRequest));

  Map<String, Rxn<bool>> status = {};

  Future<bool> _trackRequest(String id) async {
    // track the Requests and return true if the request was successful
    status[id] ??= Rxn();
    var requestSucceeded = false;
    int trackingTimer = 60;
    int timer = 0;

    // every second check status[id] if the request was successful or not and return true or false accordingly

    await Future.doWhile(() async {
      await Future.delayed(const Duration(seconds: 1));
      timer++;
      if (timer > trackingTimer) {
        return false;
      }

      if (status[id]?.value == null) {
        //print("P2PCommunicator: $id : tracking request : no response");
        return true;
      }
      if (status[id]!.value == true) {
        requestSucceeded = true;
        return false;
      } else {
        requestSucceeded = false;
        return false;
      }
    });
    return requestSucceeded;
  }

  void reset() {
    _events.clear();
  }

  void exportLogs() {
    List<String> formattedLog = [];

    for (final Event event in events.toList()) {
      formattedLog.add(_logExporter.getFormattedLog(event));
    }

    final fileContents = Uint8List.fromList(utf8.encode(formattedLog.join()));

    _logExporter.exportToFile(fileContents);
  }
}
