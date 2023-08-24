import 'package:flutter/material.dart';

class CircleAvatarWidget extends StatelessWidget {
  const CircleAvatarWidget({super.key});

  @override
  Widget build(BuildContext context) {
    return CircleAvatar(
      maxRadius: 20,
      backgroundImage: Image.network(
              "https://idehalmag.com/wp-content/uploads/2023/02/All-about-Tiger.jpg")
          .image,
    );
  }
}
