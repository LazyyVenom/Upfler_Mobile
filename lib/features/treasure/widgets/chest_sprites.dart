import 'package:flutter/material.dart';
import 'package:upfler_mobile/features/treasure/models/chest_tier.dart';

sealed class ChestPart {
  const ChestPart();
}

final class ChestRect extends ChestPart {
  const ChestRect(this.x, this.y, this.w, this.h, this.argb);

  final double x;
  final double y;
  final double w;
  final double h;
  final int argb;
}

final class ChestPolygon extends ChestPart {
  const ChestPolygon(this.points, this.argb);

  final List<Offset> points;
  final int argb;
}

final class ChestSprite {
  const ChestSprite({
    required this.shadowRx,
    required this.shadowRy,
    required this.shadowOpacity,
    required this.glowRx,
    required this.glowRy,
    required this.glowArgb,
    required this.glowOpeningOpacity,
    required this.glowOpenOpacity,
    required this.interior,
    required this.body,
    required this.lid,
  });

  final double shadowRx;
  final double shadowRy;
  final double shadowOpacity;
  final double glowRx;
  final double glowRy;
  final int glowArgb;
  final double glowOpeningOpacity;
  final double glowOpenOpacity;
  final List<ChestPart> interior;
  final List<ChestPart> body;
  final List<ChestPart> lid;
}

