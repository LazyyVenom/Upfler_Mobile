import 'package:flutter/material.dart';
import 'package:font_awesome_flutter/font_awesome_flutter.dart';
import 'package:upfler_mobile/core/models/publishing_type.dart';
import 'package:upfler_mobile/shared/widgets/ui_widgets.dart';

const List<String> uiKitSections = [
  'Theme',
  'Typography',
  'Colors',
  'Spacing',
  'Radius',
  'Shadow',
  'Buttons',
  'Follow button',
  'Switch',
  'Checkbox',
  'Chip',
  'Segmented toggle',
  'Visibility toggle',
  'Underline tabs',
  'Tabs',
  'Badges',
  'Cards',
  'Section card',
  'Caption section',
  'Stat tile',
  'Empty state',
  'List and menu rows',
  'Divider',
  'Spinner',
  'Progress',
  'Inputs',
  'Search',
  'Dropdown',
  'Overlays',
  'Page header',
  'Skeletons',
  'Native kit',
  'Pressable',
];

final List<(String, Color Function(UiColors))> _colorTokens = [
  ('base', (c) => c.base),
  ('surface', (c) => c.surface),
  ('surfaceRaised', (c) => c.surfaceRaised),
  ('surfaceOverlay', (c) => c.surfaceOverlay),
  ('surfaceInset', (c) => c.surfaceInset),
  ('bold', (c) => c.bold),
  ('hover', (c) => c.hover),
  ('active', (c) => c.active),
  ('text', (c) => c.text),
  ('textHeading', (c) => c.textHeading),
  ('textSecondary', (c) => c.textSecondary),
  ('textMuted', (c) => c.textMuted),
  ('textFaded', (c) => c.textFaded),
  ('textInverse', (c) => c.textInverse),
  ('textLink', (c) => c.textLink),
  ('border', (c) => c.border),
  ('borderSubtle', (c) => c.borderSubtle),
  ('borderBold', (c) => c.borderBold),
  ('accent', (c) => c.accent),
  ('accentContrast', (c) => c.accentContrast),
  ('accentHover', (c) => c.accentHover),
  ('accentMuted', (c) => c.accentMuted),
  ('success', (c) => c.success),
  ('warning', (c) => c.warning),
  ('danger', (c) => c.danger),
  ('dangerContrast', (c) => c.dangerContrast),
  ('info', (c) => c.info),
  ('scrim', (c) => c.scrim),
  ('seriesIndigo', (c) => c.seriesIndigo),
  ('seriesIndigoText', (c) => c.seriesIndigoText),
  ('seriesEmerald', (c) => c.seriesEmerald),
  ('seriesEmeraldText', (c) => c.seriesEmeraldText),
  ('seriesAmber', (c) => c.seriesAmber),
  ('seriesAmberText', (c) => c.seriesAmberText),
  ('seriesCyan', (c) => c.seriesCyan),
  ('seriesCyanText', (c) => c.seriesCyanText),
  ('seriesRose', (c) => c.seriesRose),
  ('seriesRoseText', (c) => c.seriesRoseText),
  ('seriesViolet', (c) => c.seriesViolet),
  ('seriesVioletText', (c) => c.seriesVioletText),
  ('seriesTeal', (c) => c.seriesTeal),
  ('seriesTealText', (c) => c.seriesTealText),
  ('seriesCoral', (c) => c.seriesCoral),
  ('seriesCoralText', (c) => c.seriesCoralText),
];

const List<(String, double)> _spaceTokens = [
  ('s0_5', UiSpace.s0_5),
  ('s1', UiSpace.s1),
  ('s1_5', UiSpace.s1_5),
  ('s2', UiSpace.s2),
  ('s2_5', UiSpace.s2_5),
  ('s3', UiSpace.s3),
  ('s3_5', UiSpace.s3_5),
  ('s4', UiSpace.s4),
  ('s5', UiSpace.s5),
  ('s6', UiSpace.s6),
  ('s8', UiSpace.s8),
  ('s10', UiSpace.s10),
  ('s12', UiSpace.s12),
];

const List<(String, double)> _radiusTokens = [
  ('sm', UiRadius.sm),
  ('base', UiRadius.base),
  ('md', UiRadius.md),
  ('lg', UiRadius.lg),
  ('xl', UiRadius.xl),
  ('xl2', UiRadius.xl2),
  ('xl3', UiRadius.xl3),
  ('full', UiRadius.full),
];

const List<(String, List<BoxShadow>)> _shadowTokens = [
  ('xs2', UiShadow.xs2),
  ('xs', UiShadow.xs),
  ('sm', UiShadow.sm),
  ('md', UiShadow.md),
  ('xl', UiShadow.xl),
];

