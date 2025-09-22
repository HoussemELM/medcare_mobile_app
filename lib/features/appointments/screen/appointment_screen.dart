import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/material.dart';
import 'package:flutter/widgets.dart';
import 'package:medcare_noobiezz/features/appointments/widgets/appointment_app_bar.dart';
import 'package:medcare_noobiezz/features/appointments/widgets/appointment_card.dart';
import 'package:medcare_noobiezz/features/appointments/widgets/create_appointment_widget.dart';
import 'package:medcare_noobiezz/models/appointment_model.dart';
import 'package:medcare_noobiezz/features/appointments/service/appointment_service.dart';
import 'package:medcare_noobiezz/models/report_model.dart';
import 'package:medcare_noobiezz/models/status_enum.dart';
import 'package:medcare_noobiezz/services/reports_service.dart';
import 'package:medcare_noobiezz/widget/report_dialog.dart';
import 'package:iconsax/iconsax.dart';

class AppointmentScreen extends StatefulWidget {
  const AppointmentScreen({Key? key}) : super(key: key);

  @override
  State<AppointmentScreen> createState() => _AppointmentScreenState();
}

class _AppointmentScreenState extends State<AppointmentScreen> {
  late Future<List<AppointmentModel>?> appointmentListFuture;
  final appointmentService = AppointmentService.instance;

  @override
  void initState() {
    super.initState();
    appointmentListFuture = appointmentService.getAppointments();
  }

  Future<void> onPressed(AppointmentModel appointment) async {
    await appointmentService.cancelAppointment(appointment);
    setState(() {
      appointmentListFuture = appointmentService.getAppointments();
    });
  }

  void createAppointment(AppointmentModel appointment) async {
    await appointmentService.createAppointment(appointment);
    setState(() {
      appointmentListFuture = appointmentService.getAppointments();
    });
  }

  void refresh() {
    setState(() {
      appointmentListFuture = appointmentService.getAppointments();
    });
  }

  int _currentIndex = 0;
  PageController _pageController = PageController(initialPage: 0);

  @override
  Widget build(BuildContext context) {
    return DefaultTabController(
      length: 3,
      child: Scaffold(
        backgroundColor: Theme.of(context).colorScheme.background,
        appBar: appointmentAppBar(context),
        body: Column(
          children: [
            TabBar(
              tabs: [
                Tab(
                  icon: Icon(Iconsax.calendar),
                  text: 'Upcoming'.tr(), //TODO TRanslate
                ),
                Tab(
                  icon: Icon(Iconsax.calendar),
                  text: 'InReview'.tr(),
                ),
                Tab(
                  icon: Icon(Iconsax.calendar),
                  text: 'Completed'.tr(),
                ),
              ],
            ),
            SizedBox(
              height: 5,
            ),
            Expanded(
              child: FutureBuilder<List<AppointmentModel>?>(
                  future: appointmentListFuture,
                  builder: (context, snapshot) {
                    if (snapshot.connectionState == ConnectionState.waiting) {
                      return Center(
                        child: CircularProgressIndicator(),
                      );
                    }
                    if (snapshot.hasError) {
                      return _buildErrorWidget();
                    }
                    var appointmentsList = snapshot.data ?? [];
                    return TabBarView(
                      children: [
                        CustomScrollView(
                          slivers: [
                            _buildAppointmentList(appointmentsList
                                .where((element) =>
                                    element.status == Status.upcoming)
                                .toList()),
                          ],
                        ),
                        CustomScrollView(
                          slivers: [
                            _buildAppointmentList(appointmentsList
                                .where((element) =>
                                    element.status == Status.inreview)
                                .toList()),
                            SliverToBoxAdapter(
                              child: SizedBox(
                                height: 60,
                              ),
                            )
                          ],
                        ),
                        CustomScrollView(
                          slivers: [
                            _buildAppointmentList(appointmentsList
                                .where((element) =>
                                    element.status == Status.completed)
                                .toList()),
                            SliverToBoxAdapter(
                              child: SizedBox(
                                height: 60,
                              ),
                            )
                          ],
                        ),
                      ],
                    );
                  }),
            ),
          ],
        ),
        floatingActionButton: FloatingActionButton(
          backgroundColor: const Color(0xff357B55),
          onPressed: () {
            showModalBottomSheet(
              isDismissible: false,
              context: context,
              builder: (context) {
                return CreateAppointment(
                  onPressed: createAppointment,
                );
              },
            );
          },
          child: Icon(Iconsax.add),
        ),
      ),
    );
  }

