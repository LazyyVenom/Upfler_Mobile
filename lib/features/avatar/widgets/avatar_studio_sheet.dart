import 'dart:async';

import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:font_awesome_flutter/font_awesome_flutter.dart';
import 'package:go_router/go_router.dart';
import 'package:upfler_mobile/core/api/api_error.dart';
import 'package:upfler_mobile/core/session/session_controller.dart';
import 'package:upfler_mobile/features/avatar/data/avatar_presets.dart';
import 'package:upfler_mobile/features/avatar/data/avatar_studio_options.dart';
import 'package:upfler_mobile/features/avatar/models/avatar_manifest.dart';
import 'package:upfler_mobile/features/avatar/models/pixel_avatar_config.dart';
import 'package:upfler_mobile/features/avatar/providers/avatar_providers.dart';
import 'package:upfler_mobile/features/avatar/utils/avatar_loadout.dart';
import 'package:upfler_mobile/features/avatar/utils/avatar_lock.dart';
import 'package:upfler_mobile/features/avatar/utils/avatar_random.dart';
import 'package:upfler_mobile/features/avatar/utils/avatar_seed.dart';
import 'package:upfler_mobile/features/avatar/utils/avatar_svg.dart';
import 'package:upfler_mobile/features/avatar/widgets/avatar_option_tile.dart';
import 'package:upfler_mobile/features/avatar/widgets/avatar_swatch.dart';
import 'package:upfler_mobile/features/avatar/widgets/pixel_avatar.dart';
import 'package:upfler_mobile/shared/theme/ui.dart';
import 'package:upfler_mobile/shared/widgets/ui_button.dart';
import 'package:upfler_mobile/shared/widgets/ui_pressable.dart';
import 'package:upfler_mobile/shared/widgets/ui_sheet.dart';
import 'package:upfler_mobile/shared/widgets/ui_tabs.dart';
import 'package:upfler_mobile/shared/widgets/ui_text.dart';
import 'package:upfler_mobile/shared/widgets/ui_toast.dart';
import 'package:upfler_mobile/shared/widgets/ui_skeleton.dart';
import 'package:upfler_mobile/shared/widgets/ui_skeletons.dart';

Future<void> showAvatarStudio(BuildContext context) {
  return showUiSheet<void>(
    context,
    showCloseButton: false,
    fullHeight: true,
    builder: (_) => const AvatarStudioSheet(),
  );
}

final class AvatarStudioSheet extends ConsumerStatefulWidget {
  const AvatarStudioSheet({super.key});

  @override
  ConsumerState<AvatarStudioSheet> createState() => _AvatarStudioSheetState();
}

final class _StudioView {
  const _StudioView({
    required this.config,
    required this.manifest,
    required this.cards,
  });

  final PixelAvatarConfig config;
  final AvatarManifest? manifest;
  final AvatarCardProgress? cards;

  AvatarLock lock(String slot, String slug) =>
      avatarLockFor(manifest: manifest, slot: slot, slug: slug, cards: cards);
}

class _AvatarStudioSheetState extends ConsumerState<AvatarStudioSheet> {
  PixelAvatarConfig? _initial;
  PixelAvatarConfig? _config;
  AvatarStudioTab _tab = AvatarStudioTab.face;
  String? _notice;
  Timer? _noticeTimer;
  bool _saving = false;

  @override
  void dispose() {
    _noticeTimer?.cancel();
    super.dispose();
  }

  void _flashNotice(String text) {
    _noticeTimer?.cancel();
    setState(() => _notice = text);
    _noticeTimer = Timer(const Duration(seconds: 3), () {
      if (mounted) setState(() => _notice = null);
    });
  }

  void _choose(
    AvatarLock lock,
    PixelAvatarConfig Function(PixelAvatarConfig config) apply,
  ) {
    if (!lock.isUnlocked) {
      _flashNotice(
        lock.description ?? 'Item locked: ${lock.badge ?? 'Locked'}',
      );
      return;
    }
    setState(() => _config = apply(_config!));
  }

