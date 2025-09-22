import 'package:animated_splash_screen/animated_splash_screen.dart';
import 'package:awesome_notifications/awesome_notifications.dart';
import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/material.dart';
import 'package:medcare_noobiezz/features/auth/screen/near_to_you_screen.dart';
import 'package:medcare_noobiezz/models/patient_model.dart';
import 'package:medcare_noobiezz/providers/counters_provider.dart';
import 'package:medcare_noobiezz/providers/navbar_provider.dart';
import 'package:medcare_noobiezz/controller/notification_controller.dart';
import 'package:medcare_noobiezz/providers/services_provider.dart';
import 'package:medcare_noobiezz/providers/theme_provider.dart';
import 'package:medcare_noobiezz/providers/patient_provider.dart';
import 'package:medcare_noobiezz/providers/user_ticket_provider.dart';
import 'package:medcare_noobiezz/screen/overview.dart';
import 'package:medcare_noobiezz/services/notifications_service.dart';
import 'package:medcare_noobiezz/services/patient_service.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:page_transition/page_transition.dart';
import 'package:provider/provider.dart';
import 'package:shared_preferences/shared_preferences.dart';

void main() async {
  WidgetsFlutterBinding.ensureInitialized();
  await NotificationService.initilizeNotification();
  await EasyLocalization.ensureInitialized();

  runApp(MultiProvider(
    providers: [
      ChangeNotifierProvider(create: (context) => CurrentPartProvider()),
      ChangeNotifierProvider(create: (context) => ThemeProvider()),
      ChangeNotifierProvider(create: (context) => PatientProvider()),
      ChangeNotifierProvider(create: (context) => UserTicketProvider()),
      ChangeNotifierProvider(create: (context) => ServicesProvider()),
      ChangeNotifierProvider(create: (context) => CountersProvider())
    ],
    child: EasyLocalization(
        supportedLocales: const [
          Locale("ka", ""),
          Locale("en", ""),
          Locale("ar", ""),
          Locale("fr", "")
        ],
        path: "asset/translations",
        saveLocale: true,
        fallbackLocale: const Locale('en', ""),
        child: const MyApp()),
  ));
}

class MyApp extends StatefulWidget {
  const MyApp({super.key});

  @override
  State<MyApp> createState() => _MyAppState();
}

class _MyAppState extends State<MyApp> {
  Future<Widget> authGate(BuildContext context) async {
    SharedPreferences sharedPreferences = await SharedPreferences.getInstance();
    Provider.of<CurrentPartProvider>(context, listen: false).currentPart = 0;
    Provider.of<ThemeProvider>(context, listen: false).setDarkMode =
        sharedPreferences.getBool('darkMode') == null
            ? false
            : sharedPreferences.getBool('darkMode')!;
    if (sharedPreferences.getString("x-auth-token") == null ||
        sharedPreferences.getString("x-auth-token")!.isEmpty) {
      return NearToYou();
    } else {
      final patientService = PatientService.instance;
      PatientModel patient = await patientService.getPatient();
      Provider.of<PatientProvider>(context, listen: false).setPatient = patient;
      return Overview();
    }
  }

  @override
  void initState() {
    AwesomeNotifications().setListeners(
      onActionReceivedMethod: NotificationController.onActionReceivedMethod,
      onNotificationCreatedMethod:
          NotificationController.onNotificationCreatedMethod,
      onDismissActionReceivedMethod:
          NotificationController.onDismissActionReceuvedMethod,
      onNotificationDisplayedMethod:
          NotificationController.onNotificationDisplayedMethod,
    );

    super.initState();
  }

