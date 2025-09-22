import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/material.dart';
import 'package:medcare_noobiezz/widget/services_card.dart';
import 'package:iconsax/iconsax.dart';

class ServiceScreen extends StatefulWidget {
  final String serviceType;
  ServiceScreen({super.key, required this.serviceType});

  @override
  State<ServiceScreen> createState() => _ServiceScreenState();
}

class _ServiceScreenState extends State<ServiceScreen> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text(widget.serviceType).tr(),
      ),
      body: Column(
        children: [
          SizedBox(
            height: 15,
          ),
          Padding(
            padding: const EdgeInsets.only(left: 10, right: 10),
            child: TextField(
              decoration: InputDecoration(
                border: InputBorder.none,
                labelText: "Search Service".tr(),
                prefixIcon: const Icon(
                  Iconsax.search_normal,
                  size: 35,
                ),
                contentPadding:
                    EdgeInsets.symmetric(vertical: 8, horizontal: 10),
              ),
            ),
          ),
          ServiceCardList(serviceType: widget.serviceType),
        ],
      ),
    );
  }
}