  void _randomize(_StudioView view) {
    final manifest = view.manifest;
    if (manifest == null) {
      _flashNotice('Could not load avatar items');
      return;
    }
    setState(() {
      _config = randomPixelAvatar(
        isUnlocked: (slot, slug) => avatarLockFor(
          manifest: manifest,
          slot: slot,
          slug: slug,
        ).isUnlocked,
      );
    });
  }

  void _reset() {
    setState(() => _config = _initial);
  }

  void _openTreasures() {
    final router = GoRouter.of(context);
    Navigator.of(context).pop();
    router.push('/you/settings/treasures');
  }

  Future<void> _save(_StudioView view) async {
    final config = view.config;
    final locked = <String>[
      for (final entry in _slotValues(config).entries)
        if (!avatarLockFor(
          manifest: view.manifest,
          slot: entry.key,
          slug: entry.value,
        ).isUnlocked)
          entry.key,
    ];
    if (locked.isNotEmpty) {
      setState(() => _config = _resetSlots(config, locked));
      UiToast.of(context)
          .push(text: 'Locked items reset: ${locked.join(', ')}');
      return;
    }
    setState(() => _saving = true);
    try {
      await ref
          .read(avatarMeProvider.notifier)
          .save(loadout: config, svgData: avatarDataUri(config));
      if (!mounted) return;
      Navigator.of(context).pop();
    } on Object catch (error) {
      if (!mounted || isCancelled(error)) return;
      UiToast.of(context)
          .push(text: apiErrorMessage(error, 'Could not save avatar'));
      ref.invalidate(avatarManifestProvider);
    } finally {
      if (mounted) setState(() => _saving = false);
    }
  }

