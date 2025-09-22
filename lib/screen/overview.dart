import 'package:animations/animations.dart';
import 'package:awesome_notifications/awesome_notifications.dart';
import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/material.dart';
import 'package:medcare_noobiezz/providers/counters_provider.dart';
import 'package:medcare_noobiezz/providers/navbar_provider.dart';
import 'package:medcare_noobiezz/features/appointments/screen/appointment_screen.dart';
import 'package:medcare_noobiezz/providers/services_provider.dart';
import 'package:medcare_noobiezz/providers/patient_provider.dart';
import 'package:medcare_noobiezz/providers/user_ticket_provider.dart';
import 'package:medcare_noobiezz/screen/home_screen.dart';
import 'package:medcare_noobiezz/screen/queue_screen.dart';
import 'package:medcare_noobiezz/constant.dart';
import 'package:medcare_noobiezz/services/queue_service.dart';
import 'package:provider/provider.dart';
import 'package:socket_io_client/socket_io_client.dart';

class Overview extends StatefulWidget {
  const Overview({super.key});

  @override
  State<Overview> createState() => _OverviewState();
}

class _OverviewState extends State<Overview> {
  late Socket socket;

  @override
  void initState() {
    super.initState();
    initializeSocket();
    listen();
  }

  void initializeSocket() {
    socket = io(socketUrl, {
      "transports": ["websocket"],
      "autoConnect": false,
    });
    socket.connect();
    socket.onConnect((_) => print("Connected"));
  }

  void listen() {
    int patientId =
        Provider.of<PatientProvider>(context, listen: false).patient!.patientId;
    UserTicketProvider userTicketProvider =
        Provider.of<UserTicketProvider>(context, listen: false);
    ServicesProvider servicesProvider = Provider.of(context, listen: false);
    socket.on("queue", (data) {
      if (data != null) {
        try {
          var one = data["one"] as List;
          var two = data["two"] as List;
          var three = data["three"] as List;
          var four = data["four"] as List;
          Map<String, List<Data>> q = {
            "Consultation": one.map((e) => Data.fromJson(e)).toList(),
            "Radio": two.map((e) => Data.fromJson(e)).toList(),
            "Test": three.map((e) => Data.fromJson(e)).toList(),
            "Operation": four.map((e) => Data.fromJson(e)).toList(),
          };
          List<int> values = q.entries
              .map((e) => e.value.isEmpty ? 0 : e.value[0].number)
              .toList();

          servicesProvider.setServices(values);
          if (userTicketProvider.userTicket == null) {
            Data? d = findDataByPatientId(patientId, q);
            if (d != null) print(d.patientId);
            userTicketProvider.setTicket(d);
          }
          if (userTicketProvider.userTicket != null) {
            if (q[userTicketProvider.userTicket!.serviceType]![0].number ==
                userTicketProvider.userTicket!.number) {
              AwesomeNotifications().createNotification(
                  content: NotificationContent(
                      id: 1,
                      channelKey: "basic_channel",
                      title:
                          "ticket number ${userTicketProvider.userTicket!.number}",
                      body: "It's your turn in ${userTicketProvider.userTicket!.serviceType} service",
                      largeIcon: 'resource://drawable/res_app_icon',
                      bigPicture: 'resource://drawable/res_big_picture',
                      notificationLayout: NotificationLayout.BigPicture,
                      displayOnBackground: true,
                      displayOnForeground: true,
                      autoDismissible: false,
                      payload: {"action": "your_turn"}),
                  actionButtons: [
                    NotificationActionButton(
                      key: 'TURN_DONE',
                      label: 'OK',
                      autoDismissible: true,
                    ),
                  ]);
            } else if (q[userTicketProvider.userTicket!.serviceType]![0]
                    .number ==
                userTicketProvider.userTicket!.number - 5) {
              AwesomeNotifications().createNotification(
                  content: NotificationContent(
                      id: 2,
                      channelKey: "basic_channel",
                      title:
                          "ticket number ${userTicketProvider.userTicket!.number}",
                      body: "Still 5 and then your turn in ${userTicketProvider.userTicket!.serviceType} service",
                      largeIcon: 'resource://drawable/res_app_icon',
                      bigPicture: 'resource://drawable/res_big_picture',
                      notificationLayout: NotificationLayout.BigPicture,
                      displayOnBackground: true,
                      displayOnForeground: true,
                      autoDismissible: false,
                      payload: {"action": "your_turn"}),
                  actionButtons: [
                    NotificationActionButton(
                      key: 'TURN_DONE',
                      label: 'OK',
                      autoDismissible: true,
                    ),
                  ]);
            } else if (q[userTicketProvider.userTicket!.serviceType]![0]
                    .number ==
                userTicketProvider.userTicket!.number - 2) {
              AwesomeNotifications().createNotification(
                  content: NotificationContent(
                      id: 2,
                      channelKey: "basic_channel",
                      title:
                          "ticket number ${userTicketProvider.userTicket!.number}",
                      body: "Still 2 and then your turn in ${userTicketProvider.userTicket!.serviceType} service",
                      largeIcon: 'resource://drawable/res_app_icon',
                      bigPicture: 'resource://drawable/res_big_picture',
                      notificationLayout: NotificationLayout.BigPicture,
                      displayOnBackground: true,
                      displayOnForeground: true,
                      autoDismissible: false,
                      payload: {"action": "your_turn"}),
                  actionButtons: [
                    NotificationActionButton(
                      key: 'TURN_DONE',
                      label: 'OK',
                      autoDismissible: true,
                    ),
                  ]);
            } else if (q[userTicketProvider.userTicket!.serviceType]![0]
                    .number >
                userTicketProvider.userTicket!.number) {
              userTicketProvider.setTicket(null);
            }
          }
        } catch (e) {
          print("Error processing queue data: $e");
        }
      }
    });
    socket.on("counter", (values) {
      if (values != null) {
        var one = values["one"] as int;
        var two = values["two"] as int;
        var three = values["three"] as int;
        var four = values["four"] as int;
        Provider.of<CountersProvider>(context, listen: false)
            .setCounters([one, two, three, four]);
      }
    });
  }

