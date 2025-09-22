import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:flutter/widgets.dart';
import 'package:medcare_noobiezz/features/auth/services/auth_services.dart';
import 'package:medcare_noobiezz/models/appointment_model.dart';
import 'package:medcare_noobiezz/models/service_content_model.dart';
import 'package:medcare_noobiezz/models/status_enum.dart';
import 'package:medcare_noobiezz/providers/theme_provider.dart';
import 'package:medcare_noobiezz/service_map.dart';
import 'package:flutter_form_builder/flutter_form_builder.dart';
import 'package:intl/intl.dart';
import 'package:provider/provider.dart';

class CreateAppointment extends StatefulWidget {
  const CreateAppointment({Key? key, required this.onPressed})
      : super(key: key);
  final void Function(AppointmentModel) onPressed;

  @override
  State<CreateAppointment> createState() => _CreateAppointmentState();
}

class _CreateAppointmentState extends State<CreateAppointment> {
  ServiceContentModel? selectedService;

  DateTime? selectedDate = null;
  @override
  Widget build(BuildContext context) {
    List<Map<String, dynamic>> selectedServiceData;
    if (context.locale.languageCode == "en") {
      selectedServiceData = service_english["services"];
    } else if (context.locale.languageCode == "ar") {
      selectedServiceData = service_arabic["services"];
    } else {
      selectedServiceData = service_french["services"];
    }
    final data = selectedServiceData as List;
    List<ServiceContentModel> services =
        data.map((e) => ServiceContentModel.fromJson(e)).toList();
    final ThemeData theme = Theme.of(context);

    bool isDark = Provider.of<ThemeProvider>(context).isDarkModeEnabled;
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
                    serviceType: selectedService!.serviceType,
                    status: Status.upcoming,
                    appointementDate: selectedDate!,
                    price: selectedService!.price,
                  );
                  widget.onPressed(a);
                  showSnackbar(
                      context, "Appointment created successfully".tr());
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
                    selectedService == null
                        ? "00 DA"
                        : "${selectedService!.price} DA",
                    style: TextStyle(
                        color: theme.colorScheme.secondary,
                        fontSize: 17,
                        fontWeight: FontWeight.w500),
                  ),
                ),
              )
            ],
          ),
          SizedBox(
            child: DropdownMenu(
              textStyle: TextStyle(color: isDark ? Colors.white : Colors.black),
              leadingIcon: const Icon(Icons.medication_outlined),
              enableSearch: true,
              width: MediaQuery.of(context).size.width * 0.95,
              hintText: "Select your service".tr(),
              enableFilter: true,
              menuStyle: MenuStyle(
                fixedSize: WidgetStatePropertyAll(
                    Size(MediaQuery.of(context).size.width * 0.12, 300)),
                padding: const WidgetStatePropertyAll(
                    EdgeInsets.symmetric(vertical: 20)),
              ),
              onSelected: (value) {
                setState(() {
                  selectedService =
                      services.firstWhere((element) => element.name == value);
                });
              },
              dropdownMenuEntries: services
                  .map((e) => DropdownMenuEntry(
                        style: const ButtonStyle(
                            padding:
                                WidgetStatePropertyAll(EdgeInsets.all(12))),
                        value: e.name,
                        label: "${e.name} ",
                        leadingIcon: const CircleAvatar(
                          radius: 22,
                          child: Icon(Icons.medical_services_outlined),
                        ),
                        labelWidget: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          mainAxisAlignment: MainAxisAlignment.spaceBetween,
                          children: [
                            SizedBox(
                              width: MediaQuery.of(context).size.width * 0.6,
                              child: Text(
                                e.name,
                                overflow: TextOverflow.ellipsis,
                              ),
                            ),
                            Text(
                              "${e.price} DA".toString(),
                            ),
                          ],
                        ),
                      ))
                  .toList(),
            ),
          ),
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