  @override
  Widget build(BuildContext context) {
    final ui = context.ui;
    final me = ref.watch(avatarMeProvider);
    if (_config == null) {
      if (!me.hasValue && !me.hasError) {
        return const SingleChildScrollView(
          physics: NeverScrollableScrollPhysics(),
          padding: EdgeInsets.all(UiSpace.s4),
          child: Column(
            spacing: UiSpace.s4,
            children: [
              UiSkeleton(height: 200, radius: UiRadius.xl),
              UiSkeletonGrid(count: 6),
            ],
          ),
        );
      }
      final username = ref.watch(currentUsernameProvider);
      final seeded = me.hasValue
          ? pixelConfigFromLoadout(me.requireValue.loadout)
          : null;
      final initial =
          seeded ??
          (username == null
              ? const PixelAvatarConfig()
              : deterministicAvatarConfig(username));
      _initial = initial;
      _config = initial;
    }
    final manifest = ref.watch(avatarManifestProvider).value;
    final needsCards = manifest != null && hasLockedCardItems(manifest);
    final cards = needsCards
        ? ref.watch(avatarCardProgressProvider).value
        : null;
    final view = _StudioView(
      config: _config!,
      manifest: manifest,
      cards: cards,
    );

    return Column(
      children: [
        Padding(
          padding: const EdgeInsets.fromLTRB(
            UiSpace.s5,
            UiSpace.s1,
            UiSpace.s3,
            UiSpace.s2,
          ),
          child: Row(
            children: [
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    UiText(
                      'Custom Pixel Avatar',
                      size: UiTextSize.sm,
                      weight: UiWeight.bold,
                      color: ui.textHeading,
                    ),
                    UiText(
                      'Customize your personal profile avatar',
                      size: UiTextSize.s11,
                      color: ui.textMuted,
                    ),
                  ],
                ),
              ),
              UiButton(
                iconOnly: true,
                variant: UiButtonVariant.ghost,
                size: UiButtonSize.sm,
                semanticLabel: 'Close',
                leftIcon: FaIcon(
                  FontAwesomeIcons.xmark,
                  size: UiIconSize.lg,
                  color: ui.textMuted,
                ),
                onPressed: () => Navigator.of(context).pop(),
              ),
            ],
          ),
        ),
        Padding(
          padding: const EdgeInsets.symmetric(horizontal: UiSpace.s4),
          child: Wrap(
            spacing: UiSpace.s2,
            runSpacing: UiSpace.s2,
            children: [
              UiButton(
                label: 'Treasures',
                variant: UiButtonVariant.outline,
                tint: ui.accent,
                size: UiButtonSize.xs,
                leftIcon: const FaIcon(
                  FontAwesomeIcons.gem,
                  size: UiIconSize.sm,
                ),
                onPressed: _openTreasures,
              ),
              UiButton(
                label: 'Randomize',
                variant: UiButtonVariant.outline,
                size: UiButtonSize.xs,
                leftIcon: FaIcon(
                  FontAwesomeIcons.dice,
                  size: UiIconSize.sm,
                  color: ui.accent,
                ),
                onPressed: () => _randomize(view),
              ),
              UiButton(
                label: 'Reset',
                variant: UiButtonVariant.ghost,
                size: UiButtonSize.xs,
                leftIcon: const FaIcon(
                  FontAwesomeIcons.arrowRotateLeft,
                  size: UiIconSize.xs,
                ),
                onPressed: _reset,
              ),
            ],
          ),
        ),
        if (_notice != null) _noticeBar(ui),
        Container(
          width: double.infinity,
          padding: const EdgeInsets.symmetric(vertical: UiSpace.s4),
          decoration: BoxDecoration(
            color: ui.surfaceRaised,
            border: Border(bottom: BorderSide(color: ui.border)),
          ),
          child: Center(
            child: Container(
              decoration: BoxDecoration(
                shape: BoxShape.circle,
                border: Border.all(
                  color: ui.borderBold.withValues(alpha: 0.5),
                  width: UiBorder.thick,
                ),
              ),
              child: ClipOval(
                child: ColoredBox(
                  color: ui.surfaceInset,
                  child: PixelAvatar(config: view.config, size: 148),
                ),
              ),
            ),
          ),
        ),
        Padding(
          padding: const EdgeInsets.symmetric(horizontal: UiSpace.s4),
          child: UiTabs(
            variant: UiTabsVariant.underline,
            compact: true,
            tabs: [
              for (final tab in AvatarStudioTab.values)
                UiTab(label: avatarStudioTabLabels[tab]!),
            ],
            selectedIndex: _tab.index,
            onChanged: (index) =>
                setState(() => _tab = AvatarStudioTab.values[index]),
          ),
        ),
        Expanded(
          child: ListView(
            keyboardDismissBehavior: ScrollViewKeyboardDismissBehavior.onDrag,
            padding: const EdgeInsets.fromLTRB(
              UiSpace.s4,
              UiSpace.s3_5,
              UiSpace.s4,
              UiSpace.s4,
            ),
            children: _separated(_panel(view)),
          ),
        ),
        _footer(view),
      ],
    );
  }

  Widget _noticeBar(UiColors ui) {
    return Container(
      padding: const EdgeInsets.symmetric(
        horizontal: UiSpace.s4,
        vertical: UiSpace.s2,
      ),
      decoration: BoxDecoration(
        color: ui.warning.withValues(alpha: 0.1),
        border: Border(
          bottom: BorderSide(color: ui.warning.withValues(alpha: 0.2)),
        ),
      ),
      child: Row(
        children: [
          FaIcon(
            FontAwesomeIcons.circleExclamation,
            size: UiIconSize.sm,
            color: ui.warning,
          ),
          const SizedBox(width: UiSpace.s2),
          Expanded(
            child: UiText(
              _notice!,
              size: UiTextSize.xs,
              weight: UiWeight.medium,
              color: ui.warning,
              maxLines: 2,
              overflow: TextOverflow.ellipsis,
            ),
          ),
          UiPressable(
            onTap: _openTreasures,
            builder: (context, pressed) => UiText(
              'Open Treasures →',
              size: UiTextSize.s11,
              weight: UiWeight.bold,
              decoration: TextDecoration.underline,
              color: ui.warning,
            ),
          ),
        ],
      ),
    );
  }

  Widget _footer(_StudioView view) {
    final ui = context.ui;
    return Container(
      padding: const EdgeInsets.fromLTRB(
        UiSpace.s4,
        UiSpace.s2_5,
        UiSpace.s4,
        UiSpace.s3,
      ),
      decoration: BoxDecoration(
        border: Border(top: BorderSide(color: ui.border)),
      ),
      child: Row(
        children: [
          const Spacer(),
          UiButton(
            label: 'Cancel',
            variant: UiButtonVariant.outline,
            size: UiButtonSize.sm,
            onPressed: () => Navigator.of(context).pop(),
          ),
          const SizedBox(width: UiSpace.s2),
          UiButton(
            label: 'Save Avatar',
            size: UiButtonSize.sm,
            loading: _saving,
            onPressed: _saving ? null : () => _save(view),
          ),
        ],
      ),
    );
  }

  List<Widget> _panel(_StudioView view) {
    final config = view.config;
    switch (_tab) {
      case AvatarStudioTab.face:
        return [
          _section(
            'Skin Tone',
            value: _labelFor(skinToneOptions, config.skinTone),
            child: _swatchRow<SkinTone>(
              view,
              'skinTone',
              skinToneOptions,
              config.skinTone,
              (value) => skinPalettes[value.name]!.base,
              (c, value) => c.copyWith(skinTone: value),
            ),
          ),
          _section(
            'Head Shape',
            child: _tileGrid<HeadShape>(
              view: view,
              slot: 'headShape',
              options: headShapeOptions,
              current: config.headShape,
              apply: (c, value) => c.copyWith(headShape: value),
              childOf: (value) => _preview(
                config.copyWith(
                  headShape: value,
                  headwear: Headwear.none,
                  aura: AuraEffect.none,
                ),
              ),
            ),
          ),
          _section(
            'Facial Hair',
            child: _tileGrid<FacialHair>(
              view: view,
              slot: 'facialHair',
              options: facialHairOptions,
              current: config.facialHair,
              apply: (c, value) => c.copyWith(facialHair: value),
              childOf: (value) => _preview(
                config.copyWith(
                  facialHair: value,
                  headwear: Headwear.none,
                  aura: AuraEffect.none,
                ),
              ),
            ),
          ),
          _section(
            'Accessories',
            child: _tileGrid<FaceAccessory>(
              view: view,
              slot: 'accessory',
              options: accessoryOptions,
              current: config.accessory,
              apply: (c, value) => c.copyWith(accessory: value),
              childOf: (value) => _preview(
                config.copyWith(
                  accessory: value,
                  headwear: Headwear.none,
                  aura: AuraEffect.none,
                ),
              ),
            ),
          ),
        ];
      case AvatarStudioTab.expression:
        final currentId = _expressionId(config);
        return [
          _section(
            'Expression',
            child: Wrap(
              spacing: UiSpace.s2,
              runSpacing: UiSpace.s2,
              children: [
                for (final option in avatarExpressionOptions)
                  AvatarOptionTile(
                    label: option.label,
                    selected: option.id == currentId,
                    locked: !view.lock('eyes', option.eyes.name).isUnlocked,
                    badge: view.lock('eyes', option.eyes.name).badge,
                    onTap: () => _choose(
                      view.lock('eyes', option.eyes.name),
                      (c) => c.copyWith(
                        eyes: option.eyes,
                        eyebrows: option.eyebrows,
                        mouth: option.mouth,
                      ),
                    ),
                    child: _preview(
                      config.copyWith(
                        eyes: option.eyes,
                        eyebrows: option.eyebrows,
                        mouth: option.mouth,
                        facialHair: FacialHair.none,
                        glasses: Glasses.none,
                        headwear: Headwear.none,
                        aura: AuraEffect.none,
                      ),
                    ),
                  ),
              ],
            ),
          ),
          _section(
            'Eye Color',
            value: _labelFor(eyeColorOptions, config.eyeColor),
            child: _swatchRow<EyeColor>(
              view,
              'eyeColor',
              eyeColorOptions,
              config.eyeColor,
              (value) => eyePalettes[value.name]!.iris,
              (c, value) => c.copyWith(eyeColor: value),
            ),
          ),
        ];
      case AvatarStudioTab.hair:
        return [
          _section(
            'Hairstyle',
            child: _tileGrid<HairStyle>(
              view: view,
              slot: 'hairStyle',
              options: hairStyleOptions,
              current: config.hairStyle,
              apply: (c, value) => c.copyWith(hairStyle: value),
              childOf: (value) => _preview(
                config.copyWith(
                  hairStyle: value,
                  headwear: Headwear.none,
                  aura: AuraEffect.none,
                ),
              ),
            ),
          ),
          _section(
            'Hair Color',
            value: _labelFor(hairColorOptions, config.hairColor),
            child: _swatchRow<HairColor>(
              view,
              'hairColor',
              hairColorOptions,
              config.hairColor,
              (value) => hairPalettes[value.name]!.base,
              (c, value) => c.copyWith(hairColor: value),
            ),
          ),
        ];
      case AvatarStudioTab.headwear:
        return [
          _section(
            'Hats & Headwear',
            child: _tileGrid<Headwear>(
              view: view,
              slot: 'headwear',
              options: headwearOptions,
              current: config.headwear,
              apply: (c, value) => c.copyWith(headwear: value),
              childOf: (value) => _preview(
                config.copyWith(headwear: value, aura: AuraEffect.none),
              ),
            ),
          ),
          if (config.headwear != Headwear.none)
            _section(
              'Headwear Color',
              value: _labelFor(headwearColorOptions, config.headwearColor),
              child: _swatchRow<HeadwearColor>(
                view,
                'headwearColor',
                headwearColorOptions,
                config.headwearColor,
                (value) => headwearPalettes[value.name]!.base,
                (c, value) => c.copyWith(headwearColor: value),
              ),
            ),
          _section(
            'Glasses & Shades',
            child: _tileGrid<Glasses>(
              view: view,
              slot: 'glasses',
              options: glassesOptions,
              current: config.glasses,
              apply: (c, value) => c.copyWith(glasses: value),
              childOf: (value) => _preview(
                config.copyWith(
                  glasses: value,
                  headwear: Headwear.none,
                  aura: AuraEffect.none,
                ),
              ),
            ),
          ),
          if (config.glasses != Glasses.none)
            _section(
              'Frames Color',
              value: _labelFor(glassesColorOptions, config.glassesColor),
              child: _swatchRow<GlassesColor>(
                view,
                'glassesColor',
                glassesColorOptions,
                config.glassesColor,
                (value) => glassesPalettes[value.name]!.frame,
                (c, value) => c.copyWith(glassesColor: value),
              ),
            ),
        ];
      case AvatarStudioTab.outfit:
        final curated = <ShirtColor>[
          ShirtColor.navy,
          ShirtColor.crimson,
          ShirtColor.charcoal,
          ShirtColor.emerald,
          ShirtColor.amber,
          ShirtColor.white,
        ];
        final shirtOptions = [
          for (final option in shirtColorOptions)
            if (curated.contains(option.value) ||
                option.value == config.shirtColor)
              option,
        ];
        return [
          _section(
            'T-Shirt Color',
            value: _labelFor(shirtOptions, config.shirtColor),
            child: Wrap(
              spacing: UiSpace.s2,
              runSpacing: UiSpace.s2,
              children: [
                for (final option in shirtOptions)
                  AvatarOptionTile(
                    label: option.label,
                    selected: option.value == config.shirtColor,
                    locked: !view
                        .lock('shirtColor', option.value.name)
                        .isUnlocked,
                    badge: view.lock('shirtColor', option.value.name).badge,
                    onTap: () => _choose(
                      view.lock('shirtColor', option.value.name),
                      (c) => c.copyWith(shirtColor: option.value),
                    ),
                    child: _ShirtSwatchPreview(
                      palette: shirtPalettes[option.value.name]!,
                    ),
                  ),
              ],
            ),
          ),
        ];
      case AvatarStudioTab.backdrop:
        return [
          _section(
            'Background Theme',
            value: _labelFor(backgroundOptions, config.background),
            child: _tileGrid<BackgroundPattern>(
              view: view,
              slot: 'background',
              options: backgroundOptions,
              current: config.background,
              apply: (c, value) => c.copyWith(
                background: value,
                bgColor: avatarHex(backgroundPalettes[value.name]!.base),
              ),
              childOf: (value) => value == BackgroundPattern.none
                  ? Center(
                      child: FaIcon(
                        FontAwesomeIcons.xmark,
                        size: UiIconSize.xs,
                        color: context.ui.textMuted,
                      ),
                    )
                  : ColoredBox(color: backgroundPalettes[value.name]!.base),
            ),
          ),
          _section(
            'Aura Effects',
            child: _tileGrid<AuraEffect>(
              view: view,
              slot: 'aura',
              options: auraOptions,
              current: config.aura,
              apply: (c, value) => c.copyWith(aura: value),
              childOf: (value) => _preview(config.copyWith(aura: value)),
            ),
          ),
        ];
    }
  }

  List<Widget> _separated(List<Widget> sections) {
    final ui = context.ui;
    return [
      for (var i = 0; i < sections.length; i++) ...[
        if (i > 0) const SizedBox(height: UiSpace.s3_5),
        if (i > 0)
          DecoratedBox(
            decoration: BoxDecoration(
              border: Border(top: BorderSide(color: ui.border)),
            ),
            child: Padding(
              padding: const EdgeInsets.only(top: UiSpace.s3),
              child: sections[i],
            ),
          )
        else
          sections[i],
      ],
    ];
  }

  Widget _section(String label, {String? value, required Widget child}) {
    final ui = context.ui;
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Row(
          children: [
            UiText(
              label,
              size: UiTextSize.xs,
              weight: UiWeight.semibold,
              color: ui.textHeading,
            ),
            if (value != null) ...[
              const SizedBox(width: UiSpace.s2),
              UiText(value, size: UiTextSize.s11, color: ui.textMuted),
            ],
          ],
        ),
        const SizedBox(height: UiSpace.s1_5),
        child,
      ],
    );
  }

  Widget _tileGrid<T extends Enum>({
    required _StudioView view,
    required String slot,
    required List<AvatarOption<T>> options,
    required T current,
    required PixelAvatarConfig Function(PixelAvatarConfig config, T value)
    apply,
    required Widget Function(T value) childOf,
  }) {
    final visible = avatarOptionsFor<T>(
      manifest: view.manifest,
      slot: slot,
      all: options,
      current: current,
    );
    return Wrap(
      spacing: UiSpace.s2,
      runSpacing: UiSpace.s2,
      children: [
        for (final option in visible)
          AvatarOptionTile(
            label: option.label,
            selected: option.value == current,
            locked: !view.lock(slot, option.value.name).isUnlocked,
            badge: view.lock(slot, option.value.name).badge,
            onTap: () => _choose(
              view.lock(slot, option.value.name),
              (c) => apply(c, option.value),
            ),
            child: childOf(option.value),
          ),
      ],
    );
  }

  Widget _swatchRow<T extends Enum>(
    _StudioView view,
    String slot,
    List<AvatarOption<T>> options,
    T current,
    Color Function(T value) colorOf,
    PixelAvatarConfig Function(PixelAvatarConfig config, T value) apply,
  ) {
    final visible = avatarOptionsFor<T>(
      manifest: view.manifest,
      slot: slot,
      all: options,
      current: current,
    );
    return Wrap(
      spacing: UiSpace.s1_5,
      runSpacing: UiSpace.s1_5,
      children: [
        for (final option in visible)
          AvatarSwatch(
            color: colorOf(option.value),
            label: option.label,
            selected: option.value == current,
            locked: !view.lock(slot, option.value.name).isUnlocked,
            badge: view.lock(slot, option.value.name).badge,
            onTap: () => _choose(
              view.lock(slot, option.value.name),
              (c) => apply(c, option.value),
            ),
          ),
      ],
    );
  }

  Widget _preview(PixelAvatarConfig config) =>
      PixelAvatar(config: config, size: 32);
}

