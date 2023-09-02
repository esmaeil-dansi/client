import 'package:dog_datting_client/db/Chat.dart';
import 'package:dog_datting_client/repo/AccountRepo.dart';
import 'package:dog_datting_client/screen/ChatPage.dart';
import 'package:dog_datting_client/screen/ChatsPage.dart';
import 'package:dog_datting_client/screen/CircleAvatar.dart';
import 'package:dog_datting_client/screen/CircleAvatr.dart';
import 'package:dog_datting_client/screen/DoctorPage.dart';
import 'package:dog_datting_client/screen/HomePage.dart';
import 'package:dog_datting_client/screen/MyPostPage.dart';
import 'package:dog_datting_client/screen/SettingPage.dart';
import 'package:dog_datting_client/screen/ShopPage.dart';
import 'package:dog_datting_client/utils/locationUtils.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:rxdart/rxdart.dart';
import 'package:get_it/get_it.dart';

class ScreenPage extends StatefulWidget {
  const ScreenPage({super.key});

  @override
  State<ScreenPage> createState() => _HomePageState();
}

class _HomePageState extends State<ScreenPage> {
  final BehaviorSubject<int> _currentIndex = BehaviorSubject.seeded(0);
  final List<Widget> _pages = <Widget>[];
  final _accountRepo = GetIt.I.get<AccountRepo>();

  @override
  void initState() {
    _pages.add(const HomePage());
    // _pages.add(const ShopPage());
    _pages.add(const DoctorPage());
    _pages.add(const SettingPage());
    super.initState();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        backgroundColor: Colors.indigoAccent,
        leading: GestureDetector(
          child: Padding(
            padding: EdgeInsets.all(8.0),
            child: Avatar(GetIt.I.get<AccountRepo>().currentUserId),
          ),
          // onTap: () => Navigator.push(
          //     context, MaterialPageRoute(builder: (c) => const SettingPage())),
        ),
        actions: [
          FutureBuilder<bool>(
              future: GetIt.I.get<LocationUtils>().shareLocation(),
              builder: (context, snapshot) {
                return IconButton(
                    onPressed: () {},
                    icon: Icon(
                      CupertinoIcons.location_solid,
                      color: (snapshot.hasData && (snapshot.data ?? false))
                          ? Colors.limeAccent
                          : Colors.white30,
                    ));
              }),
          IconButton(
              onPressed: () {
                Navigator.push(context,
                    MaterialPageRoute(builder: (c) => const ChatsPage()));
              },
              icon: const Icon(
                CupertinoIcons.chat_bubble_2_fill,
                color: Colors.amberAccent,
              )),
        ],
      ),
      body: StreamBuilder<int>(
        initialData: 0,
        stream: _currentIndex.stream,
        builder: (c, s) => _pages[s.data ?? 0],
      ),
      bottomNavigationBar: BottomAppBar(
        shape: const CircularNotchedRectangle(),
        notchMargin: 5.0,
        clipBehavior: Clip.antiAlias,
        child: Container(
          decoration: BoxDecoration(
            color: Colors.blue,
            border: Border(
              top: BorderSide(
                color: Colors.blue,
                width: 0.5,
              ),
            ),
          ),
          child: StreamBuilder<int>(
              initialData: _currentIndex.value,
              stream: _currentIndex.stream,
              builder: (context, snapshot) {
                return BottomNavigationBar(
                    currentIndex: snapshot.data!,
                    unselectedItemColor: Colors.blueGrey,
                    // backgroundColor: Colors.blue,
                    // selectedItemColor: Colors.blue,
                    onTap: _currentIndex.add,
                    items: [
                      BottomNavigationBarItem(
                          icon: Icon(Icons.home), label: 'Home'),
                      // BottomNavigationBarItem(
                      //     icon: Icon(
                      //         IconData(0xe59c, fontFamily: 'MaterialIcons')),
                      //     label: 'Shop'),
                      BottomNavigationBarItem(
                          icon: Icon(
                              IconData(0xf0597, fontFamily: 'MaterialIcons')),
                          label: 'Doctor'),
                      BottomNavigationBarItem(
                          icon: Avatar(_accountRepo.currentUserId,r: 25,),
                          label: 'MyPost')
                    ]);
              }),
        ),
      ),
    );
  }
}
