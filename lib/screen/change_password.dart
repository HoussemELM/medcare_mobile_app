import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/material.dart';
import 'package:medcare_noobiezz/services/update_password_service.dart';

class ChangePassword extends StatefulWidget {
  @override
  _ChangePasswordState createState() => _ChangePasswordState();
}

class _ChangePasswordState extends State<ChangePassword> {
  final _formKey = GlobalKey<FormState>();
  final TextEditingController _currentPasswordController =
      TextEditingController();
  final TextEditingController _newPasswordController = TextEditingController();
  final TextEditingController _confirmNewPasswordController =
      TextEditingController();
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

    if (value != _newPasswordController.text) {
      return 'Passwords do not match';
    }
    return null;
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text('Update Your Password').tr(),
      ),
      body: Center(
        child: SingleChildScrollView(
          padding: EdgeInsets.all(16.0),
          child: Form(
            key: _formKey,
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.stretch,
              children: <Widget>[
                _buildPasswordField(
                  controller: _currentPasswordController,
                  labelText: 'Current Password'.tr(),
                ),
                SizedBox(height: 16.0),
                _buildPasswordField(
                    controller: _newPasswordController,
                    labelText: 'New Password'.tr(),
                    validator: validatePassword),
                SizedBox(height: 16.0),
                _buildPasswordField(
                    controller: _confirmNewPasswordController,
                    labelText: 'Confirm New Password'.tr(),
                    validator: validateConfirmPassword),
                SizedBox(height: 32.0),
                ElevatedButton(
                  onPressed: _updatePassword,
                  child: Text('Update Password').tr(),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }

  Widget _buildPasswordField(
      {required TextEditingController controller,
      required String labelText,
      String? Function(String?)? validator}) {
    return TextFormField(
      controller: controller,
      decoration: InputDecoration(
        border: OutlineInputBorder(),
        labelText: labelText,
      ),
      obscureText: true,
      validator: validator,
    );
  }

  void _updatePassword() {
    if (_formKey.currentState!.validate()) {
      final updatePasswordService = UpdatePasswordService.instance;
      updatePasswordService.updatePassword(_currentPasswordController.text,
          _newPasswordController.text, context);
    }
  }

  @override
  void dispose() {
    _currentPasswordController.dispose();
    _newPasswordController.dispose();
    _confirmNewPasswordController.dispose();
    super.dispose();
  }
}
