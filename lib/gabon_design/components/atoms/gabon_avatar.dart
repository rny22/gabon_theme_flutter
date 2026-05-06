import 'package:flutter/material.dart';

class GabonAvatar extends StatelessWidget {
  final String? image;
  final String initials;
  final double size;

  const GabonAvatar({
    super.key,
    this.image,
    required this.initials,
    this.size = 40,
  });

  @override
  Widget build(BuildContext context) {
    if (image != null) {
      return CircleAvatar(
        radius: size / 2,
        backgroundImage: NetworkImage(image!),
      );
    }

    return CircleAvatar(
      radius: size / 2,
      child: Text(initials),
    );
  }
}