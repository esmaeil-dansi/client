import 'package:dog_datting_client/dao/PostDao.dart';
import 'package:dog_datting_client/db/Post.dart';
import 'package:dog_datting_client/repo/messageRepo.dart';
import 'package:dog_datting_client/repo/postRepo.dart';
import 'package:dog_datting_client/screen/NewPostPage.dart';
import 'package:dog_datting_client/screen/PostUi.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:get_it/get_it.dart';

class HomePage extends StatefulWidget {
  const HomePage({super.key});

  @override
  State<HomePage> createState() => _HomePageState();
}

class _HomePageState extends State<HomePage> {
  final _postRepo = GetIt.I.get<PostRepo>();
  final _postDao = GetIt.I.get<PostDao>();

  @override
  void initState() {
    _messageRepo.startConnection();
    _postRepo.fetchPosts();
    super.initState();
  }

  final MessageRepo _messageRepo = GetIt.I.get<MessageRepo>();

  @override
  Widget build(BuildContext context) {
    return Scaffold(
        floatingActionButtonLocation: FloatingActionButtonLocation.endFloat,
        floatingActionButton: Padding(
          padding: const EdgeInsets.all(3.0),
          child: FloatingActionButton(
              backgroundColor: Colors.green,
              child: const Icon(Icons.add),
              onPressed: () {
                _postRepo.fetchPosts();
                Navigator.push(
                  context,
                  PageRouteBuilder(
                    transitionsBuilder:
                        (context, animation, secondaryAnimation, child) {
                      return ScaleTransition(
                        alignment: Alignment.bottomCenter,
                        scale: Tween<double>(begin: 0, end: 1).animate(
                          CurvedAnimation(
                            parent: animation,
                            curve: Curves.easeInCubic,
                          ),
                        ),
                        child: child,
                      );
                    },
                    transitionDuration: const Duration(milliseconds: 300),
                    pageBuilder: (BuildContext context,
                        Animation<double> animation,
                        Animation<double> secondaryAnimation) {
                      return const NewPostPage();
                    },
                  ),
                );
              }),
        ),
        body: StreamBuilder<List<Post>>(
            stream: _postDao.watch(),
            builder: (context, snapshot) {
              if (snapshot.hasData &&
                  snapshot.data != null &&
                  snapshot.data!.isNotEmpty) {
                return Column(
                  children: [
                    Padding(
                      padding: const EdgeInsets.symmetric(horizontal: 20),
                      child: SizedBox(
                        height: 60,
                        child: Padding(
                          padding: const EdgeInsets.symmetric(vertical: 10),
                          child: TextFormField(
                            decoration: InputDecoration(
                                label: const Text("search"),
                                border: OutlineInputBorder(
                                  borderSide: const BorderSide(
                                      width: 3, color: Colors.red),
                                  //<-- SEE HERE
                                  borderRadius: BorderRadius.circular(20.0),
                                ),
                                prefixIcon: const Icon(Icons.search),
                                suffix: GestureDetector(
                                  onTap: () {
                                    // Navigator.push(context, MaterialPageRoute(builder: ));
                                  },
                                  child: const Row(
                                    mainAxisAlignment: MainAxisAlignment.end,
                                    children: [
                                      SizedBox(
                                          height: 30,
                                          child: VerticalDivider(
                                            color: Colors.blueGrey,
                                          )),
                                      Icon(
                                        CupertinoIcons.location_solid,
                                        size: 18,
                                      ),
                                      Text("2 city"),
                                    ],
                                  ),
                                )),
                          ),
                        ),
                      ),
                    ),
                    Expanded(
                      child: ListView.separated(
                        itemCount: snapshot.data!.length,
                        itemBuilder: (c, index) => PostUi(
                          post: snapshot.data![index],
                          showSendMessage: true,
                        ),
                        separatorBuilder: (BuildContext context, int index) {
                          return Divider(height: 2,);
                        },
                      ),
                    ),
                  ],
                );
              }
              return const Center(child: CircularProgressIndicator());
            }));
  }
}
