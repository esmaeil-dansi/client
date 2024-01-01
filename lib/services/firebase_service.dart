import 'dart:io';

import 'package:dog_datting_client/repo/account_repo.dart';
import 'package:dog_datting_client/services/http_service.dart';
import 'package:dog_datting_client/services/notification_service.dart';
import 'package:firebase_messaging/firebase_messaging.dart';
import 'package:get_it/get_it.dart';
import 'package:shared_preferences/shared_preferences.dart';

class FirebaseService {
  String INIT_FIREEBASE = "init_firebase";

  final _notificationService = GetIt.I.get<NotificationService>();

  Future<void> init() async {
    if(!Platform.isAndroid){
      return;
    }
    FirebaseMessaging firebaseMessaging = FirebaseMessaging.instance;
    await firebaseMessaging.requestPermission();
    SharedPreferences sharedPreferences = await SharedPreferences.getInstance();
    if (!(sharedPreferences.getBool(INIT_FIREEBASE) ?? false)) {
      var http = GetIt.I.get<HttpService>();
      var accountRepo = GetIt.I.get<AccountRepo>();
      try {
        String? token = await firebaseMessaging.getToken();
        if (token != null) {
          await http.post(
              "/setFirebaseToken/${accountRepo.currentUserId}", token);
          sharedPreferences.setBool(INIT_FIREEBASE, true);
        }
      } catch (e) {
        print(e);
      }
    }
    FirebaseMessaging.onMessage.listen((event) {
      print(event.data.toString());
      // _notificationService.showNotificationWithActions(
      //     title: "ffffffff", text: "fffffffff");
    });

    FirebaseMessaging.onBackgroundMessage(
        (message) => _firebaseMessagingBackgroundHandler(message));
  }
}

@pragma('vm:entry-point')
Future<void> _firebaseMessagingBackgroundHandler(RemoteMessage message) async {
  var _notificationService = GetIt.I.get<NotificationService>();
  _notificationService.showNotificationWithActions(
      title: "ffffffff", text: "fffffffff");
  print('Handling a background message ${message.messageId}');
}