const chestSprites = <ChestTier, ChestSprite>{
  ChestTier.wooden: ChestSprite(
    shadowRx: 42,
    shadowRy: 7,
    shadowOpacity: 0.35,
    glowRx: 30,
    glowRy: 12,
    glowArgb: 0xFFF59E0B,
    glowOpeningOpacity: 0.1,
    glowOpenOpacity: 0.2,
    interior: [
      ChestRect(26, 46, 68, 14, 0xFF291102),
      ChestRect(28, 48, 64, 10, 0xFF1B0A01),
      ChestRect(24, 56, 72, 2, 0xFF542307),
    ],
    body: [
      ChestRect(22, 58, 76, 42, 0xFF78350F),
      ChestRect(22, 92, 76, 8, 0xFF451A03),
      ChestRect(22, 58, 6, 42, 0xFF542307),
      ChestRect(92, 58, 6, 42, 0xFF451A03),
      ChestRect(22, 74, 76, 3, 0xFF361503),
      ChestRect(28, 61, 64, 3, 0xFF92400E),
      ChestRect(28, 77, 64, 3, 0xFF92400E),
      ChestRect(34, 58, 8, 42, 0xFFD97706),
      ChestRect(36, 58, 4, 42, 0xFFFBBF24),
      ChestRect(78, 58, 8, 42, 0xFFD97706),
      ChestRect(80, 58, 4, 42, 0xFFFBBF24),
      ChestRect(36, 64, 4, 4, 0xFFFEF3C7),
      ChestRect(36, 84, 4, 4, 0xFFFEF3C7),
      ChestRect(80, 64, 4, 4, 0xFFFEF3C7),
      ChestRect(80, 84, 4, 4, 0xFFFEF3C7),
      ChestRect(52, 60, 16, 18, 0xFFB45309),
      ChestRect(54, 62, 12, 14, 0xFFF59E0B),
      ChestRect(58, 68, 4, 6, 0xFF451A03),
      ChestRect(59, 66, 2, 2, 0xFF451A03),
    ],
    lid: [
      ChestRect(18, 44, 84, 16, 0xFF92400E),
      ChestRect(20, 42, 80, 4, 0xFFB45309),
      ChestRect(26, 38, 68, 6, 0xFF78350F),
      ChestRect(30, 36, 60, 3, 0xFFA16207),
      ChestRect(34, 36, 8, 24, 0xFFD97706),
      ChestRect(36, 36, 4, 24, 0xFFFBBF24),
      ChestRect(78, 36, 8, 24, 0xFFD97706),
      ChestRect(80, 36, 4, 24, 0xFFFBBF24),
      ChestRect(36, 46, 4, 4, 0xFFFEF3C7),
      ChestRect(80, 46, 4, 4, 0xFFFEF3C7),
      ChestRect(54, 50, 12, 14, 0xFFF59E0B),
      ChestRect(56, 52, 8, 10, 0xFFFBBF24),
      ChestRect(58, 56, 4, 4, 0xFF78350F),
    ],
  ),
  ChestTier.iron: ChestSprite(
    shadowRx: 42,
    shadowRy: 7,
    shadowOpacity: 0.4,
    glowRx: 30,
    glowRy: 12,
    glowArgb: 0xFF06B6D4,
    glowOpeningOpacity: 0.1,
    glowOpenOpacity: 0.22,
    interior: [
      ChestRect(26, 46, 68, 14, 0xFF0F172A),
      ChestRect(28, 48, 64, 10, 0xFF090D16),
      ChestRect(24, 56, 72, 2, 0xFF1E293B),
    ],
    body: [
      ChestRect(22, 58, 76, 42, 0xFF334155),
      ChestRect(22, 92, 76, 8, 0xFF0F172A),
      ChestRect(22, 58, 6, 42, 0xFF1E293B),
      ChestRect(92, 58, 6, 42, 0xFF0F172A),
      ChestRect(28, 62, 64, 3, 0xFF64748B),
      ChestRect(28, 78, 64, 3, 0xFF475569),
      ChestRect(46, 72, 28, 2, 0xFF0891B2),
      ChestRect(50, 74, 20, 2, 0xFF22D3EE),
      ChestRect(54, 76, 12, 2, 0xFFCFFAFE),
      ChestRect(34, 58, 8, 42, 0xFF64748B),
      ChestRect(36, 58, 4, 42, 0xFF94A3B8),
      ChestRect(78, 58, 8, 42, 0xFF64748B),
      ChestRect(80, 58, 4, 42, 0xFF94A3B8),
      ChestRect(36, 64, 4, 4, 0xFFE2E8F0),
      ChestRect(36, 84, 4, 4, 0xFFE2E8F0),
      ChestRect(80, 64, 4, 4, 0xFFE2E8F0),
      ChestRect(80, 84, 4, 4, 0xFFE2E8F0),
      ChestRect(52, 60, 16, 18, 0xFF1E293B),
      ChestRect(54, 62, 12, 14, 0xFF0891B2),
      ChestRect(56, 64, 8, 10, 0xFF06B6D4),
      ChestRect(58, 66, 4, 6, 0xFFCFFAFE),
    ],
    lid: [
      ChestRect(18, 44, 84, 16, 0xFF475569),
      ChestRect(20, 42, 80, 4, 0xFF64748B),
      ChestRect(26, 38, 68, 6, 0xFF334155),
      ChestRect(30, 36, 60, 3, 0xFF64748B),
      ChestRect(34, 36, 8, 24, 0xFF64748B),
      ChestRect(36, 36, 4, 24, 0xFFCBD5E1),
      ChestRect(78, 36, 8, 24, 0xFF64748B),
      ChestRect(80, 36, 4, 24, 0xFFCBD5E1),
      ChestRect(36, 46, 4, 4, 0xFFF8FAFC),
      ChestRect(80, 46, 4, 4, 0xFFF8FAFC),
      ChestRect(54, 50, 12, 14, 0xFF0E7490),
      ChestRect(56, 52, 8, 10, 0xFF22D3EE),
      ChestRect(58, 54, 4, 6, 0xFFCFFAFE),
    ],
  ),
  ChestTier.gold: ChestSprite(
    shadowRx: 44,
    shadowRy: 8,
    shadowOpacity: 0.45,
    glowRx: 32,
    glowRy: 14,
    glowArgb: 0xFFEAB308,
    glowOpeningOpacity: 0.12,
    glowOpenOpacity: 0.25,
    interior: [
      ChestRect(26, 46, 68, 14, 0xFF2E1065),
      ChestRect(28, 48, 64, 10, 0xFF18042B),
      ChestRect(24, 56, 72, 2, 0xFFA16207),
    ],
    body: [
      ChestRect(22, 58, 76, 42, 0xFF4C1D95),
      ChestRect(22, 92, 76, 8, 0xFF2E1065),
      ChestRect(22, 58, 6, 42, 0xFF3B0764),
      ChestRect(92, 58, 6, 42, 0xFF2E1065),
      ChestRect(26, 60, 68, 4, 0xFFEAB308),
      ChestRect(26, 90, 68, 4, 0xFFCA8A04),
      ChestRect(26, 62, 4, 30, 0xFFEAB308),
      ChestRect(90, 62, 4, 30, 0xFFA16207),
      ChestRect(28, 66, 4, 4, 0xFFA855F7),
      ChestRect(88, 66, 4, 4, 0xFFA855F7),
      ChestRect(28, 82, 4, 4, 0xFFA855F7),
      ChestRect(88, 82, 4, 4, 0xFFA855F7),
      ChestRect(34, 58, 10, 42, 0xFFCA8A04),
      ChestRect(36, 58, 6, 42, 0xFFFDE047),
      ChestRect(76, 58, 10, 42, 0xFFCA8A04),
      ChestRect(78, 58, 6, 42, 0xFFFDE047),
      ChestRect(37, 64, 4, 4, 0xFFFFFFFF),
      ChestRect(37, 84, 4, 4, 0xFFFFFFFF),
      ChestRect(79, 64, 4, 4, 0xFFFFFFFF),
      ChestRect(79, 84, 4, 4, 0xFFFFFFFF),
      ChestRect(50, 60, 20, 20, 0xFFCA8A04),
      ChestRect(52, 62, 16, 16, 0xFFFBBF24),
      ChestPolygon([
        Offset(54, 66),
        Offset(56, 64),
        Offset(58, 66),
        Offset(60, 63),
        Offset(62, 66),
        Offset(64, 64),
        Offset(66, 66),
        Offset(66, 72),
        Offset(54, 72),
      ], 0xFFEAB308),
      ChestRect(58, 68, 4, 6, 0xFFEF4444),
      ChestRect(59, 69, 2, 2, 0xFFFFFFFF),
    ],
    lid: [
      ChestRect(16, 44, 88, 16, 0xFFEAB308),
      ChestRect(18, 42, 84, 4, 0xFFFEF08A),
      ChestRect(24, 36, 72, 8, 0xFFCA8A04),
      ChestRect(28, 32, 64, 6, 0xFFA16207),
      ChestRect(32, 30, 56, 3, 0xFFFDE047),
      ChestRect(34, 30, 10, 30, 0xFFCA8A04),
      ChestRect(36, 30, 6, 30, 0xFFFDE047),
      ChestRect(76, 30, 10, 30, 0xFFCA8A04),
      ChestRect(78, 30, 6, 30, 0xFFFDE047),
      ChestRect(52, 48, 16, 16, 0xFFCA8A04),
      ChestRect(54, 50, 12, 12, 0xFFFDE047),
      ChestPolygon([
        Offset(56, 52),
        Offset(58, 50),
        Offset(60, 52),
        Offset(62, 50),
        Offset(64, 52),
        Offset(64, 56),
        Offset(56, 56),
      ], 0xFFCA8A04),
      ChestRect(59, 54, 2, 4, 0xFFEF4444),
      ChestRect(59, 55, 1, 1, 0xFFFFFFFF),
    ],
  ),
};
