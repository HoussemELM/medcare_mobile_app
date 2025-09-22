import 'package:flutter/material.dart';
import 'package:medcare_noobiezz/providers/counters_provider.dart';
import 'package:medcare_noobiezz/screen/service_widget.dart';
import 'package:medcare_noobiezz/providers/services_provider.dart';
import 'package:provider/provider.dart';

class QueuePage extends StatelessWidget {
  QueuePage({super.key});

  final _controller = PageController(initialPage: 0);

  @override
  Widget build(BuildContext context) {
    return Consumer<ServicesProvider>(
      builder: (context, servicesProvider, child) {
        return PageView(
          controller: _controller,
          physics: const BouncingScrollPhysics(),
          children: servicesProvider.services.asMap().entries.map((entry) {
            final index = entry.key;
            final counter =
                Provider.of<CountersProvider>(context).counters[entry.key];
            final service = entry.value;
            return ServiceWidget(
              ticketService: service,
              index: index,
              counter: counter,
            );
          }).toList(),
        );
      },
    );
  }
}
