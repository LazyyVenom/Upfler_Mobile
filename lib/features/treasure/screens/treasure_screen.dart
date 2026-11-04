import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:font_awesome_flutter/font_awesome_flutter.dart';
import 'package:upfler_mobile/features/gamification/providers/xp_providers.dart';
import 'package:upfler_mobile/features/gamification/widgets/recent_rewards_widget.dart';
import 'package:upfler_mobile/features/treasure/models/chest_tier.dart';
import 'package:upfler_mobile/features/treasure/providers/treasure_provider.dart';
import 'package:upfler_mobile/features/treasure/widgets/card_album_view.dart';
import 'package:upfler_mobile/features/treasure/widgets/chest_open_sheet.dart';
import 'package:upfler_mobile/features/treasure/widgets/chest_view.dart';
import 'package:upfler_mobile/features/treasure/widgets/treasure_info_panels.dart';
import 'package:upfler_mobile/shared/theme/ui.dart';
import 'package:upfler_mobile/shared/widgets/ui_button.dart';
import 'package:upfler_mobile/shared/widgets/ui_page_header.dart';
import 'package:upfler_mobile/shared/widgets/ui_sheet.dart';
import 'package:upfler_mobile/shared/widgets/ui_tabs.dart';
import 'package:upfler_mobile/shared/widgets/ui_text.dart';
import 'package:upfler_mobile/shared/widgets/ui_toast.dart';

class TreasureScreen extends ConsumerStatefulWidget {
  const TreasureScreen({super.key});

  @override
  ConsumerState<TreasureScreen> createState() => _TreasureScreenState();
}

class _TreasureScreenState extends ConsumerState<TreasureScreen> {
  int _tab = 0;
  bool _sheetOpen = false;

  @override
  void initState() {
    super.initState();
    WidgetsBinding.instance.addPostFrameCallback((_) {
      if (mounted) {
        _load();
      }
    });
  }

  Future<void> _refresh() async {
    ref.invalidate(rewardHistoryProvider);
    await _load();
  }

  Future<void> _load() async {
    final notifier = ref.read(treasureProvider.notifier);
    await Future.wait([notifier.fetchTreasure(), notifier.fetchCatalog()]);
    if (mounted) {
      await notifier.fetchHistory();
    }
  }

  Future<void> _claimDaily() async {
    final tier = await ref.read(treasureProvider.notifier).claimDaily();
    if (!mounted || tier == null) {
      return;
    }
    UiToast.of(context).push(
      text: '${tier.chestName} claimed',
      icon: const FaIcon(FontAwesomeIcons.gift, size: UiIconSize.sm),
    );
  }

  void _openChest(ChestTier tier) {
    setState(() => _sheetOpen = true);
    showUiSheet<void>(
      context,
      title: tier.chestName,
      builder: (_) => ChestOpenSheet(tier: tier),
    ).whenComplete(() {
      if (mounted) {
        setState(() => _sheetOpen = false);
      }
    });
  }

  @override
  Widget build(BuildContext context) {
    final ui = context.ui;
    final treasure = ref.watch(treasureProvider);
    final busy = treasure.loading || treasure.claiming;

    return Scaffold(
      backgroundColor: ui.base,
      body: SafeArea(
        child: RefreshIndicator(
          color: ui.accent,
          onRefresh: _refresh,
          child: ListView(
            keyboardDismissBehavior: ScrollViewKeyboardDismissBehavior.onDrag,
            physics: const AlwaysScrollableScrollPhysics(),
            padding: const EdgeInsets.fromLTRB(
              UiSpace.s4,
              UiSpace.s4,
              UiSpace.s4,
              UiSpace.s8,
            ),
            children: [
              UiPageHeader(
                title: 'Treasures',
                actions: [
                  UiButton(
                    label: 'Daily Chest',
                    variant: UiButtonVariant.outline,
                    size: UiButtonSize.sm,
                    leftIcon: const FaIcon(
                      FontAwesomeIcons.gift,
                      size: UiIconSize.sm,
                    ),
                    onPressed: treasure.canClaimDaily && !busy
                        ? _claimDaily
                        : null,
                  ),
                ],
              ),
              const SizedBox(height: UiSpace.s5),
              if (treasure.error != null && !_sheetOpen) ...[
                Row(
                  children: [
                    Expanded(
                      child: UiText(
                        treasure.error!,
                        size: UiTextSize.xs,
                        color: ui.danger,
                      ),
                    ),
                    UiButton(
                      label: 'Retry',
                      variant: UiButtonVariant.ghost,
                      size: UiButtonSize.xs,
                      onPressed: treasure.loading ? null : _load,
                    ),
                  ],
                ),
                const SizedBox(height: UiSpace.s3),
              ],
              UiTabs(
                tabs: const [
                  UiTab(label: 'Open Chests'),
                  UiTab(label: 'Card Album'),
                ],
                selectedIndex: _tab,
                onChanged: (index) => setState(() => _tab = index),
                variant: UiTabsVariant.segmented,
                compact: true,
              ),
              const SizedBox(height: UiSpace.s5),
              if (_tab == 0)
                _ChestsTab(
                  onOpen: _openChest,
                  onViewAlbum: () => setState(() => _tab = 1),
                )
              else
                const CardAlbumView(),
              const SizedBox(height: UiSpace.s6),
              const RecentRewardsWidget(),
              const SizedBox(height: UiSpace.s6),
              const TreasureInfoPanels(),
            ],
          ),
        ),
      ),
    );
  }
}

