import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:flutter/widgets.dart';
import 'package:medcare_noobiezz/features/appointments/widgets/card_dialog.dart';
import 'package:medcare_noobiezz/models/appointment_model.dart';
import 'package:medcare_noobiezz/models/service_type.dart';
import 'package:medcare_noobiezz/models/status_enum.dart';
import 'package:flutter_svg/svg.dart';
import 'package:intl/intl.dart';

class AppointmentCard extends StatefulWidget {
  const AppointmentCard(
      {super.key,
      required this.appointment,
      required this.onPressed,
      required this.refresh});
  final void Function() onPressed;
  final void Function() refresh;

  final AppointmentModel appointment;

  @override
  State<AppointmentCard> createState() => _AppointmentCardState();
}

class _AppointmentCardState extends State<AppointmentCard> {
  @override
  Widget build(BuildContext context) {
    String iconPath() {
      if (widget.appointment.serviceType == ServiceType.consultation.value)
        return "asset/svg_pic/im0.svg";
      if (widget.appointment.serviceType == ServiceType.operation.value)
        return "asset/svg_pic/im1.svg";
      if (widget.appointment.serviceType == ServiceType.radio.value)
        return "asset/svg_pic/im2.svg";
      return "asset/svg_pic/im3.svg";
    }

    Color bg() {
      if (widget.appointment.status == Status.completed)
        return Color.fromARGB(255, 139, 223, 148);
      if (widget.appointment.status == Status.inreview)
        return Colors.amber.withOpacity(0.1);
      return Colors.white;
    }

    Color pr() {
      if (widget.appointment.status == Status.inreview ||
          widget.appointment.status == Status.completed)
        return Colors.green.withOpacity(0.2);
      return Colors.amber.withOpacity(0.2);
    }

    Color sc() {
      if (widget.appointment.status == Status.inreview)
        return Color(0xFFFDDEB2);
      return Color(0xFFF1F1F1);
    }

    Color onSc() {
      if (widget.appointment.status == Status.inreview)
        return Color(0xFFE4BC87);
      return Color(0xFFB0B0B0);
    }

    Color titleColor() {
      if (widget.appointment.status == Status.inreview ||
          widget.appointment.status == Status.completed) return Colors.white;
      return Color(0xFF373737);
    }

    return Card(
      elevation: 3,
      clipBehavior: Clip.antiAlias,
      margin: const EdgeInsets.only(left: 9, right: 9, bottom: 5, top: 5),
      child: Padding(
        padding: const EdgeInsets.all(8.0),
        child: Column(
          children: [
            Padding(
              padding: const EdgeInsets.only(left: 8.0, right: 8.0, top: 3),
              child: Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Row(
                    children: [
                      Container(
                        width: 45,
                        height: 45,
                        decoration: BoxDecoration(
                          borderRadius: BorderRadius.circular(10),
                          gradient: LinearGradient(
                            colors: [
                              Theme.of(context).colorScheme.primaryFixed,
                              Theme.of(context).colorScheme.secondaryFixed,
                            ],
                            begin: Alignment.topLeft,
                            end: Alignment.bottomRight,
                          ),
                        ),
                        child: IconButton(
                            onPressed: () {},
                            style: ElevatedButton.styleFrom(
                              shape: RoundedRectangleBorder(
                                borderRadius: BorderRadius.circular(10),
                              ),
                            ),
                            icon: SvgPicture.asset(
                              iconPath(),
                              colorFilter: ColorFilter.mode(
                                Theme.of(context).primaryColor,
                                BlendMode.srcIn,
                              ),
                              width: 24,
                            )),
                      ),
                      SizedBox(width: 8),
                      Text(
                          widget.appointment.serviceType ==
                                  ServiceType.consultation.value
                              ? "Consultation".tr()
                              : widget.appointment.serviceType ==
                                      ServiceType.operation.value
                                  ? "Operation".tr()
                                  : widget.appointment.serviceType ==
                                          ServiceType.radio.value
                                      ? "Radio".tr()
                                      : "Analysis".tr(),
                          style:
                              Theme.of(context).textTheme.bodyLarge!.copyWith(
                                    fontWeight: FontWeight.bold,
                                  )).tr(),
                    ],
                  ),
                  Container(
                    padding: EdgeInsets.symmetric(horizontal: 8, vertical: 5),
                    decoration: BoxDecoration(
                      borderRadius: BorderRadius.circular(5),
                      color: pr(),
                    ),
                    child: Text(
                      widget.appointment.status == Status.upcoming
                          ? "Upcoming".tr().toUpperCase()
                          : widget.appointment.status == Status.inreview
                              ? "In Review".tr().toUpperCase()
                              : "Completed".tr().toUpperCase(),
                      style: Theme.of(context).textTheme.bodySmall!.copyWith(
                            fontWeight: FontWeight.bold,
                            color: widget.appointment.status == Status.upcoming
                                ? Colors.amber
                                : widget.appointment.status == Status.inreview
                                    ? Colors.blue
                                    : Colors.green,
                          ),
                    ),
                  ),
                ],
              ),
            ),
            const SizedBox(
              height: 5,
            ),
            Container(
              margin: EdgeInsets.all(5),
              padding: EdgeInsets.symmetric(horizontal: 8, vertical: 13),
              decoration: BoxDecoration(
                borderRadius: BorderRadius.circular(10),
                gradient: LinearGradient(
                  colors: [
                    Theme.of(context).colorScheme.primaryFixed.withOpacity(0.3),
                    Theme.of(context)
                        .colorScheme
                        .secondaryFixed
                        .withOpacity(0.3),
                  ],
                  begin: Alignment.topCenter,
                  end: Alignment.bottomCenter,
                ),
              ),
              child: Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Flexible(
                    child: Row(
                      children: [
                        const Icon(
                          Icons.calendar_today_sharp,
                        ),
                        SizedBox(width: 8),
                        Flexible(
                          child: Text(
                            DateFormat('dd/MM/yyyy')
                                .format(widget.appointment.appointementDate),
                          ).tr(),
                        ),
                      ],
                    ),
                  ),
                  Text("|"),
                  Flexible(
                    child: Text(
                      "Price".tr() + ": ${widget.appointment.price} DA",
                    ).tr(),
                  ),
                ],
              ),
            ),
            const SizedBox(
              height: 7,
            ),
            if (widget.appointment.status == Status.upcoming)
              Padding(
                padding: const EdgeInsets.symmetric(horizontal: 10),
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                  children: [
                    Expanded(
                      child: TextButton(
                        onPressed: widget.onPressed,
                        child: Text("Cancel".tr()),
                      ),
                    ),
                    SizedBox(width: 8),
                    Expanded(
                      child: FilledButton(
                        onPressed: () {
                          showCupertinoDialog(
                            context: context,
                            builder: (BuildContext context) {
                              return CardDialog(
                                appointment: widget.appointment,
                                refresh: widget.refresh,
                              );
                            },
                          );
                        },
                        child: Text("Reschedule".tr()),
                      ),
                    ),
                  ],
                ),
              ),
            SizedBox(
              height: 4,
            ),
          ],
        ),
      ),
    );
  }
}
