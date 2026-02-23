import 'package:flutter/material.dart';

class ImagePreview extends StatelessWidget {
  final String imagePath;

  ImagePreview({required this.imagePath});

  @override
  Widget build(BuildContext context) {
    return Image.asset(imagePath, height: 200, fit: BoxFit.cover);
  }
}