import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';

Widget deleteHeath(Function onTap) {
  return GestureDetector(
    onTap: () => onTap(),
    child: const Icon(
      CupertinoIcons.delete,
      color: Colors.red,
    ),
  );
}
