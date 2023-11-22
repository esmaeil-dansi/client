import 'package:dog_datting_client/repo/AccountRepo.dart';
import 'package:dog_datting_client/screen/ScreenPage.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:get_it/get_it.dart';
import 'package:get/get.dart';

import 'package:flutter_login/flutter_login.dart';

class LoginPage extends StatefulWidget {
  const LoginPage({super.key});

  @override
  State<LoginPage> createState() => _LoginPageState();
}

class _LoginPageState extends State<LoginPage> {
  final _accountRepo = GetIt.I.get<AccountRepo>();
  String _username = "";
  String _name = "";

  final _termOfService = TermOfService(
    id: "1",
    mandatory: true,
    validationErrorMessage: "please accept my privacy",
    text: "accept  my privacy",
    linkUrl: "https://google.com",
    initialValue: false,
  );

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Center(
        child: Container(
          decoration: BoxDecoration(borderRadius: BorderRadius.circular(10)),
          child: FlutterLogin(
              scrollable: false,
              termsOfService: [_termOfService],
              userType: LoginUserType.email,
              navigateBackAfterRecovery: true,
              additionalSignupFields: [
                UserFormField(
                    keyName: "name",
                    defaultValue: "",
                    icon: const Icon(Icons.person),
                    userType: LoginUserType.name,
                    fieldValidator: (_) {
                      if (_ == null || _.isEmpty) {
                        return "select_a_name".tr;
                      }
                      _name = _;
                      return null;
                    },
                    displayName: "name".tr),
                UserFormField(
                    keyName: "username".tr,
                    defaultValue: "",
                    userType: LoginUserType.name,
                    fieldValidator: (_) {
                      if (_ == null || _.isEmpty) {
                        return null;
                      }

                      _username = _;
                      return null;
                    },
                    displayName: "username".tr),
              ],
              title: 'dog date',
              // logo: ClipRRect( child: AssetImage(
              //   'assets/login_image.jpg',
              // )),
              theme: LoginTheme(
                pageColorDark: Colors.green,
              ),
              onLogin: (_) async {
                try {
                  var res = await _accountRepo.loginByEmail(
                      email: _.name, password: _.password);
                  if (res.$1) {
                    Get.offAll(const ScreenPage());
                  } else {
                    return res.$2;
                  }
                } catch (_) {
                  return "!!!";
                }
              },
              onConfirmSignup: (_, __) async {
                var res =
                    await _accountRepo.sendVerificationCode(code: int.parse(_));
                if (res) {
                  Get.offAll(const ScreenPage());
                } else {
                  return "error";
                }
              },
              onConfirmRecover: (_, __) async {
                if (!await _accountRepo.recovery(
                    email: __.name,
                    password: __.password,
                    code: int.parse(_))) {
                  return "error";
                }
              },
              onResendCode: (_) async {
                var res = await _accountRepo.singingByEmail(
                    email: _.name!,
                    password: _.password!,
                    username: _username,
                    name: _name);
                if (res) {
                  return "";
                } else {
                  return "Error";
                }
              },
              onSignup: (_) async {
                if (_termOfService.checked) {
                  var res = await _accountRepo.singingByEmail(
                      email: _.name!,
                      password: _.password!,
                      username: _username,
                      name: _name);
                  if (res) {
                    return "";
                  } else {
                    return "Error";
                  }
                } else {
                  _termOfService.printError();
                }
              },
              onSubmitAnimationCompleted: () {},
              onRecoverPassword: (_) async {
                if (!await _accountRepo.sendRecoveryEmail(email: _)) {
                  return "error";
                }
              }),
        ),
      ),
    );
  }
}
