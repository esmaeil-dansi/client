import 'package:dog_datting_client/repo/AccountRepo.dart';
import 'package:dog_datting_client/screen/HomePage.dart';
import 'package:dog_datting_client/screen/ScreenPage.dart';
import 'package:dog_datting_client/screen/verificationPage.dart';
import 'package:flutter/material.dart';
import 'package:get_it/get_it.dart';

// ignore: depend_on_referenced_packages
import 'package:flutter_login/flutter_login.dart';

class LoginPage extends StatefulWidget {
  const LoginPage({super.key});

  @override
  State<LoginPage> createState() => _LoginPageState();
}

class _LoginPageState extends State<LoginPage> {
  final _accountRepo = GetIt.I.get<AccountRepo>();

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Padding(
        padding: const EdgeInsets.all(10),
        child: Container(
          decoration: BoxDecoration(borderRadius: BorderRadius.circular(10)),
          child: Column(
            children: [
              Expanded(
                child: FlutterLogin(
                    userType: LoginUserType.email,
                    title: '',
                    // logo: ClipRRect( child: AssetImage(
                    //   'assets/login_image.jpg',
                    // )),
                    theme: LoginTheme(pageColorDark: Colors.green),
                    onLogin: (_) async {
                      var res = await _accountRepo.loginByEmail(
                          email: _.name, password: _.password);
                      if (res.$1) {
                        Navigator.push(context, MaterialPageRoute(builder: (c) {
                          return ScreenPage();
                        }));
                      } else {
                        return res.$2;
                      }
                    },
                    onConfirmSignup: (_, __) async {
                      var res = await _accountRepo.sendVerificationCode(
                          code: int.parse(_));
                      if (res) {
                        Navigator.push(context, MaterialPageRoute(builder: (c) {
                          return ScreenPage();
                        }));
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
                    onResendCode: (_) {
                      print("------------");
                    },
                    onSignup: (_) async {
                      var res = await _accountRepo.singingByEmail(
                          email: _.name!, password: _.password!);
                      if (res) {
                        return "";
                      } else {
                        return "Error";
                      }
                    },
                    onSubmitAnimationCompleted: () {},
                    onRecoverPassword: (_) async {
                      if (!await _accountRepo.sendRecoveryEmail(email: _)) {
                        return "error";
                      }
                    }),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
