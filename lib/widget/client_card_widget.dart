import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/material.dart';
import 'package:flutter/widgets.dart';
import 'package:medcare_noobiezz/providers/navbar_provider.dart';
import 'package:provider/provider.dart';
import 'package:smooth_page_indicator/smooth_page_indicator.dart';

var appImageProvider = AssetImage("asset/doctors.png");
var mobileImage = AssetImage("asset/mobile.png");

class ClientHeader extends StatelessWidget {
  final EdgeInsetsGeometry contentPadding;
  const ClientHeader(
      {super.key, this.contentPadding = const EdgeInsets.all(0)});

  @override
  Widget build(BuildContext context) {
    PageController _pageController = PageController();
    return Card(
      clipBehavior: Clip.antiAlias,
      child: Column(
        children: [
          SizedBox(
            height: MediaQuery.of(context).size.height * 0.189,
            child: PageView.builder(
                controller: _pageController,
                itemCount: pages.length,
                itemBuilder: (context, i) {
                  return pages[i];
                }),
          ),
          SmoothPageIndicator(
              controller: _pageController,
              count: pages.length,
              effect: ExpandingDotsEffect(
                dotColor: Colors.grey,
                activeDotColor: Theme.of(context).primaryColor,
                dotHeight: 8,
                dotWidth: 8,
                spacing: 4,
              )),
          SizedBox(
            height: 5,
          )
        ],
      ),
    );
  }
}

List<Widget> pages = [
  const ClientAppointemntHeader(),
  const ClientOfferHeader(),
];

class ClientAppointemntHeader extends StatelessWidget {
  final EdgeInsetsGeometry contentPadding;
  const ClientAppointemntHeader(
      {super.key, this.contentPadding = const EdgeInsets.all(0)});

  @override
  Widget build(BuildContext context) {
    return Stack(
      children: [
        Positioned.fill(
          ///in the right top corner
          left: 220,
          child: Container(
            decoration:
                BoxDecoration(image: DecorationImage(image: appImageProvider)),
          ),
        ),
        // Container for griedaint
        Positioned.fill(
          child: Container(
            decoration: BoxDecoration(
              gradient: LinearGradient(
                colors: [
                  Theme.of(context).colorScheme.surfaceTint.withOpacity(0.5),
                  Theme.of(context).primaryColor.withOpacity(0.0),
                ],
                begin: Alignment.topCenter,
                end: Alignment.bottomCenter,
              ),
            ),
          ),
        ),
        Padding(
          padding: const EdgeInsets.all(16),
          child: Column(
            children: [
              Align(
                alignment: Alignment.centerLeft,
                child: Text('Good Morning,'.tr(),
                    style: Theme.of(context)
                        .textTheme
                        .titleLarge!
                        .copyWith(color: Colors.white)),
              ),
              const SizedBox(height: 16),
              Align(
                alignment: Alignment.centerLeft,
                child: Text(
                  "Your satisfaction our priority".tr(), //TODO translate
                  style: const TextStyle(
                    fontSize: 14,
                    fontWeight: FontWeight.bold,
                    color: Colors.white,
                  ),
                ),
              ),
              SizedBox(height: MediaQuery.sizeOf(context).height * 0.0180),
              Align(
                alignment: Alignment.centerLeft,
                child: FilledButton(
                  style: ElevatedButton.styleFrom(
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(25),
                    ),
                  ),
                  onPressed: () {
                    context.read<CurrentPartProvider>().currentPart = 2;
                  },
                  child: Text('See appointements'.tr()), //TODO translate
                ),
              ),
            ],
          ),
        )
      ],
    );
  }
}

class ClientOfferHeader extends StatelessWidget {
  final EdgeInsetsGeometry contentPadding;
  const ClientOfferHeader(
      {super.key, this.contentPadding = const EdgeInsets.all(0)});

  @override
  Widget build(BuildContext context) {
    var textPadding = context.locale.languageCode == "ar"
        ? const EdgeInsets.only(right: 5)
        : const EdgeInsets.only(left: 5);

    return Stack(
      children: [
        Positioned.fill(
          ///in the right top corner
          left: 220,
          child: Container(
            decoration:
                BoxDecoration(image: DecorationImage(image: mobileImage)),
          ),
        ),
        Positioned.fill(
          child: Container(
            decoration: BoxDecoration(
              gradient: LinearGradient(
                colors: [
                  Theme.of(context).colorScheme.surfaceTint.withOpacity(0.5),
                  Theme.of(context).primaryColor.withOpacity(0.0),
                ],
                begin: Alignment.topCenter,
                end: Alignment.bottomCenter,
              ),
            ),
          ),
        ),
        Padding(
          padding: const EdgeInsets.all(16),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                'In this app, we offer:'.tr(),
                style: Theme.of(context)
                    .textTheme
                    .titleLarge!
                    .copyWith(color: Colors.white),
              ),
              const SizedBox(
                height: 4,
              ),
              Padding(
                padding: textPadding,
                child: Text(
                  'The ability to view the services available at the clinic'
                      .tr(),
                  style: const TextStyle(
                    fontSize: 14,
                    fontWeight: FontWeight.bold,
                    color: Colors.white,
                  ),
                ),
              ),
              Padding(
                padding: textPadding,
                child: Text(
                  'The ability to book medical appointments'.tr(),
                  style: const TextStyle(
                    fontSize: 14,
                    fontWeight: FontWeight.bold,
                    color: Colors.white,
                  ),
                ),
              ),
            ],
          ),
        )
      ],
    );
  }
}
