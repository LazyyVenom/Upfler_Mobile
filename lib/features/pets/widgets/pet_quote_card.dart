import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:font_awesome_flutter/font_awesome_flutter.dart';
import 'package:go_router/go_router.dart';
import 'package:upfler_mobile/core/session/session_controller.dart';
import 'package:upfler_mobile/features/pets/models/pet_quote.dart';
import 'package:upfler_mobile/features/pets/models/pet_rules.dart';
import 'package:upfler_mobile/features/pets/providers/pet_quote_provider.dart';
import 'package:upfler_mobile/features/pets/providers/pet_reaction_provider.dart';
import 'package:upfler_mobile/features/pets/providers/pets_provider.dart';
import 'package:upfler_mobile/features/pets/widgets/pixel_pet.dart';
import 'package:upfler_mobile/shared/layout/tab_paths.dart';
import 'package:upfler_mobile/shared/theme/theme_controller.dart';
import 'package:upfler_mobile/shared/theme/ui.dart';
import 'package:upfler_mobile/shared/utils/clock.dart';
import 'package:upfler_mobile/shared/utils/dates.dart';
import 'package:upfler_mobile/shared/widgets/ui_card.dart';
import 'package:upfler_mobile/shared/widgets/ui_pressable.dart';
import 'package:upfler_mobile/shared/widgets/ui_skeleton.dart';
import 'package:upfler_mobile/shared/widgets/ui_text.dart';

const petQuoteCollapsedKeyPrefix = 'pet_quote_collapsed_';
const petsPagePath = '$youPath/settings/pets';

class PetQuoteCard extends ConsumerStatefulWidget {
  const PetQuoteCard({super.key, this.padding = EdgeInsets.zero});

  final EdgeInsets padding;

  @override
  ConsumerState<PetQuoteCard> createState() => _PetQuoteCardState();
}

class _PetQuoteCardState extends ConsumerState<PetQuoteCard>
    with SingleTickerProviderStateMixin, WidgetsBindingObserver {
  bool _petsRequested = false;

  late final AnimationController _hop = AnimationController(
    vsync: this,
    duration: const Duration(milliseconds: 350),
    value: 1,
  );

  late final Animation<double> _hopOffset = Tween<double>(
    begin: -8,
    end: 0,
  ).animate(CurvedAnimation(parent: _hop, curve: Curves.easeOut));

  @override
  void initState() {
    super.initState();
    WidgetsBinding.instance.addObserver(this);
  }

  @override
  void dispose() {
    WidgetsBinding.instance.removeObserver(this);
    _hop.dispose();
    super.dispose();
  }

  @override
  void didChangeAppLifecycleState(AppLifecycleState state) {
    if (state == AppLifecycleState.resumed) {
      ref.read(petQuoteProvider.notifier).refreshIfStale();
    }
  }

  void _loadPetsOnce() {
    if (_petsRequested) {
      return;
    }
    final pets = ref.read(petsProvider);
    if (pets.pets.isNotEmpty || pets.loading) {
      return;
    }
    _petsRequested = true;
    WidgetsBinding.instance.addPostFrameCallback((_) {
      if (mounted) {
        ref.read(petsProvider.notifier).fetchPets();
      }
    });
  }

  String _collapsedKey() {
    final now = ref.read(clockProvider)();
    final timeZone = ref.read(profileTimeZoneProvider);
    return '$petQuoteCollapsedKeyPrefix${todayKey(timeZone, now: now)}';
  }

  Future<void> _collapse(String key) async {
    final prefs = ref.read(sharedPreferencesProvider);
    final stale = prefs
        .getKeys()
        .where((k) => k.startsWith(petQuoteCollapsedKeyPrefix) && k != key)
        .toList();
    final write = prefs.setBool(key, true);
    setState(() {});
    await write;
    for (final k in stale) {
      await prefs.remove(k);
    }
  }

  void _openPets() => context.push(petsPagePath);

  @override
  Widget build(BuildContext context) {
    ref.listen(petReactionProvider, (previous, next) {
      _hop.forward(from: 0);
    });
    final quoteState = ref.watch(petQuoteProvider);
    if (quoteState.hasValue) {
      return _content(quoteState.value);
    }
    if (quoteState.hasError) {
      return const SizedBox.shrink();
    }
    return Padding(
      padding: widget.padding,
      child: const UiSkeleton(height: 72, radius: UiRadius.xl),
    );
  }

  Widget _content(PetQuote? data) {
    final quote = data?.quote;
    final pet = data?.pet;
    if (quote == null || pet == null) {
      return const SizedBox.shrink();
    }
    _loadPetsOnce();
    final key = _collapsedKey();
    final collapsed =
        ref.watch(sharedPreferencesProvider).getBool(key) ?? false;
    final stage = petStageForLevel(pet.level);
    final mood = _moodFor(pet);
    return Padding(
      padding: widget.padding,
      child: collapsed
          ? _CollapsedRow(
              key: const Key('pet-quote-collapsed'),
              quote: quote,
              pet: _hopping(pet.speciesId, stage, mood, 28),
              onTap: _openPets,
            )
          : UiCard(
              onTap: _openPets,
              child: Row(
                crossAxisAlignment: CrossAxisAlignment.start,
                spacing: UiSpace.s3,
                children: [
                  Padding(
                    padding: const EdgeInsets.only(top: UiSpace.s2),
                    child: _hopping(pet.speciesId, stage, mood, 52),
                  ),
                  Expanded(child: PetQuoteBubble(quote: quote)),
                  Semantics(
                    button: true,
                    label: 'Hide quote for today',
                    child: UiPressable(
                      key: const Key('pet-quote-dismiss'),
                      onTap: () => _collapse(key),
                      builder: (context, pressed) => Padding(
                        padding: const EdgeInsets.all(UiSpace.s1),
                        child: FaIcon(
                          FontAwesomeIcons.xmark,
                          size: UiIconSize.sm,
                          color: pressed
                              ? context.ui.textFaded
                              : context.ui.textMuted,
                        ),
                      ),
                    ),
                  ),
                ],
              ),
            ),
    );
  }

  PetMood _moodFor(QuotePet quotePet) {
    final pets = ref.watch(petsProvider.select((s) => s.pets));
    final match = pets.where((p) => p.id == quotePet.id).firstOrNull;
    if (match == null) {
      return PetMood.content;
    }
    return calculatePetMood(match, ref.watch(clockProvider)());
  }

  Widget _hopping(String speciesId, PetStage stage, PetMood mood, double size) {
    return AnimatedBuilder(
      animation: _hopOffset,
      builder: (context, child) => Transform.translate(
        key: const Key('pet-quote-hop'),
        offset: Offset(0, _hopOffset.value),
        child: child,
      ),
      child: PixelPet(
        speciesId: speciesId,
        stage: stage,
        mood: mood,
        size: size,
      ),
    );
  }
}

