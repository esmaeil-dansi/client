
import 'package:flutter/material.dart';
import 'package:shimmer/shimmer.dart';

Widget buildLoader() {
  return Shimmer.fromColors(
    baseColor: Colors.blueGrey,
    highlightColor: Colors.blueGrey.shade100,
    child: Container(
      decoration: BoxDecoration(
          color: Colors.blueGrey, borderRadius: BorderRadius.circular(15)),
      width: 350.0,
      height: 200.0,
      child: const SizedBox(
        width: 350.0,
        height: 200.0,
      ),
    ),
  );
}