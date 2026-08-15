import '../widgets/user_picker_image.dart';
import 'package:flutter/material.dart';
import 'dart:io';

class AuthForm extends StatefulWidget {
  const AuthForm(this.submitFn, this.loading, {Key key}) : super(key: key);
  final bool loading;
  final void Function(String email, String password, String username,
      bool isLogin, File image, BuildContext ctx) submitFn;

  @override
  _AuthFormState createState() => _AuthFormState();
}

class _AuthFormState extends State<AuthForm> {
  final _formKey = GlobalKey<FormState>();
  var _isLogin = true;
  String username = '';
  String useremail = '';
  String userpassword = '';
  var _userImageFile;
  void _trySubmit() {
    final isValid = _formKey.currentState.validate();
    FocusScope.of(context)
        .unfocus(); //removes user focus ie closes softkeyboard
    if (_userImageFile == null && !_isLogin) {
      ScaffoldMessenger.of(context)
          .showSnackBar(SnackBar(content: Text('Please pick a image')));
      return;
    }
    if (isValid) {
      _formKey.currentState.save();
      widget.submitFn(useremail.trim(), userpassword.trim(), username.trim(),
          _isLogin, _userImageFile, context);
    }
  }