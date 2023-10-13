import 'package:dog_datting_client/dao/AccountDao.dart';
import 'package:dog_datting_client/dao/AnimalDao.dart';
import 'package:dog_datting_client/dao/ChatDao.dart';
import 'package:dog_datting_client/dao/CommentDao.dart';
import 'package:dog_datting_client/dao/DoctorDao.dart';
import 'package:dog_datting_client/dao/FileInfoDao.dart';
import 'package:dog_datting_client/dao/HeathDao.dart';
import 'package:dog_datting_client/dao/MessageDao.dart';
import 'package:dog_datting_client/dao/PlaceDao.dart';
import 'package:dog_datting_client/dao/PostDao.dart';
import 'package:dog_datting_client/dao/ShopDao.dart';
import 'package:dog_datting_client/dao/StoryDao.dart';
import 'package:dog_datting_client/dao/UserDao.dart';
import 'package:dog_datting_client/db/Account.dart';
import 'package:dog_datting_client/db/Animal.dart';
import 'package:dog_datting_client/db/AnimalSex.dart';
import 'package:dog_datting_client/db/AnimalType.dart';
import 'package:dog_datting_client/db/Chat.dart';
import 'package:dog_datting_client/db/Comment.dart';
import 'package:dog_datting_client/db/Doctor.dart';
import 'package:dog_datting_client/db/FileInfo.dart';
import 'package:dog_datting_client/db/Gallery.dart';
import 'package:dog_datting_client/db/NotificationType.dart';
import 'package:dog_datting_client/db/Notifications.dart';
import 'package:dog_datting_client/db/Interests.dart';
import 'package:dog_datting_client/db/Location.dart';
import 'package:dog_datting_client/db/Message.dart';
import 'package:dog_datting_client/db/MessageType.dart';
import 'package:dog_datting_client/db/Place.dart';
import 'package:dog_datting_client/db/Post.dart';
import 'package:dog_datting_client/db/PostType.dart';
import 'package:dog_datting_client/db/Story.dart';
import 'package:dog_datting_client/db/User.dart';
import 'package:dog_datting_client/db/heath/Diary.dart';
import 'package:dog_datting_client/db/heath/Deworming.dart';
import 'package:dog_datting_client/db/heath/DiseasePattern.dart';
import 'package:dog_datting_client/db/heath/Food.dart';
import 'package:dog_datting_client/db/heath/FoodType.dart';
import 'package:dog_datting_client/db/heath/Medication.dart';
import 'package:dog_datting_client/db/heath/PerType.dart';
import 'package:dog_datting_client/db/heath/TickProtection.dart';
import 'package:dog_datting_client/db/heath/TimeOfDay.dart' as tod;
import 'package:dog_datting_client/db/heath/Vaccinations.dart';
import 'package:dog_datting_client/db/heath/VetVisits.dart';
import 'package:dog_datting_client/db/heath/Weight.dart';
import 'package:dog_datting_client/repo/AccountRepo.dart';
import 'package:dog_datting_client/repo/I18N.dart';
import 'package:dog_datting_client/repo/PlaceRepo.dart';
import 'package:dog_datting_client/repo/UserRepo.dart';
import 'package:dog_datting_client/repo/animelRepo.dart';
import 'package:dog_datting_client/repo/fileRepo.dart';
import 'package:dog_datting_client/repo/messageRepo.dart';
import 'package:dog_datting_client/repo/postRepo.dart';
import 'package:dog_datting_client/screen/lodingPage.dart';
import 'package:dog_datting_client/services/HttpService.dart';
import 'package:dog_datting_client/services/accountService.dart';
import 'package:dog_datting_client/services/doctorService.dart';
import 'package:dog_datting_client/services/fileService.dart';
import 'package:dog_datting_client/services/firebaseService.dart';
import 'package:dog_datting_client/services/messageService.dart';
import 'package:dog_datting_client/services/notificationService.dart';
import 'package:dog_datting_client/services/placeService.dart';
import 'package:dog_datting_client/services/postService.dart';
import 'package:dog_datting_client/services/userService.dart';
import 'package:dog_datting_client/utils/firebase_option.dart';
import 'package:dog_datting_client/utils/locationUtils.dart';
import 'package:flutter/material.dart';
import 'package:get_it/get_it.dart';
import 'package:hive/hive.dart';
import 'package:get/get.dart';
import 'package:hive_flutter/adapters.dart';
import 'package:firebase_core/firebase_core.dart';
import 'dart:async';
import 'package:flex_color_scheme/flex_color_scheme.dart';
import 'package:rxdart/rxdart.dart';

