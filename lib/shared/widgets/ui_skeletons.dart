import 'package:flutter/material.dart';

import '../theme/ui.dart';
import 'ui_skeleton.dart';

class UiSkeletonList extends StatelessWidget {
  const UiSkeletonList({super.key, this.rows = 6, this.rowHeight = 64});

  final int rows;
  final double rowHeight;

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.all(UiSpace.s4),
      child: Column(
        spacing: UiSpace.s3,
        children: [
          for (var i = 0; i < rows; i++)
            UiSkeleton(height: rowHeight, radius: UiRadius.lg),
        ],
      ),
    );
  }
}

class UiSkeletonPost extends StatelessWidget {
  const UiSkeletonPost({super.key});

  @override
  Widget build(BuildContext context) {
    return const Padding(
      padding: EdgeInsets.all(UiSpace.s4),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        spacing: UiSpace.s3,
        children: [
          Row(
            spacing: UiSpace.s3,
            children: [
              UiSkeleton(
                width: UiSpace.s10,
                height: UiSpace.s10,
                radius: UiRadius.full,
              ),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  spacing: UiSpace.s1_5,
                  children: [
                    UiSkeleton(width: 120, height: 12),
                    UiSkeleton(width: 80, height: 10),
                  ],
                ),
              ),
            ],
          ),
          UiSkeleton(height: 14),
          UiSkeleton(height: 14),
          UiSkeleton(width: 200, height: 14),
        ],
      ),
    );
  }
}

class UiSkeletonRingRow extends StatelessWidget {
  const UiSkeletonRingRow({super.key});

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      height: 88,
      child: SingleChildScrollView(
        scrollDirection: Axis.horizontal,
        physics: const NeverScrollableScrollPhysics(),
        padding: const EdgeInsets.symmetric(horizontal: UiSpace.s4),
        child: Row(
          spacing: UiSpace.s3,
          children: List.generate(
            6,
            (_) => const Column(
              spacing: UiSpace.s1_5,
              children: [
                UiSkeleton(
                  width: UiSpace.s14,
                  height: UiSpace.s14,
                  radius: UiRadius.full,
                ),
                UiSkeleton(width: UiSpace.s10, height: 10),
              ],
            ),
          ),
        ),
      ),
    );
  }
}

class UiSkeletonProfileHeader extends StatelessWidget {
  const UiSkeletonProfileHeader({super.key});

  @override
  Widget build(BuildContext context) {
    return const Padding(
      padding: EdgeInsets.all(UiSpace.s4),
      child: Column(
        spacing: UiSpace.s3,
        children: [
          UiSkeleton(
            width: UiSpace.s20,
            height: UiSpace.s20,
            radius: UiRadius.full,
          ),
          UiSkeleton(width: 140, height: 16),
          UiSkeleton(width: 100, height: 12),
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceEvenly,
            children: [
              UiSkeleton(width: 64, height: 32),
              UiSkeleton(width: 64, height: 32),
              UiSkeleton(width: 64, height: 32),
            ],
          ),
        ],
      ),
    );
  }
}

class UiSkeletonGrid extends StatelessWidget {
  const UiSkeletonGrid({super.key, this.count = 9});

  final int count;

  @override
  Widget build(BuildContext context) {
    return GridView.count(
      shrinkWrap: true,
      physics: const NeverScrollableScrollPhysics(),
      crossAxisCount: 3,
      mainAxisSpacing: UiSpace.s0_5,
      crossAxisSpacing: UiSpace.s0_5,
      children: [
        for (var i = 0; i < count; i++) const UiSkeleton(radius: UiRadius.sm),
      ],
    );
  }
}

class UiSkeletonBlock extends StatelessWidget {
  const UiSkeletonBlock({super.key, this.rows = 3, this.rowHeight = 40});

  final int rows;
  final double rowHeight;

  @override
  Widget build(BuildContext context) {
    return Column(
      spacing: UiSpace.s2,
      children: [
        for (var i = 0; i < rows; i++)
          UiSkeleton(height: rowHeight, radius: UiRadius.lg),
      ],
    );
  }
}
