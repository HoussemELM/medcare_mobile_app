import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/material.dart';
import 'package:medcare_noobiezz/features/auth/services/auth_services.dart';
import 'package:medcare_noobiezz/main.dart';
import 'package:medcare_noobiezz/providers/patient_provider.dart';
import 'package:medcare_noobiezz/providers/theme_provider.dart';
import 'package:medcare_noobiezz/screen/change_password.dart';
import 'package:iconsax/iconsax.dart';
import 'package:provider/provider.dart';
import 'package:shared_preferences/shared_preferences.dart';

class SettingsPage extends StatefulWidget {
  SettingsPage({super.key});

  @override
  State<SettingsPage> createState() => _SettingsPageState();
}

class _SettingsPageState extends State<SettingsPage> {
  bool areNotificationsEnabled = true;

  Future<Locale?> _loadSelectedLocale() async {
    SharedPreferences prefs = await SharedPreferences.getInstance();
    String? localeCode = prefs.getString('selectedLocale');
    if (localeCode != null) {
      return Locale(localeCode);
    } else {
      return Locale('fr');
    }
  }

  Future<void> _saveSelectedLocale(Locale locale) async {
    SharedPreferences prefs = await SharedPreferences.getInstance();
    await prefs.setString('selectedLocale', locale.languageCode);
  }

  Future<bool?> _loadDarkMode() async {
    SharedPreferences prefs = await SharedPreferences.getInstance();
    return prefs.getBool('darkMode');
  }

  Future<void> _saveDarkMode(bool value) async {
    SharedPreferences prefs = await SharedPreferences.getInstance();
    await prefs.setBool('darkMode', value);
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Theme.of(context).colorScheme.background,
      appBar: AppBar(
        backgroundColor: Theme.of(context).colorScheme.background,
        title: Text("Settings").tr(),
      ),
      body: SingleChildScrollView(
        child: FutureBuilder<Locale?>(
          future: _loadSelectedLocale(),
          builder:
              (BuildContext context, AsyncSnapshot<Locale?> localeSnapshot) {
            return FutureBuilder<bool?>(
              future: _loadDarkMode(),
              builder: (BuildContext context,
                  AsyncSnapshot<bool?> darkModeSnapshot) {
                if (localeSnapshot.connectionState == ConnectionState.waiting ||
                    darkModeSnapshot.connectionState ==
                        ConnectionState.waiting) {
                  return Center(child: CircularProgressIndicator());
                } else if (localeSnapshot.hasError ||
                    darkModeSnapshot.hasError) {
                  return Center(child: Text('Error loading data'));
                } else {
                  Locale? _selectedLocale = localeSnapshot.data ?? Locale('fr');
                  bool _darkMode = darkModeSnapshot.data ?? false;
                  return Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Center(
                        child: CircleAvatar(
                          radius: 35,
                          child: Text(Provider.of<PatientProvider>(context)
                                  .patient!
                                  .lastName[0]
                                  .toUpperCase() +
                              Provider.of<PatientProvider>(context)
                                  .patient!
                                  .firstName[0]
                                  .toUpperCase()),
                        ),
                      ),
                      Center(
                        child: Text(
                          Provider.of<PatientProvider>(context)
                                  .patient!
                                  .firstName +
                              " " +
                              Provider.of<PatientProvider>(context)
                                  .patient!
                                  .lastName,
                          style: Theme.of(context).textTheme.bodyLarge,
                        ),
                      ),
                      SizedBox(
                        height: 20,
                      ),
                      ListTile(
                        title: Text("Notifications").tr(),
                        trailing: Switch(
                          value: areNotificationsEnabled,
                          onChanged: (bool value) {
                            setState(() {
                              areNotificationsEnabled = value;
                            });
                          },
                        ),
                      ),
                      ListTile(
                        title: Text("Dark Mode").tr(),
                        trailing: Switch(
                          value: _darkMode,
                          onChanged: (bool value) async {
                            setState(() {
                              _darkMode = value;
                            });
                            await _saveDarkMode(value);
                            Provider.of<ThemeProvider>(context, listen: false)
                                .toggleTheme();
                          },
                        ),
                      ),
                      SizedBox(height: 10),
                      Padding(
                        padding: const EdgeInsets.only(left: 10, right: 20),
                        child: DropdownButtonFormField<Locale>(
                          alignment: Alignment.centerLeft,
                          value: _selectedLocale,
                          hint: Text("Select Language").tr(),
                          icon: Icon(Iconsax.activity),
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
                                    color: Theme.of(context)
                                        .colorScheme
                                        .onBackground),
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
                        ),
                      ),
                      SizedBox(
                        height: 10,
                      ),
                      ListTile(
                        leading: Icon(
                          Iconsax.lock,
                          color: Colors.red,
                        ),
                        title: Text("Change Password").tr(),
                        onTap: () {
                          Navigator.push(
                              context,
                              MaterialPageRoute(
                                  builder: (context) => ChangePassword()));
                        },
                      ),
                      ListTile(
                        leading: const Icon(
                          Iconsax.logout,
                          color: Colors.red,
                        ),
                        title: const Text("Logout").tr(),
                        onTap: () {
                          logout();
                          Navigator.of(context).pushAndRemoveUntil(
                            MaterialPageRoute(builder: (context) => MyApp()),
                            (Route<dynamic> route) => false,
                          );
                        },
                      ),
                    ],
                  );
                }
              },
            );
          },
        ),
      ),
    );
  }
}
