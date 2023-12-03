import 'package:dog_datting_client/db/Post.dart';
import 'package:dog_datting_client/repo/account_repo.dart';
import 'package:dog_datting_client/repo/post_repo.dart';
import 'package:dog_datting_client/screen/post/post_ui.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:get_it/get_it.dart';

class MyPostPage extends StatelessWidget {
  MyPostPage({super.key});

  final _postRepo = GetIt.I.get<PostRepo>();
  final _accountRepo = GetIt.I.get<AccountRepo>();

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text("my_posts".tr),
      ),
      body: Center(
        child: Column(
          children: [
            Expanded(
              child: StreamBuilder<List<Post>>(
                  stream: _postRepo.watchMyPosts(_accountRepo.currentUserId),
                  builder: (c, ps) {
                    if (ps.hasData && ps.data != null) {
                      return ListView.builder(
                          itemCount: ps.data!.length,
                          itemBuilder: (c, i) => PostUi(
                                post: ps.data![i],
                                showFavorite: false,
                                showDelete: true,
                              ));
                    }
                    return const SizedBox(
                      width: 40,
                      height: 10,
                      child: Center(
                        child: CircularProgressIndicator(
                          color: Colors.green,
                        ),
                      ),
                    );
                  }),
            )
          ],
        ),
      ),
    );
  }
}
