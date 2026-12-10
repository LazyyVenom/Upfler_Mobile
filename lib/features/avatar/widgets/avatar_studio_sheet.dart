import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:font_awesome_flutter/font_awesome_flutter.dart';
import 'package:upfler_mobile/core/api/api_error.dart';
import 'package:upfler_mobile/core/session/session_controller.dart';
import 'package:upfler_mobile/features/avatar/data/avatar_presets.dart';
import 'package:upfler_mobile/features/avatar/data/avatar_studio_options.dart';
import 'package:upfler_mobile/features/avatar/models/avatar_manifest.dart';
import 'package:upfler_mobile/features/avatar/models/pixel_avatar_config.dart';
import 'package:upfler_mobile/features/avatar/providers/avatar_providers.dart';
import 'package:upfler_mobile/features/avatar/utils/avatar_loadout.dart';
import 'package:upfler_mobile/features/avatar/utils/avatar_options.dart';
import 'package:upfler_mobile/features/avatar/utils/avatar_random.dart';
import 'package:upfler_mobile/features/avatar/utils/avatar_seed.dart';
import 'package:upfler_mobile/features/avatar/utils/avatar_color.dart';
import 'package:upfler_mobile/features/avatar/utils/avatar_shapes.dart';
import 'package:upfler_mobile/features/avatar/utils/avatar_svg.dart';
import 'package:upfler_mobile/features/avatar/widgets/avatar_option_tile.dart';
import 'package:upfler_mobile/features/avatar/widgets/avatar_swatch.dart';
import 'package:upfler_mobile/features/avatar/widgets/pixel_avatar.dart';
import 'package:upfler_mobile/shared/theme/ui.dart';
import 'package:upfler_mobile/shared/widgets/ui_button.dart';
import 'package:upfler_mobile/shared/widgets/ui_sheet.dart';
import 'package:upfler_mobile/shared/widgets/ui_text.dart';
import 'package:upfler_mobile/shared/widgets/ui_toast.dart';
import 'package:upfler_mobile/shared/widgets/ui_underline_tabs.dart';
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
  const _StudioView({required this.config, required this.manifest});

  final PixelAvatarConfig config;
  final AvatarManifest? manifest;
}

class _AvatarStudioSheetState extends ConsumerState<AvatarStudioSheet> {
  PixelAvatarConfig? _initial;
  PixelAvatarConfig? _config;
  AvatarStudioTab _tab = AvatarStudioTab.face;
  final PageController _pages = PageController();
  bool _saving = false;

  @override
  void dispose() {
    _pages.dispose();
    super.dispose();
  }

  void _choose(PixelAvatarConfig Function(PixelAvatarConfig config) apply) {
    setState(() => _config = apply(_config!));
  }

  void _randomize() {
    setState(() => _config = randomPixelAvatar());
  }

  void _reset() {
    setState(() => _config = _initial);
  }

  Future<void> _save(_StudioView view) async {
    final config = view.config;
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
    final view = _StudioView(config: _config!, manifest: manifest);

    return Column(
      children: [
        Padding(
          padding: const EdgeInsets.fromLTRB(
            UiSpace.s4,
            0,
            UiSpace.s2,
            UiSpace.s2,
          ),
          child: Row(
            spacing: UiSpace.s2,
            children: [
              Expanded(
                child: UiText(
                  'Custom Pixel Avatar',
                  size: UiTextSize.base,
                  weight: UiWeight.semibold,
                  color: ui.textHeading,
                  maxLines: 1,
                  overflow: TextOverflow.ellipsis,
                ),
              ),
              UiButton(
                iconOnly: true,
                variant: UiButtonVariant.ghost,
                size: UiButtonSize.sm,
                semanticLabel: 'Close',
                leftIcon: FaIcon(
                  FontAwesomeIcons.xmark,
                  size: UiIconSize.xl,
                  color: ui.textMuted,
                ),
                onPressed: () => Navigator.of(context).pop(),
              ),
            ],
          ),
        ),
        _previewBand(view),
        Padding(
          padding: const EdgeInsets.fromLTRB(
            UiSpace.s4,
            UiSpace.s2,
            UiSpace.s4,
            0,
          ),
          child: UiUnderlineTabs<AvatarStudioTab>(
            fill: true,
            tabs: [
              for (final tab in AvatarStudioTab.values)
                UiUnderlineTab(value: tab, label: avatarStudioTabLabels[tab]!),
            ],
            activeValue: _tab,
            onChanged: _selectTab,
          ),
        ),
        Expanded(
          child: PageView(
            controller: _pages,
            onPageChanged: (index) =>
                setState(() => _tab = AvatarStudioTab.values[index]),
            children: [
              for (final tab in AvatarStudioTab.values)
                ListView(
                  keyboardDismissBehavior:
                      ScrollViewKeyboardDismissBehavior.onDrag,
                  padding: const EdgeInsets.fromLTRB(
                    UiSpace.s4,
                    UiSpace.s4,
                    UiSpace.s4,
                    UiSpace.s4,
                  ),
                  children: _separated(_panel(view, tab)),
                ),
            ],
          ),
        ),
        _footer(view),
      ],
    );
  }

  void _selectTab(AvatarStudioTab tab) {
    setState(() => _tab = tab);
    _pages.animateToPage(
      tab.index,
      duration: UiMotion.normal,
      curve: UiMotion.curve,
    );
  }

