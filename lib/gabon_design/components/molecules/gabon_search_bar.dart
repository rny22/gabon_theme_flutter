import 'package:flutter/material.dart';

class GabonSearchBar extends StatelessWidget {
  final ValueChanged<String>? onChanged;

  const GabonSearchBar({
    super.key,
    this.onChanged,
  });

  @override
  Widget build(BuildContext context) {
    return TextField(
      onChanged: onChanged,
      decoration: const InputDecoration(
        hintText: "Rechercher...",
        prefixIcon: Icon(Icons.search),
      ),
    );
  }
}