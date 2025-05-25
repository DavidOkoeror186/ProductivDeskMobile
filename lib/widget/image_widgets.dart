import 'package:flutter/material.dart';

class ImageWidgets extends StatelessWidget {
  final String asset;
  final double? width;
  final double? height;
  final BoxFit? fit;
  const ImageWidgets(
      {super.key, required this.asset, this.width, this.height, this.fit});

  @override
  Widget build(BuildContext context) {
    return Image.asset(
      asset,
      width: width,
      height: height,
      fit: fit,
    );
  }
}