  Data? findDataByPatientId(int patientId, Map<String, List<Data>> q) {
    for (var dataList in q.values) {
      try {
        return dataList.firstWhere((data) => data.patientId == patientId);
      } catch (e) {
        continue;
      }
    }
    return null;
  }

  @override
  void dispose() {
    socket.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Consumer<CurrentPartProvider>(
        builder: (context, provider, child) {
          return PageTransitionSwitcher(
            duration: const Duration(milliseconds: 500),
            reverse: provider.currentPart == 0,
            transitionBuilder: (child, animation, secondaryAnimation) {
              return SharedAxisTransition(
                animation: animation,
                secondaryAnimation: secondaryAnimation,
                transitionType: SharedAxisTransitionType.horizontal,
                child: child,
              );
            },
            child: [
              const HomeScreen(),
              QueuePage(),
              const AppointmentScreen(),
            ].elementAt(provider.currentPart),
          );
        },
      ),
      bottomNavigationBar: Consumer<CurrentPartProvider>(
        builder: (context, provider, child) {
          return NavigationBar(
            selectedIndex: provider.currentPart,
            onDestinationSelected: (index) {
              provider.currentPart = index;
            },
            destinations: [
              NavigationDestination(
                icon: const Icon(Icons.home),
                selectedIcon: const Icon(Icons.home_filled),
                label: "Home".tr(),
              ),
              NavigationDestination(
                icon: const Icon(Icons.queue),
                selectedIcon: const Icon(Icons.queue),
                label: "Queue".tr(),
              ),
              NavigationDestination(
                icon: const Icon(Icons.data_exploration_outlined),
                selectedIcon: const Icon(Icons.data_exploration_outlined),
                label: "Appointments".tr(),
              ),
            ],
          );
        },
      ),
    );
  }
}