final class _ShirtSwatchPreview extends StatelessWidget {
  const _ShirtSwatchPreview({required this.palette});

  final AvatarShirtPalette palette;

  @override
  Widget build(BuildContext context) {
    return ColoredBox(
      color: palette.base,
      child: Align(
        alignment: Alignment.topCenter,
        child: Padding(
          padding: const EdgeInsets.only(top: UiSpace.s1),
          child: ColoredBox(
            color: palette.collar,
            child: const SizedBox(width: UiSpace.s3, height: UiSpace.s1),
          ),
        ),
      ),
    );
  }
}

String _labelFor<T extends Enum>(List<AvatarOption<T>> options, T value) {
  for (final option in options) {
    if (option.value == value) return option.label;
  }
  return '';
}

String _expressionId(PixelAvatarConfig config) {
  for (final option in avatarExpressionOptions) {
    if (option.eyes == config.eyes && option.mouth == config.mouth) {
      return option.id;
    }
  }
  for (final option in avatarExpressionOptions) {
    if (option.eyes == config.eyes) return option.id;
  }
  return 'confident';
}

Map<String, String> _slotValues(PixelAvatarConfig c) => {
  'skinTone': c.skinTone.name,
  'headShape': c.headShape.name,
  'hairStyle': c.hairStyle.name,
  'hairColor': c.hairColor.name,
  'eyes': c.eyes.name,
  'eyeColor': c.eyeColor.name,
  'eyebrows': c.eyebrows.name,
  'mouth': c.mouth.name,
  'facialHair': c.facialHair.name,
  'headwear': c.headwear.name,
  'headwearColor': c.headwearColor.name,
  'glasses': c.glasses.name,
  'glassesColor': c.glassesColor.name,
  'accessory': c.accessory.name,
  'shirtColor': c.shirtColor.name,
  'background': c.background.name,
  'aura': c.aura.name,
};

