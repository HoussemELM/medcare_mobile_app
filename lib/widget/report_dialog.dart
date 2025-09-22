import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/material.dart';
import 'package:medcare_noobiezz/models/appointment_model.dart';
import 'package:medcare_noobiezz/models/report_model.dart';
import 'package:iconsax/iconsax.dart';
import 'package:intl/intl.dart';

void showReportDialog(
    BuildContext context, ReportModel report, AppointmentModel m) {
  showDialog(
    context: context,
    builder: (BuildContext context) {
      return Dialog(
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(20.0),
        ),
        child: Container(
          padding: const EdgeInsets.all(16.0),
          decoration: BoxDecoration(
            borderRadius: BorderRadius.circular(20.0),
          ),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              ClipRRect(
                borderRadius: BorderRadius.circular(20.0),
                child: Image.asset(
                  'asset/report.jpg',
                  width: 200,
                  height: 200,
                  fit: BoxFit.cover,
                ),
              ),
              ListTile(
                  enabled: false,
                  leading: Icon(Icons.info),
                  title: Text(
                    "Report Information".tr(),
                    style: Theme.of(context).textTheme.bodyLarge,
                  )),
              ListTile(
                leading: Icon(Iconsax.user),
                subtitle: Text(
                  "Service Type".tr(),
                ),
                title: Text(
                  m.serviceType,
                ),
              ),
              ListTile(
                leading: Icon(Iconsax.calendar),
                subtitle: Text(
                  "Date".tr(),
                ),
                title: Text(
                  DateFormat("yyyy-MM-dd").format(report.date),
                ),
              ),
              ListTile(
                leading: Icon(Iconsax.clock),
                subtitle: Text(
                  "Description".tr(),
                ),
                title: Text(
                  report.description,
                ),
              ),
              ListTile(
                leading: Icon(Iconsax.clock),
                subtitle: Text(
                  "Price".tr(),
                ),
                title: Text(
                  "${report.cost} DA",
                ),
              ),
              FilledButton(
                onPressed: () => Navigator.pop(context),
                child: Text("Close".tr()),
              ),
            ],
          ),
        ),
      );
    },
  );
}
