import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/material.dart';

class RoutePlaceholder extends StatelessWidget {
  const RoutePlaceholder({required this.titleKey, super.key});

  final String titleKey;

  @override
  Widget build(BuildContext context) =>
      Scaffold(appBar: AppBar(title: Text(titleKey.tr())));
}
