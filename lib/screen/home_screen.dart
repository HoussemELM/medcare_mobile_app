import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/material.dart';
import 'package:medcare_noobiezz/features/appointments/widgets/appointment_card.dart';
import 'package:medcare_noobiezz/models/appointment_model.dart';
import 'package:medcare_noobiezz/models/report_model.dart';
import 'package:medcare_noobiezz/models/status_enum.dart';
import 'package:medcare_noobiezz/providers/navbar_provider.dart';
import 'package:medcare_noobiezz/providers/patient_provider.dart';
import 'package:medcare_noobiezz/screen/service_screen.dart';
import 'package:medcare_noobiezz/screen/settings.dart';
import 'package:medcare_noobiezz/services/reports_service.dart';
import 'package:medcare_noobiezz/widget/client_card_widget.dart';
import 'package:medcare_noobiezz/widget/report_dialog.dart';
import 'package:medcare_noobiezz/widget/serach_body.dart';
import 'package:flutter_svg/svg.dart';
import 'package:iconsax/iconsax.dart';
import 'package:provider/provider.dart';
import '../features/appointments/service/appointment_service.dart';

class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  final TextEditingController searchController = TextEditingController();
  final GlobalKey<ScaffoldState> _scaffoldKey = GlobalKey<ScaffoldState>();
  DateTime next_appoitement = DateTime(2024, 4, 21);
  bool isEmpty = true;
  late Future<List<AppointmentModel>?> appointmentListFuture;
  final appointmentService = AppointmentService.instance;
  List<Widget> pages = [ClientHeader(), ClientAppointemntHeader()];
  @override
  void initState() {
    super.initState();
    appointmentListFuture = appointmentService.getAppointments();
  }

  List<List<String>> svgPic = [
    ["Consultation", "asset/svg_pic/im0.svg"],
    ["Test", "asset/svg_pic/im2.svg"],
    ["Radio", "asset/svg_pic/im1.svg"],
    ["Operation", "asset/svg_pic/im3.svg"],
  ];
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        scrolledUnderElevation: 2,
        title: Consumer<PatientProvider>(
          builder: (context, value, child) {
            return Row(children: [
              GestureDetector(
                onTap: () {},
                child: CircleAvatar(
                  radius: 24,
                  child: Center(
                    child: Text(value.patient!.firstName[0] +
                        value.patient!.lastName[0]),
                  ),
                ),
              ),
              const SizedBox(width: 5),
              Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Text(" " + "Good Morning,".tr(),
                      style: Theme.of(context).textTheme.bodySmall),
                  SizedBox(
                    height: 5,
                  ),
                  Text(
                    value.patient!.firstName + " " + value.patient!.lastName,
                    style: Theme.of(context).textTheme.titleSmall!.copyWith(
                          fontWeight: FontWeight.bold,
                        ),
                  ),
                ],
              ),
            ]);
          },
        ),
        actions: [
          IconButton(
            onPressed: () {},
            icon: const Icon(Iconsax.notification),
          ),
          Padding(
            padding: const EdgeInsets.all(10.0),
            child: IconButton(
              onPressed: () {
                Navigator.push(context,
                    MaterialPageRoute(builder: (context) => SettingsPage()));
              },
              icon: const Icon(Iconsax.setting),
            ),
          ),
        ],
      ),
      key: _scaffoldKey,
      body: SingleChildScrollView(
          child: Column(
        crossAxisAlignment: CrossAxisAlignment.center,
        children: [
          SizedBox(
            height: 10,
          ),
          Center(
            child: Container(
              height: 55,
              width: MediaQuery.of(context).size.width * 0.9,
              decoration: BoxDecoration(
                borderRadius: BorderRadius.circular(20),
              ),
              child: Center(
                child: TextField(
                  onChanged: (value) {
                    setState(() {
                      this.isEmpty = value.isEmpty;
                    });
                  },
                  controller: searchController,
                  decoration: InputDecoration(
                    label: Text("Search Service").tr(),
                    border: OutlineInputBorder(
                      borderRadius: BorderRadius.circular(20),
                    ),
                    prefixIcon: Icon(Iconsax.search_normal),
                    contentPadding:
                        const EdgeInsets.symmetric(vertical: 8, horizontal: 10),
                  ),
                ),
              ),
            ),
          ),
          Padding(
            padding: const EdgeInsets.all(8.0),
            child: ClientHeader(),
          ),
          if (!isEmpty)
            ...searchBody(searchController.text, context)
          else ...[
            ListTile(
              enabled: false,
              title: Text("Our Main Services").tr(),
              trailing: Icon(Icons.supervised_user_circle),
            ),
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceEvenly,
              children: [
                for (int i = 0; i < 4; i++)
                  ServiceComponant(i: i, text: svgPic[i][0]),
              ],
            ),
            ListTile(
              title: Text("Your Appointments").tr(),
              enabled: false,
              titleTextStyle: Theme.of(context).textTheme.titleMedium,
              trailing: TextButton(
                onPressed: () {
                  context.read<CurrentPartProvider>().currentPart = 2;
                },
                child: const Text(
                  "See All",
                  style: TextStyle(color: Colors.grey),
                ).tr(),
              ),
            ),
            FutureBuilder<List<AppointmentModel>?>(
              future: appointmentService.getAppointments(),
              builder: (context, snapshot) {
                if (snapshot.connectionState == ConnectionState.waiting) {
                  return const Center(
                    child: CircularProgressIndicator(
                      strokeCap: StrokeCap.round,
                    ),
                  );
                }
                if (snapshot.hasError) {
                  return _buildErrorWidget();
                }
                final appointmentsList = snapshot.data ?? [];
                if (appointmentsList
                    .where((element) => element.status == Status.completed)
                    .isEmpty) {
                  return Center(
                    child: Padding(
                      padding: const EdgeInsets.all(8.0),
                      child: const Text(
                        "There are no completed appointments yet",
                        textAlign: TextAlign.center,
                      ).tr(),
                    ),
                  );
                }
                return InkWell(
                  onTap: () async {
                    try {
                      AppointmentModel m = appointmentsList.firstWhere(
                        (element) => element.status == Status.completed,
                      );
                      var reportsService = ReportsService.instance;
                      ReportModel report =
                          await reportsService.getReport(m.appointmentId);
                      print(m.appointmentId);
                      print(report.cost);
                      showReportDialog(context, report, m);
                    } catch (e) {
                      print('Error loading report: $e');
                      _showErrorDialog(context, 'Error loading report.');
                    }
                  },
                  child: AppointmentCard(
                    appointment: appointmentsList
                        .where((element) => element.status == Status.completed)
                        .first,
                    onPressed: () {},
                    refresh: () {},
                  ),
                );
              },
            ),
          ]
        ],
      )),
    );
  }

  void _showErrorDialog(BuildContext context, String message) {
    showDialog(
      context: context,
      builder: (BuildContext context) {
        return AlertDialog(
          title: Text("Error").tr(),
          content: Text(message),
          actions: [
            TextButton(
              onPressed: () => Navigator.pop(context),
              child: const Text("OK").tr(),
            ),
          ],
        );
      },
    );
  }

  Widget _buildErrorWidget() {
    return Center(
      child: Text(
        "Error fetching data",
        style: TextStyle(
          color: Theme.of(context).colorScheme.error,
          fontSize: 20,
          fontWeight: FontWeight.w500,
        ),
      ).tr(),
    );
  }
}