class UiKitScreen extends StatefulWidget {
  const UiKitScreen({super.key});

  @override
  State<UiKitScreen> createState() => _UiKitScreenState();
}

class _UiKitScreenState extends State<UiKitScreen> {
  final TextEditingController _inputController = TextEditingController();
  bool _switchOn = true;
  bool _checkboxOn = false;
  bool _chipOn = true;
  bool _following = false;
  String _segment = 'week';
  String _underline = 'overview';
  PublishingType _visibility = PublishingType.public;
  int _segmentedTab = 0;
  int _pillTab = 0;
  int _underlineTab = 0;
  String? _dropdown;
  String _query = '';

  @override
  void dispose() {
    _inputController.dispose();
    super.dispose();
  }

  Future<void> _toggleFollow() async {
    await Future<void>.delayed(const Duration(milliseconds: 400));
    if (mounted) {
      setState(() => _following = !_following);
    }
  }

  @override
  Widget build(BuildContext context) {
    final ui = context.ui;
    return Scaffold(
      backgroundColor: ui.base,
      body: SafeArea(
        child: ListView(
          padding: const EdgeInsets.all(UiSpace.s4),
          children: [
            const UiPageHeader(
              title: 'UI Kit',
              subtitle: 'Debug only. Every shared component and token.',
            ),
            const SizedBox(height: UiSpace.s8),
            _section('Theme', [
              const Row(
                children: [
                  Expanded(child: UiAccentPicker()),
                  UiThemeToggle(),
                ],
              ),
              _caption(context, 'Accent and theme apply to the whole app.'),
            ]),
            _section('Typography', [
              for (final size in UiTextSize.values)
                Row(
                  children: [
                    SizedBox(
                      width: 72,
                      child: _caption(
                        context,
                        '${size.name} ${size.fontSize.toInt()}px',
                      ),
                    ),
                    Expanded(
                      child: UiText(
                        'Upfler habits',
                        size: size,
                        maxLines: 1,
                        overflow: TextOverflow.ellipsis,
                      ),
                    ),
                  ],
                ),
              for (final weight in UiWeight.values)
                UiText('Weight ${weight.name}', weight: weight),
              const UiText(
                'Tracking and leading',
                size: UiTextSize.sm,
                tracking: UiTracking.wide,
                leading: UiLeading.relaxed,
                tabular: true,
              ),
            ]),
            _section('Colors', [
              Wrap(
                spacing: UiSpace.s3,
                runSpacing: UiSpace.s3,
                children: [
                  for (final token in _colorTokens)
                    SizedBox(
                      width: 96,
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        spacing: UiSpace.s1,
                        children: [
                          Container(
                            height: 40,
                            decoration: BoxDecoration(
                              color: token.$2(ui),
                              borderRadius: UiRadius.brMd,
                              border: Border.all(
                                color: ui.border,
                                width: UiBorder.width,
                              ),
                            ),
                          ),
                          UiText(
                            token.$1,
                            size: UiTextSize.s10,
                            color: ui.textMuted,
                            maxLines: 1,
                            overflow: TextOverflow.ellipsis,
                          ),
                        ],
                      ),
                    ),
                ],
              ),
            ]),
            _section('Spacing', [
              for (final token in _spaceTokens)
                Row(
                  children: [
                    SizedBox(
                      width: 72,
                      child: _caption(context, '${token.$1} ${token.$2}px'),
                    ),
                    SizedBox(
                      width: token.$2,
                      height: UiSpace.s3,
                      child: ColoredBox(color: ui.accent),
                    ),
                  ],
                ),
            ]),
            _section('Radius', [
              Wrap(
                spacing: UiSpace.s3,
                runSpacing: UiSpace.s3,
                children: [
                  for (final token in _radiusTokens)
                    Column(
                      spacing: UiSpace.s1,
                      children: [
                        Container(
                          width: 56,
                          height: 56,
                          decoration: BoxDecoration(
                            color: ui.surfaceRaised,
                            border: Border.all(
                              color: ui.borderBold,
                              width: UiBorder.width,
                            ),
                            borderRadius: BorderRadius.circular(token.$2),
                          ),
                        ),
                        _caption(context, token.$1),
                      ],
                    ),
                ],
              ),
            ]),
            _section('Shadow', [
              Wrap(
                spacing: UiSpace.s4,
                runSpacing: UiSpace.s4,
                children: [
                  for (final token in _shadowTokens)
                    Column(
                      spacing: UiSpace.s2,
                      children: [
                        Container(
                          width: 80,
                          height: 56,
                          decoration: BoxDecoration(
                            color: ui.surface,
                            borderRadius: UiRadius.brXl,
                            boxShadow: token.$2,
                          ),
                        ),
                        _caption(context, token.$1),
                      ],
                    ),
                ],
              ),
            ]),
            _section('Buttons', [
              for (final variant in UiButtonVariant.values)
                Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  spacing: UiSpace.s2,
                  children: [
                    _caption(context, variant.name),
                    Wrap(
                      spacing: UiSpace.s2,
                      runSpacing: UiSpace.s2,
                      crossAxisAlignment: WrapCrossAlignment.center,
                      children: [
                        for (final size in UiButtonSize.values)
                          UiButton(
                            label: size.name,
                            variant: variant,
                            size: size,
                            onPressed: () {},
                          ),
                        UiButton(label: 'disabled', variant: variant),
                        UiButton(
                          label: 'loading',
                          variant: variant,
                          loading: true,
                          onPressed: () {},
                        ),
                        UiButton(
                          label: 'active',
                          variant: variant,
                          active: true,
                          onPressed: () {},
                        ),
                        UiButton(
                          label: 'icon',
                          variant: variant,
                          leftIcon: _icon(context, FontAwesomeIcons.plus),
                          onPressed: () {},
                        ),
                        UiButton(
                          label: 'trailing',
                          variant: variant,
                          rightIcon: _icon(
                            context,
                            FontAwesomeIcons.arrowRight,
                          ),
                          onPressed: () {},
                        ),
                        UiButton(
                          iconOnly: true,
                          semanticLabel: 'Add',
                          variant: variant,
                          leftIcon: _icon(context, FontAwesomeIcons.plus),
                          onPressed: () {},
                        ),
                        UiIconButton(
                          icon: _icon(context, FontAwesomeIcons.xmark),
                          semanticLabel: 'Close',
                          variant: variant,
                          onPressed: () {},
                        ),
                        UiIconButton(
                          icon: _icon(context, FontAwesomeIcons.xmark),
                          semanticLabel: 'Loading close',
                          variant: variant,
                          loading: true,
                        ),
                      ],
                    ),
                  ],
                ),
              UiButton(label: 'Full width', fullWidth: true, onPressed: () {}),
              _caption(context, 'pill'),
              Wrap(
                spacing: UiSpace.s2,
                runSpacing: UiSpace.s2,
                crossAxisAlignment: WrapCrossAlignment.center,
                children: [
                  UiButton(
                    label: 'Start',
                    shape: UiButtonShape.pill,
                    variant: UiButtonVariant.accent,
                    minWidth: 170,
                    leftIcon: _icon(context, FontAwesomeIcons.play),
                    onPressed: () {},
                  ),
                  UiButton(
                    label: 'Pause',
                    shape: UiButtonShape.pill,
                    variant: UiButtonVariant.outline,
                    minWidth: 170,
                    leftIcon: _icon(context, FontAwesomeIcons.pause),
                    onPressed: () {},
                  ),
                  UiButton(
                    label: 'Start Break',
                    shape: UiButtonShape.pill,
                    variant: UiButtonVariant.success,
                    onPressed: () {},
                  ),
                ],
              ),
              _caption(context, 'sizes to content in a wrap'),
              Wrap(
                spacing: UiSpace.s2,
                runSpacing: UiSpace.s2,
                children: [
                  UiButton(label: 'Content sized', onPressed: () {}),
                  UiButton(
                    label: 'Content sized',
                    variant: UiButtonVariant.outline,
                    onPressed: () {},
                  ),
                ],
              ),
              UiButton(
                label: 'Tinted active',
                variant: UiButtonVariant.outline,
                tint: ui.success,
                onPressed: () {},
              ),
            ]),
            _section('Follow button', [
              Wrap(
                spacing: UiSpace.s3,
                runSpacing: UiSpace.s3,
                crossAxisAlignment: WrapCrossAlignment.center,
                children: [
                  for (final size in UiFollowButtonSize.values)
                    UiFollowButton(
                      isFollowing: _following,
                      size: size,
                      onToggle: _toggleFollow,
                    ),
                  UiFollowButton(
                    isFollowing: false,
                    followsYou: true,
                    onToggle: _toggleFollow,
                  ),
                  const UiFollowButton(isFollowing: false),
                ],
              ),
            ]),
            _section('Switch', [
              Row(
                spacing: UiSpace.s4,
                children: [
                  UiSwitch(
                    value: _switchOn,
                    onChanged: (value) => setState(() => _switchOn = value),
                    semanticLabel: 'Notifications',
                  ),
                  UiSwitch(
                    value: _switchOn,
                    size: UiSwitchSize.sm,
                    onChanged: (value) => setState(() => _switchOn = value),
                    semanticLabel: 'Small notifications',
                  ),
                  const UiSwitch(value: true),
                ],
              ),
            ]),
            _section('Checkbox', [
              Row(
                spacing: UiSpace.s4,
                children: [
                  for (final size in UiCheckboxSize.values)
                    UiCheckbox(
                      value: _checkboxOn,
                      size: size,
                      semanticLabel: 'Done ${size.name}',
                      onChanged: (value) => setState(() => _checkboxOn = value),
                    ),
                  const UiCheckbox(value: true),
                  const UiCheckbox(
                    value: true,
                    readOnly: true,
                    semanticLabel: 'Read-only done',
                  ),
                ],
              ),
            ]),
            _section('Chip', [
              Wrap(
                spacing: UiSpace.s2,
                runSpacing: UiSpace.s2,
                children: [
                  UiChip(
                    label: 'Selected',
                    selected: _chipOn,
                    onTap: () => setState(() => _chipOn = !_chipOn),
                  ),
                  UiChip(
                    label: 'With icon',
                    leadingIcon: _icon(context, FontAwesomeIcons.tag),
                    onTap: () {},
                  ),
                  const UiChip(label: 'Disabled', disabled: true),
                  UiChip(
                    label: 'Rounded',
                    shape: UiChipShape.rounded,
                    onTap: () {},
                  ),
                  UiChip(label: 'Removable', onRemove: () {}),
                ],
              ),
            ]),
            _section('Segmented toggle', [
              UiSegmentedToggle<String>(
                activeValue: _segment,
                onChanged: (value) => setState(() => _segment = value),
                options: const [
                  UiSegmentedOption(value: 'day', label: 'Day'),
                  UiSegmentedOption(value: 'week', label: 'Week'),
                  UiSegmentedOption(value: 'month', label: 'Month'),
                ],
              ),
              UiSegmentedToggle<String>(
                size: UiSegmentedSize.sm,
                activeValue: _segment,
                onChanged: (value) => setState(() => _segment = value),
                options: const [
                  UiSegmentedOption(value: 'day', label: 'Day'),
                  UiSegmentedOption(value: 'week', label: 'Week'),
                ],
              ),
            ]),
            _section('Visibility toggle', [
              UiVisibilityToggle(
                value: _visibility,
                onChanged: (value) => setState(() => _visibility = value),
              ),
            ]),
            _section('Underline tabs', [
              UiUnderlineTabs<String>(
                activeValue: _underline,
                onChanged: (value) => setState(() => _underline = value),
                tabs: const [
                  UiUnderlineTab(value: 'overview', label: 'Overview'),
                  UiUnderlineTab(value: 'history', label: 'History', count: 4),
                  UiUnderlineTab(value: 'notes', label: 'Notes', count: 12),
                ],
              ),
              UiUnderlineTabs<String>(
                size: UiUnderlineTabsSize.sm,
                activeValue: _underline,
                onChanged: (value) => setState(() => _underline = value),
                tabs: const [
                  UiUnderlineTab(value: 'overview', label: 'Overview'),
                  UiUnderlineTab(value: 'history', label: 'History', count: 4),
                ],
              ),
            ]),
            _section('Tabs', [
              for (final variant in UiTabsVariant.values) ...[
                _caption(context, variant.name),
                UiTabs(
                  variant: variant,
                  selectedIndex: switch (variant) {
                    UiTabsVariant.segmented => _segmentedTab,
                    UiTabsVariant.pill => _pillTab,
                    UiTabsVariant.underline => _underlineTab,
                  },
                  onChanged: (index) => setState(() {
                    switch (variant) {
                      case UiTabsVariant.segmented:
                        _segmentedTab = index;
                      case UiTabsVariant.pill:
                        _pillTab = index;
                      case UiTabsVariant.underline:
                        _underlineTab = index;
                    }
                  }),
                  tabs: [
                    UiTab(
                      label: 'Active',
                      icon: _icon(context, FontAwesomeIcons.bolt),
                      count: 3,
                    ),
                    const UiTab(label: 'Archived'),
                    UiTab(
                      label: 'Trash',
                      icon: _icon(context, FontAwesomeIcons.trash),
                    ),
                  ],
                ),
                UiTabs(
                  variant: variant,
                  compact: true,
                  selectedIndex: 0,
                  onChanged: (_) {},
                  tabs: const [
                    UiTab(label: 'Compact'),
                    UiTab(label: 'Second', count: 2),
                  ],
                ),
              ],
              const Row(
                spacing: UiSpace.s2,
                children: [
                  UiTabCount(count: 5, active: true),
                  UiTabCount(count: 12),
                ],
              ),
            ]),
            _section('Status pills', [
              const Wrap(
                spacing: UiSpace.s2,
                runSpacing: UiSpace.s2,
                children: [
                  UiBadge(
                    label: 'Active',
                    variant: UiBadgeVariant.success,
                    pill: true,
                  ),
                  UiBadge(
                    label: 'Paused',
                    variant: UiBadgeVariant.warning,
                    pill: true,
                  ),
                  UiBadge(
                    label: 'Missed',
                    variant: UiBadgeVariant.danger,
                    pill: true,
                  ),
                  UiBadge(label: '0123456789', tabular: true),
                ],
              ),
            ]),
            _section('Badges', [
              for (final variant in UiBadgeVariant.values)
                Wrap(
                  spacing: UiSpace.s2,
                  runSpacing: UiSpace.s2,
                  crossAxisAlignment: WrapCrossAlignment.center,
                  children: [
                    for (final size in UiBadgeSize.values)
                      UiBadge(
                        label: '${variant.name} ${size.name}',
                        variant: variant,
                        size: size,
                      ),
                    UiBadge(label: 'pill', variant: variant, pill: true),
                    UiBadge(
                      label: 'icon',
                      variant: variant,
                      icon: _icon(
                        context,
                        FontAwesomeIcons.star,
                        size: UiIconSize.xs,
                      ),
                    ),
                  ],
                ),
              for (final type in PublishingType.values)
                Row(
                  spacing: UiSpace.s2,
                  children: [
                    SizedBox(width: 72, child: _caption(context, type.name)),
                    UiPublishingBadge(type: type),
                    UiPublishingBadge(type: type, muted: true),
                  ],
                ),
              const UiPublishingBadge(type: null),
              Wrap(
                spacing: UiSpace.s3,
                runSpacing: UiSpace.s2,
                crossAxisAlignment: WrapCrossAlignment.center,
                children: [
                  for (final size in UiStreakBadgeSize.values)
                    UiStreakBadge(streak: 7, size: size),
                  const UiStreakBadge(
                    streak: 3,
                    variant: UiStreakBadgeVariant.pill,
                    suffix: 'days',
                  ),
                  const UiStreakBadge(streak: 0, showZero: true),
                  const UiStreakBadge(streak: 2, period: UiStreakPeriod.weekly),
                  const UiStreakBadge(
                    streak: 1,
                    period: UiStreakPeriod.monthly,
                  ),
                ],
              ),
            ]),
            _section('Cards', [
              for (final variant in UiCardVariant.values)
                UiCard(
                  variant: variant,
                  onTap: () {},
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      UiText(variant.name, weight: UiWeight.semibold),
                      _caption(context, 'Tap for pressed state'),
                    ],
                  ),
                ),
              for (final size in UiCardSize.values)
                UiCard(size: size, child: UiText('Card size ${size.name}')),
            ]),
            _section('Section card', [
              UiSectionCard(
                heading: 'Recent activity',
                icon: FontAwesomeIcons.clockRotateLeft,
                count: '3',
                actions: [
                  UiButton(
                    label: 'View all',
                    variant: UiButtonVariant.ghost,
                    size: UiButtonSize.xs,
                    onPressed: () {},
                  ),
                ],
                child: const UiText('Section card body'),
              ),
              const UiSectionCard(
                tone: UiSectionTone.danger,
                heading: 'Danger Zone',
                icon: FontAwesomeIcons.triangleExclamation,
                child: UiText('Danger section body'),
              ),
            ]),
            _section('Caption section', [
              UiSectionCard.caption(
                heading: 'Panel heading',
                children: const [
                  UiText('First panel row'),
                  UiText('Second panel row'),
                ],
              ),
            ]),
            _section('Stat tile', [
              Wrap(
                spacing: UiSpace.s3,
                runSpacing: UiSpace.s3,
                children: [
                  for (final tone in UiStatTileTone.values)
                    SizedBox(
                      width: 170,
                      child: UiStatTile(
                        label: tone.name,
                        value: '1,240',
                        subLabel: 'Last 7 days',
                        icon: FontAwesomeIcons.chartLine,
                        tone: tone,
                      ),
                    ),
                  SizedBox(
                    width: 170,
                    child: UiStatTile(
                      label: 'Centered',
                      value: '42',
                      icon: FontAwesomeIcons.fire,
                      iconBox: true,
                      iconColor: ui.warning,
                      align: UiStatTileAlign.center,
                      valueColor: ui.accent,
                    ),
                  ),
                  SizedBox(
                    width: 170,
                    child: UiStatTile(
                      label: 'Icon above',
                      value: '42',
                      subLabel: 'Sub label',
                      icon: FontAwesomeIcons.heart,
                      iconColor: ui.danger,
                      layout: UiStatTileLayout.iconAbove,
                      align: UiStatTileAlign.center,
                      subLabelSize: UiTextSize.xs,
                    ),
                  ),
                ],
              ),
            ]),
            _section('Empty state', [
              UiEmptyState(
                message: 'Nothing here yet',
                detail: 'Add your first habit to see it here.',
                icon: FontAwesomeIcons.inbox,
                actionLabel: 'Add habit',
                onAction: () {},
              ),
              UiEmptyState(
                message: 'Nothing posted yet',
                detail: 'Share your first update.',
                icon: FontAwesomeIcons.compass,
                actionLabel: 'Share update',
                actionIcon: FontAwesomeIcons.plus,
                onAction: () {},
                variant: UiEmptyStateVariant.hero,
              ),
              const UiEmptyState(
                message: 'No results',
                variant: UiEmptyStateVariant.compact,
              ),
            ]),
            _section('List and menu rows', [
              for (final variant in UiCardVariant.values)
                for (final size in UiCardSize.values)
                  UiListRow(
                    title: '${variant.name} ${size.name}',
                    subtitle: 'Subtitle text',
                    variant: variant,
                    size: size,
                    leading: _icon(context, FontAwesomeIcons.circleCheck),
                    trailing: _icon(context, FontAwesomeIcons.chevronRight),
                    onTap: () {},
                  ),
              UiListRow(
                title: 'Destructive row',
                destructive: true,
                leading: _icon(context, FontAwesomeIcons.trash),
                onTap: () {},
              ),
              UiMenuRow(
                label: 'Menu row',
                icon: _icon(context, FontAwesomeIcons.pen),
                onTap: () {},
              ),
              UiMenuRow(
                label: 'Destructive menu row',
                icon: _icon(context, FontAwesomeIcons.trash),
                destructive: true,
                onTap: () {},
              ),
              const UiMenuRow(label: 'Disabled menu row'),
            ]),
            _section('Divider', [
              const UiDivider(),
              const UiDivider(inset: true),
              const SizedBox(
                height: 24,
                child: Row(
                  children: [
                    UiDivider(axis: UiDividerAxis.vertical),
                    SizedBox(width: UiSpace.s3),
                    UiDivider(axis: UiDividerAxis.vertical, inset: true),
                  ],
                ),
              ),
            ]),
            _section('Spinner', [
              Row(
                spacing: UiSpace.s4,
                children: [
                  for (final size in UiSpinnerSize.values)
                    UiSpinner(size: size),
                  UiSpinner(color: ui.textMuted),
                ],
              ),
            ]),
            _section('Progress', [
              for (final size in UiProgressCapsuleSize.values)
                UiProgressCapsule(value: 40, size: size),
              const UiProgressCapsule(value: 100),
              const UiProgressCapsule(value: 4, max: 10),
              UiProgressCapsule(
                value: 60,
                size: UiProgressCapsuleSize.md,
                color: ui.seriesEmerald,
              ),
              const UiProgressCapsule(
                value: 60,
                size: UiProgressCapsuleSize.lg,
                bordered: true,
              ),
              Row(
                spacing: UiSpace.s3,
                children: [
                  UiProgressRing(value: 25, color: ui.accent),
                  UiProgressRing(
                    value: 75,
                    size: 48,
                    stroke: UiBorder.thick,
                    color: ui.success,
                    child: const UiText('75%', size: UiTextSize.xs),
                  ),
                ],
              ),
            ]),
            _section('Inputs', [
              UiInput(
                controller: _inputController,
                label: 'Email',
                hint: 'you@example.com',
                prefix: _icon(context, FontAwesomeIcons.envelope),
              ),
              const UiInput(label: 'Small', size: UiInputSize.sm),
              const UiInput(label: 'Error', errorText: 'Enter a valid email'),
              const UiInput(label: 'Disabled', enabled: false),
              UiInput(
                label: 'Password',
                obscure: true,
                suffix: _icon(context, FontAwesomeIcons.eye),
              ),
              const UiInput(label: 'Multi line', maxLines: 3),
            ]),
            _section('Search', [
              UiSearchInput(
                placeholder: 'Search habits...',
                debounce: const Duration(milliseconds: 300),
                onChanged: (value) => setState(() => _query = value),
              ),
              UiSearchInput(size: UiInputSize.sm, onChanged: (_) {}),
              const UiSearchInput(enabled: false),
              _caption(context, _query.isEmpty ? 'No query' : 'Query: $_query'),
            ]),
            _section('Dropdown', [
              UiDropdown<String>(
                options: const [
                  UiDropdownOption(value: 'daily', label: 'Daily'),
                  UiDropdownOption(value: 'weekly', label: 'Weekly'),
                  UiDropdownOption(
                    value: 'monthly',
                    label: 'Monthly',
                    disabled: true,
                  ),
                ],
                value: _dropdown,
                onChanged: (value) => setState(() => _dropdown = value),
              ),
              UiDropdown<String>(
                options: const [
                  UiDropdownOption(value: 'a', label: 'Compact option'),
                ],
                value: 'a',
                compact: true,
                onChanged: (_) {},
              ),
              const UiDropdown<String>(
                options: [],
                value: null,
                onChanged: null,
              ),
            ]),
            _section('Overlays', [
              Wrap(
                spacing: UiSpace.s2,
                runSpacing: UiSpace.s2,
                children: [
                  UiButton(
                    label: 'Open sheet',
                    variant: UiButtonVariant.outline,
                    onPressed: () => showUiSheet<void>(
                      context,
                      title: 'Sheet title',
                      builder: (sheetContext) => UiText(
                        'Sheet body',
                        color: sheetContext.ui.textMuted,
                      ),
                    ),
                  ),
                  UiButton(
                    label: 'Untitled sheet',
                    variant: UiButtonVariant.outline,
                    onPressed: () => showUiSheet<void>(
                      context,
                      showCloseButton: false,
                      builder: (sheetContext) => UiText(
                        'Sheet without a header',
                        color: sheetContext.ui.textMuted,
                      ),
                    ),
                  ),
                  UiButton(
                    label: 'Full height sheet',
                    variant: UiButtonVariant.outline,
                    onPressed: () => showUiSheet<void>(
                      context,
                      title: 'Full height',
                      fullHeight: true,
                      builder: (sheetContext) =>
                          const UiText('Full height body'),
                    ),
                  ),
                  UiButton(
                    label: 'Open confirm',
                    variant: UiButtonVariant.outline,
                    onPressed: () => showUiConfirm(
                      context,
                      title: 'Delete habit?',
                      message: 'This cannot be undone.',
                      confirmLabel: 'Delete',
                      destructive: true,
                    ),
                  ),
                  Builder(
                    builder: (menuContext) => UiButton(
                      label: 'Open menu',
                      variant: UiButtonVariant.outline,
                      onPressed: () => showUiMenu(
                        menuContext,
                        items: [
                          UiMenuItem(
                            label: 'Edit',
                            icon: _icon(context, FontAwesomeIcons.pen),
                            onSelected: () {},
                          ),
                          const UiMenuItem(label: 'Disabled', disabled: true),
                          UiMenuItem(
                            label: 'Delete',
                            icon: _icon(context, FontAwesomeIcons.trash),
                            destructive: true,
                            onSelected: () {},
                          ),
                        ],
                      ),
                    ),
                  ),
                  UiButton(
                    label: 'Show toast',
                    variant: UiButtonVariant.outline,
                    onPressed: () => UiToast.of(context).push(
                      text: 'Saved to your habits',
                      tone: UiToastTone.success,
                    ),
                  ),
                  UiButton(
                    label: 'Undo toast',
                    variant: UiButtonVariant.outline,
                    onPressed: () => UiToast.of(context).push(
                      text: 'Task deleted',
                      actionLabel: 'Undo',
                      onAction: () {},
                      duration: const Duration(seconds: 4),
                    ),
                  ),
                  UiButton(
                    label: 'Error toast',
                    variant: UiButtonVariant.outline,
                    onPressed: () => UiToast.of(context).push(
                      text: 'Could not save changes',
                      tone: UiToastTone.error,
                    ),
                  ),
                  Builder(
                    builder: (burstContext) => UiButton(
                      label: 'Reward burst',
                      variant: UiButtonVariant.outline,
                      onPressed: () => UiRewardBurst.show(
                        burstContext,
                        items: const [
                          UiRewardBurstItem(
                            icon: FontAwesomeIcons.bolt,
                            label: '+20 XP',
                          ),
                          UiRewardBurstItem(
                            icon: FontAwesomeIcons.coins,
                            label: '+2',
                          ),
                        ],
                      ),
                    ),
                  ),
                  Builder(
                    builder: (burstContext) => UiButton(
                      label: 'Level up burst',
                      variant: UiButtonVariant.outline,
                      onPressed: () => UiRewardBurst.show(
                        burstContext,
                        emphasized: true,
                        items: const [
                          UiRewardBurstItem(
                            icon: FontAwesomeIcons.trophy,
                            label: 'Level 5',
                          ),
                        ],
                      ),
                    ),
                  ),
                ],
              ),
            ]),
            _section('Page header', [
              const UiPageHeader(title: 'Plain header'),
              UiPageHeader(
                title: 'Header with badge',
                subtitle: 'Subtitle line',
                badge: const UiBadge(
                  label: 'Beta',
                  variant: UiBadgeVariant.accent,
                ),
                actions: [
                  UiIconButton(
                    icon: _icon(context, FontAwesomeIcons.plus),
                    semanticLabel: 'Add',
                    variant: UiButtonVariant.ghost,
                    onPressed: () {},
                  ),
                ],
              ),
            ]),
            _section('Skeletons', [
              const Row(
                spacing: UiSpace.s2,
                children: [
                  UiSkeleton(width: 120, height: 16),
                  UiSkeleton(width: 40, height: 40, radius: UiRadius.full),
                ],
              ),
            ]),
            _section('Native kit', [
              const SizedBox(
                height: 100,
                child: UiAppBar(title: 'Title', large: true),
              ),
              Row(
                children: [
                  UiIconAction(
                    icon: FontAwesomeIcons.bell,
                    onTap: () {},
                    badgeCount: 2,
                    semanticLabel: 'Notifications',
                  ),
                  UiIconAction(
                    icon: FontAwesomeIcons.bookmark,
                    onTap: () {},
                    semanticLabel: 'Saved',
                  ),
                ],
              ),
              Row(
                spacing: UiSpace.s2,
                children: [
                  UiHabitRing(
                    icon: FontAwesomeIcons.bookOpen,
                    label: 'Read',
                    progress: 0.4,
                    done: false,
                    onTap: () {},
                  ),
                  UiHabitRing(
                    icon: FontAwesomeIcons.dumbbell,
                    label: 'Workout',
                    progress: 1,
                    done: true,
                    onTap: () {},
                  ),
                ],
              ),
              UiSwipeRow(
                onComplete: () {},
                onDelete: () {},
                child: ColoredBox(
                  color: ui.surface,
                  child: const SizedBox(
                    height: UiSpace.s12,
                    child: Center(child: UiText('Swipe me')),
                  ),
                ),
              ),
              UiSettingsGroup(
                label: 'Account',
                items: [
                  UiSettingsItem(
                    icon: FontAwesomeIcons.user,
                    title: 'Profile',
                    trailing: 'On',
                    onTap: () {},
                  ),
                  UiSettingsItem(
                    icon: FontAwesomeIcons.rightFromBracket,
                    title: 'Log out',
                    destructive: true,
                    onTap: () {},
                  ),
                ],
              ),
              const UiSkeletonList(rows: 2),
              const UiSkeletonPost(),
              const UiSkeletonRingRow(),
              const UiSkeletonProfileHeader(),
              const UiSkeletonGrid(count: 3),
            ]),
            _section('Pressable', [
              UiPressable(
                onTap: () {},
                builder: (context, pressed) => DecoratedBox(
                  decoration: BoxDecoration(
                    color: pressed ? ui.hover : ui.surface,
                    borderRadius: UiRadius.brXl,
                    border: Border.all(color: ui.border, width: UiBorder.width),
                  ),
                  child: Padding(
                    padding: const EdgeInsets.all(UiSpace.s3),
                    child: UiText(pressed ? 'Pressed' : 'Press and hold'),
                  ),
                ),
              ),
            ]),
          ],
        ),
      ),
    );
  }

  Widget _section(String title, List<Widget> children) {
    return Padding(
      padding: const EdgeInsets.only(bottom: UiSpace.s8),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        spacing: UiSpace.s3,
        children: [
          UiText(
            title,
            size: UiTextSize.lg,
            weight: UiWeight.semibold,
            color: context.ui.textHeading,
          ),
          ...children,
        ],
      ),
    );
  }

  Widget _caption(BuildContext context, String text) {
    return UiText(text, size: UiTextSize.xs, color: context.ui.textMuted);
  }

  Widget _icon(
    BuildContext context,
    FaIconData icon, {
    double size = UiIconSize.md,
  }) {
    return FaIcon(icon, size: size, color: context.ui.textSecondary);
  }
}