  Widget _buildTabContent(List<AppointmentModel> appointmentsList) {
    // Replace this with your actual tab content
    return Center(
      child: Text('Number of appointments: ${appointmentsList.length}'),
    );
  }

  Widget _buildAppointmentList(List<AppointmentModel> appointmentsList) {
    if (appointmentsList.isEmpty) {
      return SliverFillRemaining(
        child: Padding(
          padding: EdgeInsets.all(10),
          child: Center(
            child: Padding(
              padding: const EdgeInsets.all(8.0),
              child: Text(
                "There are no appointments available",
                textAlign: TextAlign.center,
                style: TextStyle(
                  color: Theme.of(context).colorScheme.onSurface,
                  fontWeight: FontWeight.w500,
                ),
              ).tr(),
            ),
          ),
        ),
      );
    }
    appointmentsList
        .sort((a, b) => a.appointementDate.compareTo(b.appointementDate));
    return SliverList(
      delegate: SliverChildBuilderDelegate(
        (context, index) {
          if (appointmentsList[index].status != Status.completed)
            return AppointmentCard(
                appointment: appointmentsList[index],
                onPressed: () => onPressed(appointmentsList[index]),
                refresh: refresh);
          return InkWell(
            onTap: () async {
              try {
                AppointmentModel m = appointmentsList[index];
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
                appointment: appointmentsList[index],
                onPressed: () => onPressed(appointmentsList[index]),
                refresh: refresh),
          );
        },
        childCount: appointmentsList.length,
      ),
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

  void _showErrorDialog(BuildContext context, String message) {
    showDialog(
      context: context,
      builder: (BuildContext context) {
        return AlertDialog(
          title: Text('Error').tr(),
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

  Widget _buildHeader() {
    return Container(
      margin: EdgeInsets.symmetric(horizontal: 10),
      padding: EdgeInsets.all(16.0),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          InkWell(
            splashColor: Color.fromRGBO(246, 246, 246, 1),
            onTap: () {
              _pageController.animateToPage(0,
                  duration: Duration(milliseconds: 500),
                  curve: Curves.easeInOut);
            },
            child: Container(
              padding: EdgeInsets.symmetric(horizontal: 40, vertical: 10),
              decoration: BoxDecoration(
                  color: _currentIndex == 0
                      ? Theme.of(context).colorScheme.primary
                      : Theme.of(context).colorScheme.secondary,
                  borderRadius: BorderRadius.circular(12)),
              child: Text(
                "Upcoming",
                style: TextStyle(
                    fontSize: 15,
                    fontWeight: FontWeight.w500,
                    color:
                        _currentIndex == 0 ? Colors.white : Color(0xFF3F3F3F)),
              ).tr(),
            ),
          ),
          SizedBox(
            width: 2,
          ),
          InkWell(
            onTap: () {
              _pageController.animateToPage(1,
                  duration: Duration(milliseconds: 500),
                  curve: Curves.easeInOut);
            },
            child: Container(
              padding: EdgeInsets.symmetric(horizontal: 40, vertical: 10),
              decoration: BoxDecoration(
                  boxShadow: _currentIndex == 1 ? [] : null,
                  color: _currentIndex == 1
                      ? Theme.of(context).colorScheme.primary
                      : Theme.of(context).colorScheme.secondary,
                  borderRadius: BorderRadius.circular(12)),
              child: Text(
                "Completed",
                style: TextStyle(
                    fontSize: 15.0,
                    fontWeight: FontWeight.w500,
                    color:
                        _currentIndex == 1 ? Colors.white : Color(0xFF3F3F3F)),
              ).tr(),
            ),
          ),
        ],
      ),
    );
  }
}
