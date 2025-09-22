import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/material.dart';
import 'package:flutter/widgets.dart';
import 'package:medcare_noobiezz/features/appointments/service/appointment_service.dart';
import 'package:medcare_noobiezz/features/auth/services/auth_services.dart';
import 'package:medcare_noobiezz/models/appointment_model.dart';
import 'package:medcare_noobiezz/models/service_content_model.dart';
import 'package:medcare_noobiezz/models/service_type.dart';
import 'package:medcare_noobiezz/models/status_enum.dart';
import 'package:medcare_noobiezz/service_map.dart';
import 'package:flutter_svg/svg.dart';
import 'package:flutter_form_builder/flutter_form_builder.dart';
import 'package:intl/intl.dart';

List<Widget> searchBody(String text, BuildContext context) {
  String languageCode = context.locale.languageCode;
  List<Map<String, dynamic>> selectedServiceData;

  switch (languageCode) {
    case "en":
      selectedServiceData = service_english["services"];
      break;
    case "ar":
      selectedServiceData = service_arabic["services"];
      break;
    default:
      selectedServiceData = service_french["services"];
  }

  List<ServiceContentModel> services =
      selectedServiceData.map((e) => ServiceContentModel.fromJson(e)).toList();

  return [
    Row(
        mainAxisAlignment: MainAxisAlignment.center,
        crossAxisAlignment: CrossAxisAlignment.center,
        children: [
          Padding(
            padding: const EdgeInsets.symmetric(vertical: 10, horizontal: 10),
            child: Text(
              tr("Search text : ") + text,
              style: Theme.of(context).textTheme.bodyMedium,
            ),
          )
        ]),
    ...services
        .where((e) => (e.name.toLowerCase().contains(text) ||
            e.serviceType.tr().toLowerCase().contains(text)))
        .map((e) => SearchCard(service: e)),
    const SizedBox(height: 15),
  ];
}

class SearchCard extends StatelessWidget {
  const SearchCard({super.key, required this.service});
  final ServiceContentModel service;
  void createAppointment(AppointmentModel appointment) async {
    final appointmentService = AppointmentService.instance;
    await appointmentService.createAppointment(appointment);
  }

  @override
  Widget build(BuildContext context) {
    return Card(
        clipBehavior: Clip.antiAliasWithSaveLayer,
        margin: EdgeInsets.symmetric(
            horizontal: 10,
            vertical: 10), // Optional: Adjust spacing between items

        shadowColor: Theme.of(context).colorScheme.primary.withOpacity(0.5),
        surfaceTintColor: Theme.of(context).colorScheme.primaryContainer,
        child: Padding(
          padding: EdgeInsets.all(12),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.center,
            children: [
              Row(
                crossAxisAlignment: CrossAxisAlignment.start,
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Text(
                    service.serviceType.tr(),
                    style: Theme.of(context).textTheme.titleMedium!.copyWith(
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
                            service.serviceType ==
                                    ServiceType.consultation.value
                                ? "asset/svg_pic/im0.svg"
                                : service.serviceType == ServiceType.radio.value
                                    ? "asset/svg_pic/im1.svg"
                                    : service.serviceType ==
                                            ServiceType.test.value
                                        ? "asset/svg_pic/im2.svg"
                                        : "asset/svg_pic/im3.svg"),
                      ],
                    ),
                  ),
                ],
              ),
              SizedBox(
                height: 4,
              ),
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
                                    .copyWith(fontWeight: FontWeight.bold),
                              ),
                              TextSpan(
                                text: "${service.name}",
                                style: DefaultTextStyle.of(context)
                                    .style
                                    .copyWith(color: Colors.grey),
                              ),
                            ],
                          ),
                          softWrap: true,
                        ),
                        SizedBox(
                          height: 10,
                        ),
                        Text.rich(
                          TextSpan(
                            children: [
                              TextSpan(
                                text: "Details".tr() + " : ", //TODO translate
                                style: DefaultTextStyle.of(context)
                                    .style
                                    .copyWith(fontWeight: FontWeight.bold),
                              ),
                              TextSpan(
                                text: "${service.description}",
                                style: DefaultTextStyle.of(context)
                                    .style
                                    .copyWith(color: Colors.grey),
                              ),
                            ],
                          ),
                          softWrap: true,
                          overflow: TextOverflow.ellipsis,
                        ),
                        const SizedBox(
                          height: 10,
                        ),
                        Text.rich(
                          TextSpan(
                            children: [
                              TextSpan(
                                text: "Price".tr() + " : ", //TODO translate
                                style: DefaultTextStyle.of(context)
                                    .style
                                    .copyWith(fontWeight: FontWeight.bold),
                              ),
                              TextSpan(
                                text: "${service.price} DA",
                                style: DefaultTextStyle.of(context)
                                    .style
                                    .copyWith(color: Colors.grey),
                              ),
                            ],
                          ),
                          softWrap: true,
                          overflow: TextOverflow.ellipsis,
                        ),
                        FilledButton(
                            onPressed: () {
                              showBottomSheet(
                                  context: context,
                                  builder: (context) => SearchCreateAppointment(
                                      onPressed: (appointment) {
                                        createAppointment(appointment);
                                        showSnackbar(
                                            context,
                                            "Appointment created successfully"
                                                .tr());
                                      },
                                      service: service));
                            },
                            child: const Text("Create Appointment").tr())
                      ],
                    ),
                  ),
                ],
              ),
            ],
          ),
        ));
  }
}