class _ChestsTab extends ConsumerWidget {
  const _ChestsTab({required this.onOpen, required this.onViewAlbum});

  final ValueChanged<ChestTier> onOpen;
  final VoidCallback onViewAlbum;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final ui = context.ui;
    final treasure = ref.watch(treasureProvider);
    final requiredCounts = treasure.cards.map((c) => c.requiredCount).toSet();
    final requiredCount = requiredCounts.length == 1
        ? requiredCounts.first
        : null;

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      spacing: UiSpace.s5,
      children: [
        Column(
          spacing: UiSpace.s4,
          children: [
            for (final tier in ChestTier.values)
              _ChestTile(
                tier: tier,
                count: treasure.chestCount(tier),
                cardCount: treasure.chestCardCounts[tier],
                onTap: () => onOpen(tier),
              ),
          ],
        ),
        Container(
          padding: const EdgeInsets.all(UiSpace.s4),
          decoration: BoxDecoration(
            color: ui.surfaceRaised,
            borderRadius: UiRadius.brXl,
            border: Border.all(color: ui.border),
          ),
          child: Row(
            children: [
              Expanded(
                child: requiredCount == null
                    ? const SizedBox.shrink()
                    : Row(
                        children: [
                          FaIcon(
                            FontAwesomeIcons.lightbulb,
                            size: UiIconSize.sm,
                            color: ui.accent,
                          ),
                          const SizedBox(width: UiSpace.s2),
                          Expanded(
                            child: Text.rich(
                              TextSpan(
                                children: [
                                  TextSpan(
                                    text: 'Tip: ',
                                    style: context.text(
                                      UiTextSize.xs,
                                      weight: UiWeight.bold,
                                      color: ui.textMuted,
                                    ),
                                  ),
                                  TextSpan(
                                    text: 'Collect ',
                                    style: context.text(
                                      UiTextSize.xs,
                                      color: ui.textMuted,
                                    ),
                                  ),
                                  TextSpan(
                                    text: '$requiredCount cards',
                                    style: context.text(
                                      UiTextSize.xs,
                                      weight: UiWeight.bold,
                                      color: ui.textMuted,
                                    ),
                                  ),
                                  TextSpan(
                                    text: ' of any skin or pet to unlock it permanently.',
                                    style: context.text(
                                      UiTextSize.xs,
                                      color: ui.textMuted,
                                    ),
                                  ),
                                ],
                              ),
                            ),
                          ),
                        ],
                      ),
              ),
              UiButton(
                label: 'View Card Album →',
                variant: UiButtonVariant.ghost,
                size: UiButtonSize.xs,
                weight: UiWeight.bold,
                foregroundColor: ui.accent,
                onPressed: onViewAlbum,
              ),
            ],
          ),
        ),
      ],
    );
  }
}

class _ChestTile extends StatelessWidget {
  const _ChestTile({
    required this.tier,
    required this.count,
    required this.cardCount,
    required this.onTap,
  });

  final ChestTier tier;
  final int count;
  final int? cardCount;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    final ui = context.ui;
    return GestureDetector(
      onTap: onTap,
      child: Container(
        padding: const EdgeInsets.all(UiSpace.s5),
        decoration: BoxDecoration(
          color: ui.surface,
          borderRadius: UiRadius.brXl2,
          border: Border.all(color: ui.border),
          boxShadow: UiShadow.xs2,
        ),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            Row(
              children: [
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      UiText(
                        tier.chestName,
                        size: UiTextSize.sm,
                        weight: UiWeight.bold,
                        color: ui.textHeading,
                        maxLines: 1,
                      ),
                      if (cardCount != null)
                        UiText(
                          '$cardCount cards',
                          size: UiTextSize.s11,
                          color: ui.textMuted,
                        ),
                    ],
                  ),
                ),
                Container(
                  padding: const EdgeInsets.symmetric(
                    horizontal: UiSpace.s2_5,
                    vertical: UiSpace.s0_5,
                  ),
                  decoration: BoxDecoration(
                    color: count > 0 ? ui.surfaceRaised : ui.surfaceInset,
                    borderRadius: UiRadius.brLg,
                    border: Border.all(color: ui.border),
                  ),
                  child: UiText(
                    'x$count',
                    size: UiTextSize.xs,
                    weight: UiWeight.bold,
                    color: count > 0 ? ui.text : ui.textMuted,
                  ),
                ),
              ],
            ),
            Padding(
              padding: const EdgeInsets.symmetric(vertical: UiSpace.s8),
              child: Center(child: ChestView(tier: tier, size: 128)),
            ),
          ],
        ),
      ),
    );
  }
}