class PetQuoteBubble extends StatelessWidget {
  const PetQuoteBubble({required this.quote, super.key});

  final Quote quote;

  @override
  Widget build(BuildContext context) {
    final ui = context.ui;
    final author = quote.author;
    return Container(
      width: double.infinity,
      padding: const EdgeInsets.symmetric(
        horizontal: UiSpace.s3,
        vertical: UiSpace.s2_5,
      ),
      decoration: BoxDecoration(
        color: ui.surfaceInset,
        borderRadius: const BorderRadius.only(
          topLeft: Radius.circular(UiRadius.base),
          topRight: Radius.circular(UiRadius.xl),
          bottomLeft: Radius.circular(UiRadius.xl),
          bottomRight: Radius.circular(UiRadius.xl),
        ),
        border: Border.all(color: ui.border),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        spacing: UiSpace.s1,
        children: [
          UiText(
            quote.text,
            size: UiTextSize.sm,
            weight: UiWeight.medium,
            leading: UiLeading.relaxed,
            color: ui.text,
          ),
          if (author != null && author.isNotEmpty)
            UiText('— $author', size: UiTextSize.xs, color: ui.textMuted),
        ],
      ),
    );
  }
}

class _CollapsedRow extends StatelessWidget {
  const _CollapsedRow({
    required this.quote,
    required this.pet,
    required this.onTap,
    super.key,
  });

  final Quote quote;
  final Widget pet;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    final ui = context.ui;
    return UiCard(
      size: UiCardSize.sm,
      onTap: onTap,
      child: Row(
        spacing: UiSpace.s2,
        children: [
          pet,
          Expanded(
            child: UiText(
              quote.text,
              size: UiTextSize.xs,
              color: ui.textMuted,
              maxLines: 1,
              overflow: TextOverflow.ellipsis,
            ),
          ),
          FaIcon(
            FontAwesomeIcons.chevronRight,
            size: UiIconSize.xs,
            color: ui.textFaded,
          ),
        ],
      ),
    );
  }
}
