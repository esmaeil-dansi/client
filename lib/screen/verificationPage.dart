import 'package:dog_datting_client/repo/AccountRepo.dart';
import 'package:flutter/material.dart';
import 'package:get_it/get_it.dart';
import 'package:flutter_verification_code/flutter_verification_code.dart';

class VerificationPage extends StatelessWidget {
  VerificationPage({super.key});

  var _accountRepo = GetIt.I.get<AccountRepo>();

  @override
  Widget build(BuildContext context) {
    return Scaffold(
        floatingActionButton: TextButton(
          onPressed: () {},
          child: Text("next"),
        ),
        body: Center(
          child: Column(
            mainAxisAlignment: MainAxisAlignment.spaceEvenly,
            crossAxisAlignment: CrossAxisAlignment.center,
            children: [
              Text("we send verification code to  your email..........."),
              VerificationCode(
                textStyle: TextStyle(fontSize: 20.0, color: Colors.red[900]),
                keyboardType: TextInputType.number,
                underlineColor: Colors.amber,
                // If this is null it will use primaryColor: Colors.red from Theme
                length: 5,

                cursorColor: Colors.blue,
                // If this is null it will default to the ambient
                // clearAll is NOT required, you can delete it
                // takes any widget, so you can implement your design
                clearAll: Padding(
                  padding: const EdgeInsets.all(8.0),
                  child: Text(
                    'clear all',
                    style: TextStyle(
                        fontSize: 14.0,
                        decoration: TextDecoration.underline,
                        color: Colors.blue[700]),
                  ),
                ),
                onCompleted: (String value) async {
                  await _sendVerificationCode(value,context);
                },
                onEditing: (bool value) {
                  // setState(() {
                  //   _onEditing = value;
                  // });
                  // if (!_onEditing) FocusScope.of(context).unfocus();
                },
              ),
            ],
          ),
        ));
  }

  Future<void> _sendVerificationCode(String value, BuildContext context) async {
      var res = await _accountRepo.sendVerificationCode(
        code: int.parse(value));
    if (res) {
      Navigator.push(context, MaterialPageRoute(builder: (c) {
        return VerificationPage();
      }));
    }
  }
}
