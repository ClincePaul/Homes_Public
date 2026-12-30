import 'package:flutter/material.dart';
import 'package:flutter/services.dart';

class DynamicIconConfig {
  final IconData? icon;
  final double? size;
  final List<TextInputFormatter>? inputFormatters;
  const DynamicIconConfig({
    this.icon,
    this.size,
    this.inputFormatters,
  });
}
