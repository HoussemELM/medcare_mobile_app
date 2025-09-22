import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/material.dart';
import 'package:medcare_noobiezz/features/auth/screen/near_to_you_screen.dart';
import 'package:medcare_noobiezz/features/auth/services/auth_services.dart';
import 'package:medcare_noobiezz/features/auth/widgets/auth_button.dart';
import 'package:medcare_noobiezz/features/auth/widgets/auth_name_field.dart';
import 'package:medcare_noobiezz/features/auth/widgets/auth_text_field.dart';

class SignupPage extends StatefulWidget {
  const SignupPage({super.key});

  @override
  State<SignupPage> createState() => _SignupPageState();
}

class _SignupPageState extends State<SignupPage> {
  late TextEditingController _email;
  late TextEditingController _password;
  late TextEditingController _confirmPassword;
  late TextEditingController _firstName;
  late TextEditingController _lastName;
  late TextEditingController _displayName;
  late TextEditingController _phoneNumber;
  DateTime? selectedDate = null;

  String? validatePassword(String? value) {
    if (value == null || value.isEmpty) {
      return 'Password is required';
    }
    if (value.length < 6) {
      return 'Password must be at least 6 characters long';
    }
    return null;
  }

  String? validateConfirmPassword(String? value) {
    if (value == null || value.isEmpty) {
      return 'Confirm password is required';
    }

    if (value != _password.text) {
      return 'Passwords do not match';
    }
    return null;
  }

  String? validateName(String? value, String fieldName) {
    if (value == null || value.isEmpty) {
      return '$fieldName is required';
    }
    return null;
  }

  String? validatePhoneNumber(String? value) {
    if (value == null || value.isEmpty) {
      return 'Phone number is required';
    }
    final phoneRegExp = RegExp(r'^[0-9]{10}$');
    if (!phoneRegExp.hasMatch(value)) {
      return 'Enter a valid 10-digit phone number';
    }
    return null;
  }

  final _registerService = RegisterService();
  final _formKey = GlobalKey<FormState>();
  bool checked = false;
  GlobalKey<FormState> signupKey = GlobalKey<FormState>();
  @override
  void initState() {
    super.initState();

    _email = TextEditingController();
    _password = TextEditingController();
    _confirmPassword = TextEditingController();
    _firstName = TextEditingController();
    _lastName = TextEditingController();
    _displayName = TextEditingController();
    _phoneNumber = TextEditingController();
  }

  @override
  void dispose() {
    super.dispose();
    _displayName.dispose();
    _email.dispose();
    _firstName.dispose();
    _lastName.dispose();
    _confirmPassword.dispose();
    _password.dispose();
    _phoneNumber.dispose();
  }

  bool isloading = false;
  void register() {
    setState(() {
      isloading = true;
    });
    _registerService.registerUser(
        context: context,
        phoneNumber: _phoneNumber.text,
        firstName: _firstName.text,
        dateOfBirth: selectedDate != null
            ? DateFormat("yyyy-MM-dd").format(selectedDate!)
            : "${DateTime.now().year}-${DateTime.now().month}${DateTime.now().day}",
        lastName: _lastName.text,
        password: _password.text);
  }