  @override
  Widget build(BuildContext context) {
    var defaultTheme = ThemeData(
      colorSchemeSeed: Colors.greenAccent,
      // tapTargetSize: MaterialTapTargetSize.shrinkWrap to allow the button to be smaller
      materialTapTargetSize: MaterialTapTargetSize.shrinkWrap,
      dialogTheme: DialogTheme(
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(20),
        ),
        actionsPadding: EdgeInsets.zero,
      ),

      //colorScheme: ColorScheme.fromSwatch(primarySwatch: Colors.amber),
      useMaterial3: true,
      textTheme: GoogleFonts.poppinsTextTheme().copyWith(),
      inputDecorationTheme: const InputDecorationTheme(
        contentPadding: EdgeInsets.symmetric(horizontal: 16),
        border: OutlineInputBorder(
          borderRadius: BorderRadius.all(Radius.circular(8)),
        ),
        enabledBorder: OutlineInputBorder(
          borderRadius: BorderRadius.all(Radius.circular(8)),
          borderSide: BorderSide(color: Color(0xFFBDBDBD)),
        ),
        focusedBorder: OutlineInputBorder(
          borderRadius: BorderRadius.all(Radius.circular(8)),
          borderSide: BorderSide(color: Color(0xFFBDBDBD)),
        ),
        errorBorder: OutlineInputBorder(
          borderRadius: BorderRadius.all(Radius.circular(8)),
          borderSide: BorderSide(color: Color(0xFFBDBDBD)),
        ),
        focusedErrorBorder: OutlineInputBorder(
          borderRadius: BorderRadius.all(Radius.circular(8)),
          borderSide: BorderSide(color: Color(0xFFBDBDBD)),
        ),
      ),
    );
    return Consumer<ThemeProvider>(builder: (context, themeProvider, child) {
      return MaterialApp(
        localizationsDelegates: context.localizationDelegates,
        supportedLocales: context.supportedLocales,
        locale: context.locale,
        debugShowCheckedModeBanner: false,
        title: 'ui test',
        themeMode:
            themeProvider.isDarkModeEnabled ? ThemeMode.dark : ThemeMode.light,
        theme: defaultTheme,
        darkTheme: ThemeData(
          brightness: Brightness.dark,

          // tapTargetSize: MaterialTapTargetSize.shrinkWrap to allow the button to be smaller
          materialTapTargetSize: MaterialTapTargetSize.shrinkWrap,
          dialogTheme: DialogTheme(
            shape: RoundedRectangleBorder(
              borderRadius: BorderRadius.circular(20),
            ),
            actionsPadding: EdgeInsets.zero,
          ),

          colorSchemeSeed: Colors.greenAccent,
          useMaterial3: true,
          listTileTheme: const ListTileThemeData(
            shape: RoundedRectangleBorder(
              borderRadius: BorderRadius.all(Radius.circular(10)),
            ),
          ),
          textTheme: GoogleFonts.poppinsTextTheme(
            ThemeData().textTheme.apply(
                  bodyColor: Colors.white,
                  displayColor: Colors.white,
                ),
          ),

          tabBarTheme: const TabBarTheme(
            dividerColor: Colors.transparent,
          ),
          inputDecorationTheme: const InputDecorationTheme(
            contentPadding: EdgeInsets.symmetric(horizontal: 16),
            border: OutlineInputBorder(
              borderRadius: BorderRadius.all(Radius.circular(8)),
            ),
            enabledBorder: OutlineInputBorder(
              borderRadius: BorderRadius.all(Radius.circular(8)),
              borderSide: BorderSide(color: Color(0xFFBDBDBD)),
            ),
            focusedBorder: OutlineInputBorder(
              borderRadius: BorderRadius.all(Radius.circular(8)),
              borderSide: BorderSide(color: Color(0xFFBDBDBD)),
            ),
            errorBorder: OutlineInputBorder(
              borderRadius: BorderRadius.all(Radius.circular(8)),
              borderSide: BorderSide(color: Color(0xFFBDBDBD)),
            ),
            focusedErrorBorder: OutlineInputBorder(
              borderRadius: BorderRadius.all(Radius.circular(8)),
              borderSide: BorderSide(color: Color(0xFFBDBDBD)),
            ),
          ),
        ),
        home: AnimatedSplashScreen.withScreenFunction(
            splash: "asset/image.png",
            curve: Curves.easeInOut,
            backgroundColor: const Color.fromRGBO(206, 220, 213, 1),
            screenFunction: () => authGate(context),
            pageTransitionType: PageTransitionType.theme,
            animationDuration: const Duration(milliseconds: 700)),
      );
    });
  }
}
