import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/material.dart';
import 'package:medcare_noobiezz/features/auth/screen/near_to_you_screen.dart';
import 'package:medcare_noobiezz/features/auth/services/auth_services.dart';
import 'package:medcare_noobiezz/features/auth/widgets/auth_button.dart';
import 'package:medcare_noobiezz/features/auth/widgets/auth_text_field.dart';

class LoginScreen extends StatefulWidget {
  const LoginScreen({super.key});

  @override
  State<LoginScreen> createState() => _LoginScreenState();
}

class _LoginScreenState extends State<LoginScreen> {
  late TextEditingController _phoneNumber;
  late TextEditingController _password;
  final LoginService _loginServices = LoginService();

  bool checked = false;
  bool isloading = false;
  GlobalKey<FormState> formkey = GlobalKey<FormState>();
  @override
  void initState() {
    // TODO: implement initState
    super.initState();

    _phoneNumber = TextEditingController();
    _password = TextEditingController();
  }

  @override
  void dispose() {
    super.dispose();

    _phoneNumber.dispose();
    _password.dispose();
  }

  void loginUser() async {
    setState(() {
      isloading = true;
    });
    await _loginServices.loginUser(
        context: context,
        password: _password.text,
        phoneNumber: _phoneNumber.text);
  }

  String? validatePhoneNumber(String? value) {
    if (value == null || value.isEmpty) {
      return "Phone number is required".tr();
    }
    final phoneRegExp = RegExp(r'^[0-9]{10}$');
    if (!phoneRegExp.hasMatch(value)) {
      return "Enter a valid 10-digit phone number".tr();
    }
    return null;
  }

  String? validatePassword(String? value) {
    if (value == null || value.isEmpty) {
      return "Password is required".tr();
    }
    if (value.length < 6) {
      return "Password must be at least 6 characters long".tr();
    }
    return null;
  }

  final _formKey = GlobalKey<FormState>();

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        actions: [
          Image.asset(
            "asset/image.png",
            width: MediaQuery.of(context).size.width * 0.215, // 84 / 390
          )
        ],
        elevation: 0,
        backgroundColor: Theme.of(context).colorScheme.background,
      ),
      body: Padding(
        padding: EdgeInsets.only(
          top: MediaQuery.of(context).size.height * 0.0596, // 50 / 844
          left: MediaQuery.of(context).size.width * 0.0205, // 8 / 390
          right: MediaQuery.of(context).size.width * 0.0205, // 8 / 390
        ),
        child: SingleChildScrollView(
          child: Column(
            children: [
              Container(
                alignment: context.locale.languageCode == "ar"
                    ? Alignment.centerRight
                    : Alignment.centerLeft,
                child: IconButton(
                  icon: const Icon(
                    Icons.arrow_back,
                    size: 40, // 33 / 390
                    color: Color.fromARGB(255, 253, 161, 1),
                  ),
                  onPressed: () {
                    Navigator.pushReplacement(context,
                        MaterialPageRoute(builder: ((context) => NearToYou())));
                  },
                ),
              ),
              SizedBox(
                height:
                    MediaQuery.of(context).size.height * 0.1183, // 100 / 844
              ),
              Container(
                padding: EdgeInsets.only(
                  bottom: MediaQuery.of(context).size.height * 0.006, // 5 / 844
                  left: MediaQuery.of(context).size.width * 0.0513, // 20 / 390
                ),
                alignment: context.locale.languageCode == "ar"
                    ? Alignment.topRight
                    : Alignment.topLeft,
                child: Text(
                  "Login",
                  style: TextStyle(
                      fontSize: MediaQuery.of(context).size.width *
                          0.0821, // 32 / 390
                      fontWeight: FontWeight.w700,
                      color: Theme.of(context).colorScheme.onBackground),
                ).tr(),
              ),
              Container(
                padding: EdgeInsets.only(
                  bottom:
                      MediaQuery.of(context).size.height * 0.0485, // 41 / 844
                  left: MediaQuery.of(context).size.width * 0.0513, // 20 / 390
                ),
                alignment: context.locale.languageCode == "ar"
                    ? Alignment.topRight
                    : Alignment.topLeft,
                child: Text(
                  "welcome back",
                  style: TextStyle(
                    fontSize:
                        MediaQuery.of(context).size.width * 0.0385, // 15 / 390
                    fontWeight: FontWeight.w400,
                    color: Theme.of(context).colorScheme.onBackground,
                  ),
                ).tr(),
              ),
              Form(
                key: _formKey,
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.center,
                  children: [
                    AuthTextField(
                      validator: validatePhoneNumber,
                      hint: "Phone number".tr(),
                      icon: Icons.phone_iphone_outlined,
                      controller: _phoneNumber,
                      obsecure: false,
                    ),
                    AuthTextField(
                      validator: validatePassword,
                      hint: "Password".tr(),
                      icon: Icons.lock_outline,
                      controller: _password,
                      obsecure: true,
                    ),
                    GestureDetector(
                      child: Padding(
                        padding: EdgeInsets.all(
                            MediaQuery.of(context).size.width *
                                0.0205), // 8 / 390
                        child: Text(
                          "forgot password ?".tr(),
                          style: TextStyle(
                            color: Theme.of(context).colorScheme.onBackground,
                            fontSize: MediaQuery.of(context).size.width *
                                0.0359, // 14 / 390
                            fontWeight: FontWeight.w400,
                            decoration: TextDecoration.underline,
                          ),
                        ),
                      ),
                    ),
                    SizedBox(
                      height: MediaQuery.of(context).size.height *
                          0.0593, // 50 / 844
                    ),
                    AuthButton(onPressed: loginUser, text: "Login".tr()),
                  ],
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
