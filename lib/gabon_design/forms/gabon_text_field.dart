import 'package:flutter/material.dart';

class GabonTextField extends StatelessWidget {
  final String? hintText;
  final TextEditingController? controller;
  final Widget? prefixIcon;
  final bool obscureText;
  final int maxLines;
  final ValueChanged<String>? onChanged;

  const GabonTextField({
    super.key,
    this.hintText,
    this.controller,
    this.prefixIcon,
    this.obscureText = false,
    this.maxLines = 1,
    this.onChanged,
  });

  @override
  Widget build(BuildContext context) {
    return TextField(
      controller: controller,
      obscureText: obscureText,
      maxLines: obscureText ? 1 : maxLines,
      onChanged: onChanged,
      decoration: InputDecoration(
        hintText: hintText,
        prefixIcon: prefixIcon,
      ),
    );
  }
}