  Widget _previewBand(_StudioView view) {
    final ui = context.ui;
    final edited = view.config != _initial;
    return Container(
      width: double.infinity,
      padding: const EdgeInsets.symmetric(
        horizontal: UiSpace.s4,
        vertical: UiSpace.s3,
      ),
      decoration: BoxDecoration(
        color: ui.surfaceRaised,
        border: Border.symmetric(horizontal: BorderSide(color: ui.border)),
      ),
      child: Row(
        spacing: UiSpace.s4,
        children: [
          Container(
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
                child: PixelAvatar(config: view.config, size: UiSpace.s24),
              ),
            ),
          ),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.stretch,
              spacing: UiSpace.s2,
              children: [
                UiButton(
                  label: 'Randomize',
                  variant: UiButtonVariant.outline,
                  size: UiButtonSize.sm,
                  fullWidth: true,
                  leftIcon: const FaIcon(
                    FontAwesomeIcons.dice,
                    size: UiIconSize.md,
                  ),
                  onPressed: _randomize,
                ),
                UiButton(
                  label: 'Reset',
                  variant: UiButtonVariant.outline,
                  size: UiButtonSize.sm,
                  fullWidth: true,
                  leftIcon: const FaIcon(
                    FontAwesomeIcons.arrowRotateLeft,
                    size: UiIconSize.md,
                  ),
                  onPressed: edited ? _reset : null,
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }

  Widget _footer(_StudioView view) {
    final ui = context.ui;
    return Container(
      padding: EdgeInsets.fromLTRB(
        UiSpace.s4,
        UiSpace.s3,
        UiSpace.s4,
        UiSpace.s3 + MediaQuery.paddingOf(context).bottom,
      ),
      decoration: BoxDecoration(
        border: Border(top: BorderSide(color: ui.border)),
      ),
      child: Row(
        spacing: UiSpace.s3,
        children: [
          Expanded(
            child: UiButton(
              label: 'Cancel',
              variant: UiButtonVariant.outline,
              onPressed: () => Navigator.of(context).pop(),
            ),
          ),
          Expanded(
            child: UiButton(
              label: 'Save',
              loading: _saving,
              onPressed: _saving ? null : () => _save(view),
            ),
          ),
        ],
      ),
    );
  }

  List<Widget> _panel(_StudioView view, AvatarStudioTab tab) {
    final config = view.config;
    switch (tab) {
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
            child: _grid([
              for (final option in avatarExpressionOptions)
                AvatarOptionTile(
                  label: option.label,
                  selected: option.id == currentId,
                  onTap: () => _choose(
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
            ]),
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
              apply: (c, value) => c.copyWith(
                hairStyle: value,
                facialHair: _facialHairFor(c, value),
              ),
              childOf: (value) => _preview(
                config.copyWith(
                  hairStyle: value,
                  facialHair: _facialHairFor(config, value),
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
            child: _grid([
              for (final option in shirtOptions)
                AvatarOptionTile(
                  label: option.label,
                  selected: option.value == config.shirtColor,
                  onTap: () =>
                      _choose((c) => c.copyWith(shirtColor: option.value)),
                  child: _ShirtSwatchPreview(
                    palette: shirtPalettes[option.value.name]!,
                  ),
                ),
            ]),
          ),
        ];
      case AvatarStudioTab.backdrop:
        return [
          _section(
            'Background Theme',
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
                        size: UiIconSize.md,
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
        if (i > 0) const SizedBox(height: UiSpace.s4),
        if (i > 0)
          DecoratedBox(
            decoration: BoxDecoration(
              border: Border(top: BorderSide(color: ui.border)),
            ),
            child: Padding(
              padding: const EdgeInsets.only(top: UiSpace.s4),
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
          spacing: UiSpace.s2,
          children: [
            Expanded(
              child: UiText(
                label,
                size: UiTextSize.sm,
                weight: UiWeight.semibold,
                color: ui.textHeading,
                maxLines: 1,
                overflow: TextOverflow.ellipsis,
              ),
            ),
            if (value != null)
              UiText(
                value,
                size: UiTextSize.xs,
                color: ui.textMuted,
                maxLines: 1,
              ),
          ],
        ),
        const SizedBox(height: UiSpace.s2_5),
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
    return _grid([
      for (final option in visible)
        AvatarOptionTile(
          label: option.label,
          selected: option.value == current,
          onTap: () => _choose((c) => apply(c, option.value)),
          child: childOf(option.value),
        ),
    ]);
  }

  Widget _grid(List<Widget> tiles) {
    return LayoutBuilder(
      builder: (context, constraints) {
        const gap = UiSpace.s2;
        final columns = ((constraints.maxWidth + gap) / (UiSpace.s20 + gap))
            .floor()
            .clamp(3, 8);
        final width = (constraints.maxWidth - gap * (columns - 1)) / columns;
        return Wrap(
          spacing: gap,
          runSpacing: gap,
          children: [
            for (final tile in tiles) SizedBox(width: width, child: tile),
          ],
        );
      },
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
      spacing: UiSpace.s2,
      runSpacing: UiSpace.s2,
      children: [
        for (final option in visible)
          AvatarSwatch(
            color: colorOf(option.value),
            label: option.label,
            selected: option.value == current,
            onTap: () => _choose((c) => apply(c, option.value)),
          ),
      ],
    );
  }

  Widget _preview(PixelAvatarConfig config) =>
      PixelAvatar(config: config, size: UiSpace.s10);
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

FacialHair _facialHairFor(PixelAvatarConfig config, HairStyle hairStyle) =>
    feminineHairStyles.contains(hairStyle) &&
        !feminineHairStyles.contains(config.hairStyle)
    ? FacialHair.none
    : config.facialHair;
