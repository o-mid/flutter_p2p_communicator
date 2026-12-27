import 'package:flutter/material.dart';
import 'package:flutter_p2p_communicator/model/req_res_model.dart';
import 'package:flutter_p2p_communicator/utils/event_extension.dart';
import 'package:p2p_communicator_test/utils/events_tracker.dart';

class LogSection extends StatelessWidget {
  const LogSection({super.key, required this.events});

  final List<Event> events;

  @override
  Widget build(BuildContext context) {
    return Row(
      children: [
        Expanded(
          child: ListView.builder(
              itemCount: events.length,
              itemBuilder: (context, index) => LogItem(event: events[index])),
        ),
      ],
    );
  }
}

class LogItem extends StatelessWidget {
  const LogItem({
    super.key,
    required this.event,
    // required this.isRequest
  });

  bool get isRequest => event.isRequest;
  bool _hasError() => event.info.hasError();

  final Event event;
  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 5),
      child: Row(
        children: [
          Text(
              isRequest
                  ? "${event.info.name.name} ==> "
                  : "<== ${event.info.name.name} - ID: #${event.info.id}",
              style: TextStyle(
                  fontSize: 17,
                  color: isRequest
                      ? Colors.white
                      : _hasError()
                          ? Colors.red
                          : Colors.green,
                  fontWeight: FontWeight.bold)),
        ],
      ),
    );
  }
}