  @override
  Widget build(BuildContext context) {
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
      body: SafeArea(
        child: Padding(
          padding: EdgeInsets.only(
            top: MediaQuery.of(context).size.height * 0.0596,
            left: MediaQuery.of(context).size.width * 0.0205,
            right: MediaQuery.of(context).size.width * 0.0205,
          ),
          child: SingleChildScrollView(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.center,
              children: [
                Container(
                  alignment: context.locale.languageCode == "ar"
                      ? Alignment.centerRight
                      : Alignment.centerLeft,
                  child: IconButton(
                    icon: Icon(
                      Icons.arrow_back,
                      size: MediaQuery.of(context).size.width * 0.0846,
                      color: Colors.amber.shade700,
                    ),
                    onPressed: () {
                      Navigator.pushReplacement(
                          context,
                          MaterialPageRoute(
                              builder: ((context) => NearToYou())));
                    },
                  ),
                ),
                SizedBox(
                  height: MediaQuery.of(context).size.height * 0.0450,
                ),
                Container(
                  padding: EdgeInsets.only(
                    bottom: MediaQuery.of(context).size.height * 0.006,
                    left: MediaQuery.of(context).size.width * 0.0513,
                  ),
                  alignment: context.locale.languageCode == "ar"
                      ? Alignment.topRight
                      : Alignment.topLeft,
                  child: Text(
                    "Register",
                    style: TextStyle(
                        fontSize: MediaQuery.of(context).size.width * 0.0821,
                        fontWeight: FontWeight.w700,
                        color: Theme.of(context).colorScheme.onBackground),
                  ).tr(),
                ),
                Container(
                  padding: EdgeInsets.only(
                    bottom: MediaQuery.of(context).size.height * 0.0485,
                    left: MediaQuery.of(context).size.width * 0.0513,
                  ),
                  alignment: context.locale.languageCode == "ar"
                      ? Alignment.topRight
                      : Alignment.topLeft,
                  child: Text(
                    "Create an account here",
                    style: TextStyle(
                      fontSize: MediaQuery.of(context).size.width * 0.0385,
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
                      Padding(
                        padding: const EdgeInsets.symmetric(horizontal: 12),
                        child: Row(
                          children: [
                            Expanded(
                                child: Container(
                              margin:
                                  EdgeInsets.only(right: 15, top: 2, bottom: 2),
                              padding: EdgeInsets.only(right: 6),
                              child: Icon(
                                Icons.person_outline,
                                size: 24,
                                color: Color(0xFF34485d),
                              ),
                            )),
                            Expanded(
                              flex: 4,
                              child: AuthNameField(
                                  hint: "First name".tr(),
                                  controller: _firstName,
                                  obsecure: false),
                            ),
                            Expanded(child: SizedBox()),
                            Expanded(
                              flex: 4,
                              child: AuthNameField(
                                  hint: "Last name".tr(),
                                  controller: _lastName,
                                  obsecure: false),
                            ),
                          ],
                        ),
                      ),
                      Padding(
                        padding: const EdgeInsets.symmetric(
                            horizontal: 12.0, vertical: 10),
                        child: Row(
                          crossAxisAlignment: CrossAxisAlignment.center,
                          mainAxisAlignment: MainAxisAlignment.center,
                          children: [
                            Expanded(
                              flex: 3,
                              child: Container(
                                padding:
                                    const EdgeInsets.symmetric(horizontal: 8),
                                margin: const EdgeInsets.all(5),
                                alignment: Alignment.centerLeft,
                                child: Text(
                                  selectedDate == null
                                      ? "--/--/----"
                                      : DateFormat("dd/MM/yyyy")
                                          .format(selectedDate!),
                                  style: const TextStyle(
                                      color: Colors.grey,
                                      fontWeight: FontWeight.w500,
                                      fontSize: 20),
                                ).tr(),
                              ),
                            ),
                            Expanded(child: SizedBox()),
                            Expanded(
                              flex: 3,
                              child: ElevatedButton(
                                  style: ButtonStyle(
                                      backgroundColor: WidgetStateProperty.all(
                                          Colors.white)),
                                  onPressed: () async {
                                    showDatePicker(
                                            context: context,
                                            initialDate: DateTime.now(),
                                            firstDate: DateTime(1920),
                                            lastDate: DateTime(3000))
                                        .then((value) {
                                      setState(() {
                                        if (value != null) selectedDate = value;
                                      });
                                    });
                                  },
                                  child: const Text("date of birth").tr()),
                            ),
                          ],
                        ),
                      ),
                      AuthTextField(
                        hint: "Phone number".tr(),
                        icon: Icons.phone_iphone_outlined,
                        controller: _phoneNumber,
                        obsecure: false,
                        validator: validatePhoneNumber,
                      ),
                      Row(
                        children: [],
                      ),
                      AuthTextField(
                        validator: validatePassword,
                        hint: "Password".tr(),
                        icon: Icons.lock_outline,
                        controller: _password,
                        obsecure: true,
                      ),
                      AuthTextField(
                        validator: validateConfirmPassword,
                        hint: "Confirm your password".tr(),
                        icon: Icons.lock_outline,
                        controller: _confirmPassword,
                        obsecure: true,
                      ),
                      SizedBox(
                        height: MediaQuery.of(context).size.height * 0.0593,
                      ),
                      AuthButton(
                        onPressed: () {
                          if (_formKey.currentState != null) if (_formKey
                                  .currentState!
                                  .validate() &&
                              selectedDate != null) {
                            register();
                          } else if (selectedDate == null) {
                            showSnackbar(
                                context, "birth date must be selected");
                          }
                        },
                        text: "Register".tr(),
                      )
                    ],
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
