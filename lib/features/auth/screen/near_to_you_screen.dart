import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/material.dart';
import 'package:medcare_noobiezz/features/auth/screen/login_screen.dart';
import 'package:medcare_noobiezz/features/auth/screen/signup_screen.dart';
import 'package:shared_preferences/shared_preferences.dart';

class NearToYou extends StatefulWidget {
  const NearToYou({super.key});

  @override
  State<NearToYou> createState() => _NearToYouState();
}

class _NearToYouState extends State<NearToYou> {
  late Locale _selectedLocale;
  Widget registerButton(BuildContext context) {
    return ElevatedButton(
        onPressed: () {
          Navigator.pushReplacement(
              context, MaterialPageRoute(builder: ((context) => SignupPage())));
        },
        style: ButtonStyle(
            backgroundColor: WidgetStateProperty.all(Colors.white),
            padding: WidgetStateProperty.all(
                EdgeInsets.symmetric(vertical: 18, horizontal: 68))),
        child: const Text(
          "Register Now",
          style: TextStyle(fontSize: 17, fontWeight: FontWeight.w500),
        ).tr());
  }

  Widget loginButton(BuildContext context) {
    return FilledButton(
        onPressed: () {
          Navigator.pushReplacement(context,
              MaterialPageRoute(builder: ((context) => LoginScreen())));
        },
        style: ButtonStyle(
            padding: WidgetStateProperty.all(
                EdgeInsets.symmetric(vertical: 18, horizontal: 80))),
        child: Text(
          "Login Now",
          style: TextStyle(
              color: Colors.white, fontSize: 17, fontWeight: FontWeight.w500),
        ).tr());
  }

  @override
  void initState() {
    super.initState();
    _loadSelectedLocale();
  }

  Future<void> _loadSelectedLocale() async {
    SharedPreferences prefs = await SharedPreferences.getInstance();
    String? localeCode = prefs.getString('selectedLocale');
    if (localeCode != null) {
      _selectedLocale = Locale(localeCode);
      EasyLocalization.of(context)?.setLocale(_selectedLocale);
    } else {
      _selectedLocale = Locale('fr');
      EasyLocalization.of(context)?.setLocale(_selectedLocale);
    }
    setState(() {});
  }

  @override
  Widget build(BuildContext context) {
    Future<void> _saveSelectedLocale(Locale locale) async {
      SharedPreferences prefs = await SharedPreferences.getInstance();
      await prefs.setString('selectedLocale', locale.languageCode);
    }

    return Scaffold(
      appBar: AppBar(
        actions: [
          Image.asset(
            "asset/image.png",
            width: MediaQuery.of(context).size.width * 0.215,
          )
        ],
        elevation: 0,
        backgroundColor: Theme.of(context).colorScheme.background,
      ),
      body: Padding(
        padding: EdgeInsets.symmetric(
          vertical: MediaQuery.of(context).size.height * 0.0119,
          horizontal: MediaQuery.of(context).size.width * 0.0256,
        ),
        child: SingleChildScrollView(
          child: Column(
            mainAxisAlignment: MainAxisAlignment.start,
            crossAxisAlignment: CrossAxisAlignment.center,
            children: [
              Center(
                child: Image.asset(
                  "asset/doctors.png",
                  width: MediaQuery.of(context).size.width * 0.9,
                ),
              ),
              Padding(
                padding: EdgeInsets.only(
                  top: MediaQuery.of(context).size.height * 0.0532,
                  bottom: MediaQuery.of(context).size.height * 0.0059,
                ),
                child: Text(
                  "Near to you",
                  style: TextStyle(
                    fontSize: MediaQuery.of(context).size.width * 0.0821,
                    fontWeight: FontWeight.w700,
                    color: Theme.of(context).colorScheme.onSurfaceVariant,
                  ),
                ).tr(),
              ),
              Padding(
                padding: EdgeInsets.symmetric(
                  horizontal: MediaQuery.of(context).size.width * 0.1282,
                  vertical: MediaQuery.of(context).size.height * 0.0059,
                ),
                child: Center(
                  widthFactor: 0.7,
                  child: Text(
                    "schedule an e-visit and discuss the issues with your doctors ",
                    textAlign: TextAlign.center,
                    style: TextStyle(
                      color: Theme.of(context).colorScheme.onBackground,
                      fontSize: MediaQuery.of(context).size.width * 0.041,
                      fontWeight: FontWeight.bold,
                    ),
                  ).tr(),
                ),
              ),
              SizedBox(
                height: MediaQuery.of(context).size.height * 0.0237,
              ),
              Padding(
                padding: EdgeInsets.symmetric(
                  vertical: MediaQuery.of(context).size.height * 0.0178,
                ),
                child: Center(
                  child: loginButton(context),
                ),
              ),
              Padding(
                padding: EdgeInsets.only(
                    top: MediaQuery.of(context).size.height * 0.0178,
                    bottom: MediaQuery.of(context).size.height * 0.0095),
                child: Center(
                  child: registerButton(context),
                ),
              ),
              Padding(
                padding: EdgeInsets.symmetric(
                    vertical: 3.0,
                    horizontal: MediaQuery.of(context).size.width * 0.15),
                child: DropdownButtonFormField<Locale>(
                  alignment: Alignment.center,
                  value: _selectedLocale,
                  hint: Text("Select Language").tr(),
                  items: EasyLocalization.of(context)!
                      .supportedLocales
                      .map((locale) {
                    return DropdownMenuItem<Locale>(
                      value: locale,
                      child: Text(
                        locale.languageCode == 'ka'
                            ? "Amazigh".tr()
                            : locale.languageCode == 'en'
                                ? "English".tr()
                                : locale.languageCode == 'ar'
                                    ? "Arabic".tr()
                                    : "French".tr(),
                        style: TextStyle(
                            color: Theme.of(context).colorScheme.onSurface,
                            fontSize: 18),
                      ),
                    );
                  }).toList(),
                  onChanged: (locale) {
                    setState(() {
                      _selectedLocale = locale!;
                    });
                    EasyLocalization.of(context)?.setLocale(locale!);
                    _saveSelectedLocale(locale!);
                  },
                  decoration: InputDecoration(
                    contentPadding:
                        EdgeInsets.symmetric(vertical: 10, horizontal: 15),
                    border: OutlineInputBorder(
                      borderRadius: BorderRadius.circular(10),
                      borderSide: BorderSide(
                          color: Theme.of(context).colorScheme.primary),
                    ),
                    enabledBorder: OutlineInputBorder(
                      borderRadius: BorderRadius.circular(10),
                      borderSide: BorderSide(
                          color: Theme.of(context).colorScheme.primary),
                    ),
                    focusedBorder: OutlineInputBorder(
                      borderRadius: BorderRadius.circular(10),
                      borderSide: BorderSide(
                          color: Theme.of(context).colorScheme.secondary),
                    ),
                  ),
                  style: TextStyle(
                    color: Theme.of(context).colorScheme.onSurface,
                  ),
                  dropdownColor: Theme.of(context).colorScheme.surface,
                ),
              ),
              GestureDetector(
                child: Text(
                  "terms and conditions",
                  style: TextStyle(
                    color: Theme.of(context).colorScheme.onBackground,
                    fontSize: MediaQuery.of(context).size.width * 0.0359,
                    fontWeight: FontWeight.w400,
                    decoration: TextDecoration.underline,
                  ),
                ).tr(),
              )
            ],
          ),
        ),
      ),
    );
  }
}