PixelAvatarConfig _resetSlots(PixelAvatarConfig config, List<String> slots) {
  const defaults = PixelAvatarConfig();
  var next = config;
  for (final slot in slots) {
    next = switch (slot) {
      'skinTone' => next.copyWith(skinTone: defaults.skinTone),
      'headShape' => next.copyWith(headShape: defaults.headShape),
      'hairStyle' => next.copyWith(hairStyle: defaults.hairStyle),
      'hairColor' => next.copyWith(hairColor: defaults.hairColor),
      'eyes' => next.copyWith(eyes: defaults.eyes),
      'eyeColor' => next.copyWith(eyeColor: defaults.eyeColor),
      'eyebrows' => next.copyWith(eyebrows: defaults.eyebrows),
      'mouth' => next.copyWith(mouth: defaults.mouth),
      'facialHair' => next.copyWith(facialHair: defaults.facialHair),
      'headwear' => next.copyWith(headwear: defaults.headwear),
      'headwearColor' => next.copyWith(headwearColor: defaults.headwearColor),
      'glasses' => next.copyWith(glasses: defaults.glasses),
      'glassesColor' => next.copyWith(glassesColor: defaults.glassesColor),
      'accessory' => next.copyWith(accessory: defaults.accessory),
      'shirtColor' => next.copyWith(shirtColor: defaults.shirtColor),
      'background' => next.copyWith(background: defaults.background),
      'aura' => next.copyWith(aura: defaults.aura),
      _ => next,
    };
  }
  return next;
}
