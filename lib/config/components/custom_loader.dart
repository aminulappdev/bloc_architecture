import 'dart:io';

import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';

class CustomLoader extends StatefulWidget {
  final double radius;
  const CustomLoader({super.key, this.radius = 20});

  @override
  State<CustomLoader> createState() => _CustomLoaderState();
}

class _CustomLoaderState extends State<CustomLoader> {
  @override
  Widget build(BuildContext context) {
    return SizedBox(
      height: widget.radius,
      width: widget.radius,
      child: Platform.isAndroid
          ? const CircularProgressIndicator(color: Colors.blue)
          : const CupertinoActivityIndicator(color: Colors.blue),
    );
  }
}
