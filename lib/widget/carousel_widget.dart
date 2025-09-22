import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/material.dart';

class Carousel extends StatelessWidget {
  const Carousel({super.key});

  @override
  Widget build(BuildContext context) {
    return Container(
      width: double.infinity,
      height: MediaQuery.of(context).size.height * 0.26,
      margin: const EdgeInsets.all(10),
      decoration: BoxDecoration(
        color: const Color(0xFF99C9A1),
        borderRadius: BorderRadius.circular(14),
        boxShadow: const [
          BoxShadow(
            offset: Offset(0, 12),
            spreadRadius: -6,
            color: Color.fromARGB(145, 153, 201, 161),
          ),
          BoxShadow(
            offset: Offset(0, 24),
            spreadRadius: -12,
            color: Color.fromARGB(61, 153, 201, 161),
          ),
        ],
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Expanded(
            child: Padding(
              padding: const EdgeInsets.only(right: 25, left: 20, top: 30),
              child: Text(
                "Welcome to ophthalmology clinic".tr(),
                style: Theme.of(context).textTheme.titleLarge?.copyWith(
                    color: Colors.white, fontWeight: FontWeight.bold),
              ),
            ),
          ),
          Row(
            children: [
              const Expanded(child: SizedBox()),
              Expanded(
                child: Container(
                  height: 80,
                  decoration: const BoxDecoration(
                    image: DecorationImage(
                      image: AssetImage("asset/homeview.png"),
                      fit: BoxFit.cover,
                    ),
                  ),
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }
}
