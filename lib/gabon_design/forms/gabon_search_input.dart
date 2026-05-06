import 'package:flutter/material.dart';

import 'gabon_text_field.dart';

class GabonSearchInput extends StatelessWidget {
  final String? hintText;
  final TextEditingController? controller;
  final ValueChanged<String>? onChanged;

  const GabonSearchInput({
    super.key,
    this.hintText,
    this.controller,
    this.onChanged,
  });

  @override
  Widget build(BuildContext context) {
    return GabonTextField(
      hintText: hintText ?? 'Rechercher',
      controller: controller,
      onChanged: onChanged,
      prefixIcon: const Icon(Icons.search),
    );
  }
}