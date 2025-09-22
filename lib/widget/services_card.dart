import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/material.dart';
import 'package:medcare_noobiezz/features/appointments/service/appointment_service.dart';
import 'package:medcare_noobiezz/features/auth/services/auth_services.dart';
import 'package:medcare_noobiezz/models/appointment_model.dart';
import 'package:medcare_noobiezz/models/service_content_model.dart';
import 'package:medcare_noobiezz/models/service_type.dart';
import 'package:medcare_noobiezz/models/status_enum.dart';
import 'package:medcare_noobiezz/service_map.dart';
import 'package:flutter_form_builder/flutter_form_builder.dart';
import 'package:flutter_svg/svg.dart';

class ServiceCardList extends StatelessWidget {
  const ServiceCardList({super.key, required this.serviceType});
  final String serviceType;
  void createAppointment(AppointmentModel appointment) async {
    final appointmentService = AppointmentService.instance;
    await appointmentService.createAppointment(appointment);
  }

  @override
  Widget build(BuildContext context) {
    String languageCode = context.locale.languageCode;
    List<Map<String, dynamic>> selectedServiceData;
    if (languageCode == "en") {
      selectedServiceData = service_english["services"];
    } else if (languageCode == "ar") {
      selectedServiceData = service_arabic["services"];
    } else {
      selectedServiceData = service_french["services"];
    }
    List<ServiceContentModel> services = selectedServiceData
        .map((e) => ServiceContentModel.fromJson(e))
        .where((e) => e.serviceType == serviceType)
        .toList();

    return Expanded(
      child: ListView.builder(
        itemCount: services.length,
        itemBuilder: (context, index) {
          return GestureDetector(
            onTap: () {
              showModalBottomSheet(
                backgroundColor: Colors.transparent,
                context: context,
                builder: (context) {
                  final theme = Theme.of(context);

                  return Container(
                    decoration: BoxDecoration(
                      color: theme.cardColor,
                      borderRadius: const BorderRadius.only(
                        topLeft: Radius.circular(50),
                        topRight: Radius.circular(50),
                      ),
                    ),
                    child: Padding(
                      padding: const EdgeInsets.all(16.0),
                      child: ListView(
                        shrinkWrap: true,
                        children: [
                          Text(
                            services[index].serviceType.tr(),
                            style: TextStyle(
                              color: theme.colorScheme.onSurface,
                              fontSize: 22,
                              fontWeight: FontWeight.bold,
                            ),
                          ),
                          const SizedBox(height: 20),
                          Center(
                            child: Text(
                              services[index].description,
                              style: TextStyle(
                                color: theme.colorScheme.onSurface,
                                fontSize: 17,
                              ),
                            ),
                          ),
                          Align(
                            alignment: context.locale.languageCode == "ar"
                                ? Alignment.centerRight
                                : Alignment.centerLeft,
                            child: Text(
                              "${services[index].price} DA",
                              style: TextStyle(
                                  color: Theme.of(context).colorScheme.primary),
                            ),
                          ),
                          const SizedBox(height: 20),
                          SizedBox(
                            height: 50,
                            width: double.infinity,
                            child: ElevatedButton(
                              style: ElevatedButton.styleFrom(
                                shape: RoundedRectangleBorder(
                                  borderRadius: BorderRadius.circular(25),
                                ),
                              ),
                              onPressed: () {
                                showDialog(
                                  context: context,
                                  builder: (context) =>
                                      ServiceCreateAppointment(
                                          onPressed: (appointment) {
                                            createAppointment(appointment);
                                          },
                                          service: services[index]),
                                );
                              },
                              child: Text("Create Appointment").tr(),
                            ),
                          ),
                        ],
                      ),
                    ),
                  );
                },
              );
            },
            child: Card(
              clipBehavior: Clip.antiAliasWithSaveLayer,
              margin: const EdgeInsets.symmetric(horizontal: 10, vertical: 10),
              shadowColor:
                  Theme.of(context).colorScheme.primary.withOpacity(0.5),
              surfaceTintColor: Theme.of(context).colorScheme.primaryContainer,
              child: Padding(
                padding: const EdgeInsets.all(12),
                child: Column(
                  children: [
                    Row(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        Text(
                          services[index].serviceType.tr(),
                          style:
                              Theme.of(context).textTheme.titleMedium!.copyWith(
                                    fontWeight: FontWeight.bold,
                                  ),
                        ),
                        Container(
                          width: 40,
                          height: 40,
                          decoration: BoxDecoration(
                            gradient: LinearGradient(
                              colors: [
                                Theme.of(context)
                                    .colorScheme
                                    .primaryFixed
                                    .withOpacity(0.4),
                                Theme.of(context)
                                    .colorScheme
                                    .secondaryFixed
                                    .withOpacity(0.4),
                              ],
                              begin: Alignment.topCenter,
                              end: Alignment.bottomCenter,
                            ),
                            borderRadius: BorderRadius.circular(10),
                          ),
                          child: Column(
                            mainAxisAlignment: MainAxisAlignment.center,
                            children: [
                              SvgPicture.asset(
                                colorFilter: ColorFilter.mode(
                                    Theme.of(context).colorScheme.primary,
                                    BlendMode.srcIn),
                                width: 30,
                                serviceType == ServiceType.consultation.value
                                    ? "asset/svg_pic/im0.svg"
                                    : serviceType == ServiceType.radio.value
                                        ? "asset/svg_pic/im1.svg"
                                        : serviceType == ServiceType.test.value
                                            ? "asset/svg_pic/im2.svg"
                                            : "asset/svg_pic/im3.svg",
                              ),
                            ],
                          ),
                        ),
                      ],
                    ),
                    const SizedBox(height: 4),
                    Row(
                      children: [
                        Expanded(
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Text.rich(
                                TextSpan(
                                  children: [
                                    TextSpan(
                                      text: "Title".tr() + " : ",
                                      style: DefaultTextStyle.of(context)
                                          .style
                                          .copyWith(
                                              fontWeight: FontWeight.bold),
                                    ),
                                    TextSpan(
                                      text: services[index].name,
                                      style: DefaultTextStyle.of(context)
                                          .style
                                          .copyWith(color: Colors.grey),
                                    ),
                                  ],
                                ),
                                softWrap: true,
                              ),
                              const SizedBox(height: 10),
                              Text.rich(
                                TextSpan(
                                  children: [
                                    TextSpan(
                                      text: "Details".tr() + " : ",
                                      style: DefaultTextStyle.of(context)
                                          .style
                                          .copyWith(
                                              fontWeight: FontWeight.bold),
                                    ),
                                    TextSpan(
                                      text: services[index].description,
                                      style: DefaultTextStyle.of(context)
                                          .style
                                          .copyWith(color: Colors.grey),
                                    ),
                                  ],
                                ),
                                softWrap: true,
                                overflow: TextOverflow.ellipsis,
                              ),
                              const SizedBox(height: 10),
                              Text.rich(
                                TextSpan(
                                  children: [
                                    TextSpan(
                                      text: "Price".tr() + " : ",
                                      style: DefaultTextStyle.of(context)
                                          .style
                                          .copyWith(
                                              fontWeight: FontWeight.bold),
                                    ),
                                    TextSpan(
                                      text: "${services[index].price} DA",
                                      style: DefaultTextStyle.of(context)
                                          .style
                                          .copyWith(color: Colors.grey),
                                    ),
                                  ],
                                ),
                                softWrap: true,
                                overflow: TextOverflow.ellipsis,
                              ),
                            ],
                          ),
                        ),
                      ],
                    ),
                  ],
                ),
              ),
            ),
          );
        },
      ),
    );
  }
}

