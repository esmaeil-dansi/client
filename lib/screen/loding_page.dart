import 'dart:async';

import 'package:dog_datting_client/repo/account_repo.dart';
import 'package:dog_datting_client/screen/screen_page.dart';
import 'package:get/get.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:lottie/lottie.dart';
import 'package:rxdart/rxdart.dart';
import 'package:get_it/get_it.dart';
import 'package:shared_preferences/shared_preferences.dart';

import 'login_page.dart';

class LoadingPage extends StatefulWidget {
  bool showLoading;

  LoadingPage({super.key, this.showLoading = true});

  @override
  State<LoadingPage> createState() => _LoadingPageState();
}

class _LoadingPageState extends State<LoadingPage> {
  final BehaviorSubject<bool> _animationEnded = BehaviorSubject.seeded(false);

  final _accountRepo = GetIt.I.get<AccountRepo>();

  void fetchTheme() async {
    var s = await SharedPreferences.getInstance();
    if (s.getBool("darkTheme") ?? false) {
      Get.changeThemeMode(ThemeMode.dark);
    } else {
      Get.changeThemeMode(ThemeMode.light);
    }
  }

  @override
  void initState() {
    fetchTheme();
    Timer(Duration(milliseconds: widget.showLoading ? 6000 : 500), () async {
      _animationEnded.add(true);
      var isLogin = await _accountRepo.isLogin();
      if (mounted) {
        Get.off(isLogin ? const ScreenPage() : const LoginPage());
      }
    });

    super.initState();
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
