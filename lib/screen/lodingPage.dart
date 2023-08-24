import 'dart:async';

import 'package:dog_datting_client/dao/AccountDao.dart';
import 'package:dog_datting_client/repo/AccountRepo.dart';
import 'package:dog_datting_client/screen/ScreenPage.dart';
import 'package:dog_datting_client/screen/loginPage.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:lottie/lottie.dart';
import 'package:rxdart/rxdart.dart';
import 'package:get_it/get_it.dart';

class LoadingPage extends StatefulWidget {
  const LoadingPage({super.key});

  @override
  State<LoadingPage> createState() => _LoadingPageState();
}

class _LoadingPageState extends State<LoadingPage> {
  final BehaviorSubject<bool> _animationEnded = BehaviorSubject.seeded(false);

  final _accountRepo = GetIt.I.get<AccountRepo>();

  @override
  void initState() {
    super.initState();
    Timer(const Duration(milliseconds: 500), () async {
      _animationEnded.add(true);
      var isLogin = await _accountRepo.isLogin();
      if (mounted) {
        Navigator.pushAndRemoveUntil(context, MaterialPageRoute(builder: (c) {
          return isLogin ? const ScreenPage() : const LoginPage();
        }), (route) => false);
      }
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Center(
        child: Lottie.asset('assets/wellcom.json',
            width: MediaQuery.of(context).size.width / 2,
            height: MediaQuery.of(context).size.height / 2,
            repeat: false),
      ),
    );
  }
}