class ServiceCreateAppointment extends StatefulWidget {
  const ServiceCreateAppointment(
      {Key? key, required this.onPressed, required this.service})
      : super(key: key);
  final void Function(AppointmentModel) onPressed;
  final ServiceContentModel service;

  @override
  State<ServiceCreateAppointment> createState() =>
      _ServiceCreateAppointmentState();
}

class _ServiceCreateAppointmentState extends State<ServiceCreateAppointment> {
  DateTime? selectedDate;

  @override
  Widget build(BuildContext context) {
    final ThemeData theme = Theme.of(context);

    return Padding(
      padding: EdgeInsets.symmetric(
          horizontal: MediaQuery.sizeOf(context).width * 0.05,
          vertical: MediaQuery.sizeOf(context).height * 0.28),
      child: Material(
        borderRadius: BorderRadius.circular(30),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          crossAxisAlignment: CrossAxisAlignment.center,
          children: [
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                IconButton(
                  onPressed: () {
                    Navigator.pop(context);
                  },
                  icon: Icon(
                    Icons.arrow_back_ios,
                    size: 30,
                    color: theme.iconTheme.color,
                  ),
                ),
                TextButton(
                  onPressed: selectedDate == null
                      ? null
                      : () {
                          AppointmentModel a = AppointmentModel(
                            appointmentId: 1,
                            patientId: 1,
                            serviceType: widget.service.serviceType,
                            status: Status.upcoming,
                            appointementDate: selectedDate!,
                            price: widget.service.price,
                          );
                          widget.onPressed(a);

                          showSnackbar(
                              context, "Appointment created successfully".tr());
                          Navigator.pop(context);
                          Navigator.pop(context);
                        },
                  child: Text(
                    "Create Appointment",
                    style: TextStyle(
                      color: theme.colorScheme.primary,
                      fontSize: 18,
                      fontWeight: FontWeight.w500,
                    ),
                  ).tr(),
                ),
              ],
            ),
            Row(
              children: [
                Expanded(
                  child: Material(
                    child: ListTile(
                      title: Text(
                        "Total Price : ",
                        style: TextStyle(
                            color: theme.colorScheme.secondary, fontSize: 17),
                      ).tr(),
                      trailing: Text(
                        "${widget.service.price} DA",
                        textAlign: TextAlign.center,
                        style: TextStyle(
                            color: theme.colorScheme.secondary,
                            fontSize: 17,
                            fontWeight: FontWeight.w500),
                      ),
                    ),
                  ),
                )
              ],
            ),
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 6),
              child: Text(widget.service.name),
            ),
            Padding(
              padding: const EdgeInsets.only(top: 20, left: 10, right: 10),
              child: FormBuilderDateTimePicker(
                validator: (value) {
                  if (value == null) {
                    return "Please indicate the date and time of the appointment"
                        .tr();
                  }
                  return null;
                },
                name: 'appointment_date',
                inputType: InputType.date,
                format: DateFormat("dd/MM/yyyy"),
                initialDate: _findNextValidDate(DateTime.now()),
                firstDate: _findNextValidDate(DateTime.now()),
                style: TextStyle(color: theme.colorScheme.onSurface),
                lastDate: _findNextValidDate(
                    DateTime.now().add(const Duration(hours: 400))),
                selectableDayPredicate: (DateTime date) {
                  if (date.weekday == DateTime.friday) {
                    return false;
                  }

                  return true;
                },
                decoration: InputDecoration(
                  prefixIcon: const Icon(Icons.access_time_outlined),
                  labelText: "Select a date of the appointment".tr(),
                  border: OutlineInputBorder(
                    borderRadius: BorderRadius.circular(10),
                  ),
                ),
                onChanged: (date) {
                  setState(() {
                    selectedDate = date;
                  });
                },
              ),
            ),
          ],
        ),
      ),
    );
  }

  bool _isValidDate(DateTime date) {
    return !(date.weekday == DateTime.saturday ||
        date.weekday == DateTime.sunday ||
        (date.day == 25 && date.month == 12));
  }

  DateTime _findNextValidDate(DateTime date) {
    while (!_isValidDate(date)) {
      date = date.add(Duration(days: 1));
    }
    return date;
  }
}
