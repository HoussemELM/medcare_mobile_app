import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/material.dart';
import 'package:flutter/widgets.dart';
import 'package:medcare_noobiezz/screen/service_screen.dart';

class ServiceList extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    final serviceTypes = [
      {"name": "Consultation".tr(), "asset": "asset/consultation.png"},
      {"name": "Radio".tr(), "asset": "asset/radio.png"},
      {"name": "Test".tr(), "asset": "asset/eye_test.png"},
      {"name": "Operation".tr(), "asset": "asset/operation.png"},
    ];
    return Scaffold(
      appBar: AppBar(
        centerTitle: true,
        title: Text(
          "Services types",
          style: TextStyle(fontWeight: FontWeight.w600, fontSize: 22),
        ).tr(),
      ),
      body: Padding(
        padding: const EdgeInsets.symmetric(vertical: 20),
        child: GridView.count(
          crossAxisSpacing: 10,
          mainAxisSpacing: 10,
          crossAxisCount: 2,
          children: List.generate(
            serviceTypes.length,
            (index) => GestureDetector(
              onTap: () {
                Navigator.of(context).push(MaterialPageRoute(
                  builder: (context) =>
                      ServiceScreen(serviceType: serviceTypes[index]["name"]!),
                ));
              },
              child: ClipRRect(
                  borderRadius: BorderRadius.circular(10),
                  child: Container(
                    padding: EdgeInsets.all(5),
                    margin: EdgeInsets.all(8),
                    decoration: BoxDecoration(
                        borderRadius: BorderRadius.circular(12),
                        color: Colors.white,
                        border:
                            Border.all(color: Color(0xFFFDD08F), width: 3.5)),
                    child: Column(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        SizedBox(),
                        Expanded(
                          flex: 3,
                          child: Image.asset(
                            serviceTypes[index]["asset"]!,
                          ),
                        ),
                        Expanded(
                          child: Text(
                            serviceTypes[index]["name"]!,
                            style: TextStyle(
                                color: Colors.black,
                                fontSize: 20,
                                fontWeight: FontWeight.bold),
                          ),
                        )
                      ],
                    ),
                  )),
            ),
          ),
        ),
      ),
    );
  }
}