class SearchCreateAppointment extends StatefulWidget {
  const SearchCreateAppointment(
      {Key? key, required this.onPressed, required this.service})
      : super(key: key);
  final void Function(AppointmentModel) onPressed;
  final ServiceContentModel service;

  @override
  State<SearchCreateAppointment> createState() =>
      _SearchCreateAppointmentState();
}

class _SearchCreateAppointmentState extends State<SearchCreateAppointment> {
  ServiceContentModel? selectedService;

  DateTime? selectedDate = null;
  @override
  Widget build(BuildContext context) {
    final ThemeData theme = Theme.of(context);

    return Container(
      height: 350,
      decoration: BoxDecoration(
        borderRadius: BorderRadius.only(
          topLeft: Radius.circular(12),
          topRight: Radius.circular(12),
        ),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.center,
        children: [
          Container(
            margin: const EdgeInsets.only(
              top: 5,
              left: 8,
              right: 8,
              bottom: 10,
            ),
            height: 10,
            width: MediaQuery.of(context).size.width * 0.2,
            decoration: BoxDecoration(
              color: Colors.grey,
              borderRadius: BorderRadius.circular(12),
            ),
          ),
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
                onPressed: () {
                  AppointmentModel a = AppointmentModel(
                    appointmentId: 1,
                    patientId: 1,
                    serviceType: widget.service.serviceType,
                    status: Status.upcoming,
                    appointementDate: selectedDate!,
                    price: widget.service.price,
                  );
                  widget.onPressed(a);

                  Navigator.pop(context);
                },
                child: Text("Create Appointment",
                        style: TextStyle(
                            color: theme.colorScheme.primary,
                            fontSize: 18,
                            fontWeight: FontWeight.w500))
                    .tr(),
              )
            ],
          ),
          Row(
            children: [
              Expanded(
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
              )
            ],
          ),
          Padding(
              padding: EdgeInsets.symmetric(horizontal: 12, vertical: 6),
              child: Text(widget.service.name)),
          Padding(
            padding: const EdgeInsets.only(top: 20, left: 10, right: 10),
            child: FormBuilderDateTimePicker(
              validator: (value) {
                if (value == null) {
                  return "Veuillez indiquer la date et l'heure du problème"
                      .tr();
                }

                return null;
              },
              name: '',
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
                labelText: "Select a date of the appointement".tr(),
                border:
                    OutlineInputBorder(borderRadius: BorderRadius.circular(10)),
              ),
              onChanged: (date) {
                selectedDate = date;
              },
            ),
          ),
        ],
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