class ServiceComponant extends StatelessWidget {
  const ServiceComponant({
    super.key,
    required this.i,
    required this.text,
  });

  final int i;
  final String text;

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        Container(
          width: 50,
          height: 50,
          decoration: BoxDecoration(
            gradient: LinearGradient(
              colors: [
                Theme.of(context).colorScheme.primaryFixed,
                Theme.of(context).colorScheme.secondaryFixed,
              ],
              begin: Alignment.topLeft,
              end: Alignment.bottomRight,
            ),
            shape: BoxShape.circle,
          ),
          child: IconButton(
              onPressed: () {
                Navigator.of(context)
                    .push(MaterialPageRoute(builder: (context) {
                  return ServiceScreen(serviceType: text);
                }));
              },
              style: ElevatedButton.styleFrom(
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(20),
                ),
              ),
              icon: SvgPicture.asset(
                "asset/svg_pic/im${i}.svg",
                colorFilter: ColorFilter.mode(
                  Theme.of(context).primaryColor,
                  BlendMode.srcIn,
                ),
                width: 24,
              )),
        ),
        const SizedBox(
          height: 6,
        ),
        Text(
          text.tr(),
          style: Theme.of(context).textTheme.bodySmall!.copyWith(
                color: Theme.of(context).colorScheme.onSurface,
              ),
        )
      ],
    );
  }
}
