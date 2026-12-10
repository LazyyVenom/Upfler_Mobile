import 'package:flutter/material.dart';

Color? parseAvatarHex(String value) {
  final hex = value.trim().toLowerCase();
  if (!hex.startsWith('#')) return null;
  final digits = hex.substring(1);
  final expanded = switch (digits.length) {
    3 => digits.split('').map((c) => '$c$c').join(),
    6 => digits,
    _ => null,
  };
  if (expanded == null) return null;
  final parsed = int.tryParse(expanded, radix: 16);
  if (parsed == null) return null;
  return Color.fromARGB(
    255,
    (parsed >> 16) & 0xFF,
    (parsed >> 8) & 0xFF,
    parsed & 0xFF,
  );
}

String avatarHex(Color color) {
  if (color.a == 0) return 'transparent';
  return '#${(color.toARGB32() & 0xFFFFFF).toRadixString(16).padLeft(6, '0')}';
}
