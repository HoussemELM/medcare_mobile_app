import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:flutter/widgets.dart';
import 'package:medcare_noobiezz/models/ticketService.dart';
import 'package:medcare_noobiezz/providers/theme_provider.dart';
import 'package:medcare_noobiezz/providers/user_ticket_provider.dart';
import 'package:percent_indicator/percent_indicator.dart';
import 'package:provider/provider.dart';

class ServiceWidget extends StatelessWidget {
  final TicketService ticketService;
  final int index, counter;
  const ServiceWidget(
      {super.key,
      required this.ticketService,
      required this.index,
      required this.counter});

  @override
  Widget build(BuildContext context) {
    var theme = Theme.of(context);
    const Color firstLight = Color.fromRGBO(148, 224, 187, 1);
    const Color secondLight = Color.fromRGBO(73, 151, 125, 1);
    const Color thirdLight = Color.fromRGBO(49, 186, 140, 1);
    const Color firstDark = Color.fromARGB(255, 73, 127, 105);
    const Color secondDark = Color.fromARGB(255, 55, 97, 80);
    const Color thirdDark = Color.fromARGB(255, 70, 121, 100);

    return Scaffold(
      body: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Expanded(
            flex: Provider.of<UserTicketProvider>(context).userTicket != null &&
                    Provider.of<UserTicketProvider>(context)
                            .userTicket!
                            .serviceType ==
                        ticketService.serviceName
                ? 8
                : 24,
            child: Container(
              margin: EdgeInsets.symmetric(horizontal: 16),
              decoration: BoxDecoration(
                gradient:
                    !(Provider.of<ThemeProvider>(context).isDarkModeEnabled)
                        ? LinearGradient(
                            colors: [firstLight, secondLight, thirdLight],
                            begin: Alignment.topLeft,
                            end: Alignment.bottomRight,
                          )
                        : LinearGradient(
                            colors: [firstDark, secondDark, thirdDark],
                            begin: Alignment.topLeft,
                            end: Alignment.bottomRight,
                          ),
                boxShadow: [
                  BoxShadow(
                    color: theme.shadowColor.withOpacity(0.5),
                    spreadRadius: 5,
                    blurRadius: 7,
                    offset: Offset(0, 3),
                  ),
                ],
                borderRadius: BorderRadius.only(
                  bottomLeft: Radius.circular(40),
                  bottomRight: Radius.circular(40),
                ),
              ),
              alignment: Alignment.center,
              padding: const EdgeInsets.symmetric(vertical: 40, horizontal: 10),
              child: Column(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                crossAxisAlignment: CrossAxisAlignment.center,
                children: [
                  Container(
                    margin: EdgeInsets.only(top: 35, left: 10),
                    alignment: context.locale.languageCode == "ar"
                        ? Alignment.centerRight
                        : Alignment.centerLeft,
                    child: Text(ticketService.serviceName.tr(),
                        style: TextStyle(
                            color: theme.colorScheme.onSurface,
                            fontSize: 22,
                            fontWeight: FontWeight.bold)),
                  ),
                  CircularPercentIndicator(
                    animation: true,
                    arcType: ArcType.FULL,
                    arcBackgroundColor: Colors.white,
                    radius: MediaQuery.of(context).size.width * 0.38,
                    lineWidth: 10.0,
                    percent: ticketService.currentTicket == 0
                        ? 0
                        : ticketService.currentTicket / counter,
                    center: Container(
                      padding: EdgeInsets.all(7),
                      width: MediaQuery.of(context).size.width * 0.65,
                      height: MediaQuery.of(context).size.width * 0.65,
                      margin: const EdgeInsets.all(5),
                      decoration: BoxDecoration(
                        shape: BoxShape.circle,
                        border:
                            Border.all(color: theme.dividerColor, width: 0.7),
                      ),
                      child: Column(
                        mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                        children: [
                          Text(
                            "Current ticket",
                            style: TextStyle(
                              fontSize: 22,
                              color: theme.colorScheme.onSurface,
                              fontWeight: FontWeight.bold,
                            ),
                          ).tr(),
                          Text(
                            ticketService.currentTicket
                                .toString()
                                .padLeft(2, "0"),
                            style: const TextStyle(
                              fontSize: 70,
                              color: Colors.white,
                              fontWeight: FontWeight.bold,
                            ),
                          ),
                          CustomPaint(
                            size: Size(50, 2),
                            painter: LinePainter(),
                          ),
                          Text(
                            counter.toString().padLeft(2, "0"),
                            style: TextStyle(
                              fontSize: 22,
                              color: theme.colorScheme.onSurface,
                              fontWeight: FontWeight.bold,
                            ),
                          ),
                        ],
                      ),
                    ),
                    progressColor: Colors.amber.shade900,
                    backgroundColor: theme.colorScheme.onPrimary,
                    circularStrokeCap: CircularStrokeCap.round,
                    backgroundWidth: 10.0,
                  ),
                  SizedBox(
                    child: Padding(
                      padding: const EdgeInsets.all(8.0),
                      child: Row(
                        mainAxisAlignment: MainAxisAlignment.spaceBetween,
                        children: [
                          if (index != 0)
                            Icon(Icons.arrow_back)
                          else
                            SizedBox(),
                          if (index != 3) Icon(Icons.arrow_forward)
                        ],
                      ),
                    ),
                  )
                ],
              ),
            ),
          ),
          Expanded(
            flex: 3,
            child: Container(
              alignment: Alignment.center,
              child: Provider.of<UserTicketProvider>(context).userTicket !=
                          null &&
                      Provider.of<UserTicketProvider>(context)
                              .userTicket!
                              .serviceType ==
                          ticketService.serviceName
                  ? Card(
                      clipBehavior: Clip.antiAliasWithSaveLayer,
                      margin: EdgeInsets.symmetric(
                          horizontal: MediaQuery.sizeOf(context).width * 0.08,
                          vertical: MediaQuery.sizeOf(context).height * 0.03),
                      shadowColor: Theme.of(context)
                          .colorScheme
                          .primary
                          .withOpacity(0.5),
                      elevation: 2,
                      surfaceTintColor:
                          Theme.of(context).colorScheme.primaryContainer,
                      child: Padding(
                        padding: const EdgeInsets.all(12),
                        child: Column(
                          children: [
                            const SizedBox(height: 4),
                            Row(
                              children: [
                                Expanded(
                                  child: Column(
                                    crossAxisAlignment:
                                        CrossAxisAlignment.start,
                                    children: [
                                      Center(
                                        child: Text(
                                          "Your Ticket",
                                          textAlign: TextAlign.center,
                                          style: DefaultTextStyle.of(context)
                                              .style
                                              .copyWith(
                                                  fontWeight: FontWeight.bold,
                                                  fontSize: 20),
                                        ).tr(),
                                      ),
                                      const SizedBox(height: 10),
                                      Text.rich(
                                        TextSpan(
                                          children: [
                                            TextSpan(
                                              text: "Service".tr() + " : ",
                                              style:
                                                  DefaultTextStyle.of(context)
                                                      .style
                                                      .copyWith(
                                                          fontWeight:
                                                              FontWeight.bold),
                                            ),
                                            TextSpan(
                                              text: Provider.of<
                                                          UserTicketProvider>(
                                                      context)
                                                  .userTicket!
                                                  .serviceType
                                                  .tr(),
                                              style:
                                                  DefaultTextStyle.of(context)
                                                      .style
                                                      .copyWith(
                                                          fontSize: 21,
                                                          fontWeight:
                                                              FontWeight.bold,
                                                          color:
                                                              Theme.of(context)
                                                                  .colorScheme
                                                                  .primary),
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
                                              text: "Number".tr() + " : ",
                                              style:
                                                  DefaultTextStyle.of(context)
                                                      .style
                                                      .copyWith(
                                                          fontWeight:
                                                              FontWeight.bold),
                                            ),
                                            TextSpan(
                                              text: Provider.of<
                                                          UserTicketProvider>(
                                                      context)
                                                  .userTicket!
                                                  .number
                                                  .toString()
                                                  .padLeft(2, "0"),
                                              style:
                                                  DefaultTextStyle.of(context)
                                                      .style
                                                      .copyWith(
                                                          fontSize: 21,
                                                          fontWeight:
                                                              FontWeight.bold,
                                                          color:
                                                              Theme.of(context)
                                                                  .colorScheme
                                                                  .primary),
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
                    )
                  : SizedBox(),
            ),
          ),
        ],
      ),
    );
  }
}

class LinePainter extends CustomPainter {
  @override
  void paint(Canvas canvas, Size size) {
    final paint = Paint()
      ..color = Colors.white
      ..strokeWidth = 2.0
      ..style = PaintingStyle.stroke;
    canvas.drawLine(
      Offset(0, size.height / 2),
      Offset(size.width, size.height / 2),
      paint,
    );
  }

  @override
  bool shouldRepaint(covariant CustomPainter oldDelegate) {
    return false;
  }
}