void main() async {
  WidgetsFlutterBinding.ensureInitialized();
  if (GetPlatform.isAndroid) {
    await Firebase.initializeApp(
        options: DefaultFirebaseOptions.currentPlatform);
  }
  await setupDI();

  runApp(GetMaterialApp(
      debugShowMaterialGrid: false,
      theme: FlexThemeData.light(scheme: FlexScheme.green),
      // The Mandy red, dark theme.
      darkTheme: FlexThemeData.dark(scheme: FlexScheme.blumineBlue),
      // Use dark or light theme based on system setting.
      themeMode: Get.isDarkMode ? ThemeMode.dark : ThemeMode.light,
      debugShowCheckedModeBanner: false,
      home: const LoadingPage()));
}

Future<void> setupDI() async {
  await Hive.initFlutter("DogDatting/db");
  Hive.registerAdapter(AnimalAdapter());
  Hive.registerAdapter(AnimalTypeAdapter());
  Hive.registerAdapter(UserAdapter());
  Hive.registerAdapter(AccountAdapter());
  Hive.registerAdapter(FileInfoAdapter());
  Hive.registerAdapter(MessageAdapter());
  Hive.registerAdapter(MessageTypeAdapter());
  Hive.registerAdapter(PostTypeAdapter());
  Hive.registerAdapter(PostAdapter());
  Hive.registerAdapter(CommentAdapter());
  Hive.registerAdapter(ChatAdapter());
  Hive.registerAdapter(DoctorAdapter());
  Hive.registerAdapter(StoryAdapter());
  Hive.registerAdapter(LocationAdapter());
  Hive.registerAdapter(AnimalSexAdapter());
  Hive.registerAdapter(GalleryAdapter());
  Hive.registerAdapter(InterestsAdapter());
  Hive.registerAdapter(NotificationsAdapter());
  Hive.registerAdapter(NotificationTypeAdapter());
  Hive.registerAdapter(PlaceAdapter());
  Hive.registerAdapter(FoodAdapter());
  Hive.registerAdapter(FoodTypeAdapter());
  Hive.registerAdapter(DiaryAdapter());
  Hive.registerAdapter(DewormingAdapter());
  Hive.registerAdapter(DiseasePatternAdapter());
  Hive.registerAdapter(MedicationAdapter());
  Hive.registerAdapter(PerTypeAdapter());
  Hive.registerAdapter(TickProtectionAdapter());
  Hive.registerAdapter(VaccinationsAdapter());
  Hive.registerAdapter(VetVisitsAdapter());
  Hive.registerAdapter(WeightAdapter());
  Hive.registerAdapter(tod.TimeOfDayAdapter());

  GetIt.I.registerSingleton<DoctorDao>(DoctorDao());
  GetIt.I.registerSingleton<PlaceDao>(PlaceDao());
  GetIt.I.registerSingleton<StoryDao>(StoryDao());
  GetIt.I.registerSingleton<UserDao>(UserDao());
  GetIt.I.registerSingleton<ChatDao>(ChatDao());
  GetIt.I.registerSingleton<AnimalDao>(AnimalDao());
  GetIt.I.registerSingleton<MessageDao>(MessageDao());
  GetIt.I.registerSingleton<PostDao>(PostDao());
  GetIt.I.registerSingleton<AccountDao>(AccountDao());
  GetIt.I.registerSingleton<FileInfoDao>(FileInfoDao());
  GetIt.I.registerSingleton<ShopDao>(ShopDao());
  GetIt.I.registerSingleton<CommentDao>(CommentDao());
  GetIt.I.registerSingleton<HeathDao>(HeathDao());

  GetIt.I.registerSingleton<AccountService>(AccountService());
  GetIt.I.registerSingleton<AccountRepo>(AccountRepo());

  //
  GetIt.I.registerSingleton<HttpService>(HttpService());
  GetIt.I.registerSingleton<NotificationService>(NotificationService());
  GetIt.I.registerSingleton<FileService>(FileService());
  GetIt.I.registerSingleton<FileRepo>(FileRepo());
  GetIt.I.registerSingleton<UserService>(UserService());

  GetIt.I.registerSingleton<DoctorService>(DoctorService());
  GetIt.I.registerSingleton<LocationUtils>(LocationUtils());
  GetIt.I.registerSingleton<PostService>(PostService());
  GetIt.I.registerSingleton<PlaceService>(PlaceService());

  GetIt.I.registerSingleton<PostRepo>(PostRepo());
  GetIt.I.registerSingleton<PlaceRepo>(PlaceRepo());

  GetIt.I.registerSingleton<UserRepo>(UserRepo());
  GetIt.I.registerSingleton<AnimalRepo>(AnimalRepo());

  GetIt.I.registerSingleton<MessageService>(MessageService());
  GetIt.I.registerSingleton<FirebaseService>(FirebaseService());
  GetIt.I.registerSingleton<I18N>(I18N());

  GetIt.I.registerSingleton<MessageRepo>(MessageRepo());
}
