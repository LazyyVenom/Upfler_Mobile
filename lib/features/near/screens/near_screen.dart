import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:font_awesome_flutter/font_awesome_flutter.dart';
import 'package:upfler_mobile/core/config/env.dart';
import 'package:upfler_mobile/core/session/session_controller.dart';
import 'package:upfler_mobile/features/habits/widgets/first_habit_list.dart';
import 'package:upfler_mobile/features/near/models/near.dart';
import 'package:upfler_mobile/features/near/providers/near_providers.dart';
import 'package:upfler_mobile/features/near/widgets/near_person_row.dart';
import 'package:upfler_mobile/features/near/widgets/near_settings_sheet.dart';
import 'package:upfler_mobile/features/near/widgets/near_setup_form.dart';
import 'package:upfler_mobile/features/social/widgets/person_row.dart';
import 'package:upfler_mobile/shared/theme/ui.dart';
import 'package:upfler_mobile/shared/utils/clock.dart';
import 'package:upfler_mobile/shared/utils/dates.dart';
import 'package:upfler_mobile/shared/widgets/ui_app_bar.dart';
import 'package:upfler_mobile/shared/widgets/ui_chip.dart';
import 'package:upfler_mobile/shared/widgets/ui_copy_action.dart';
import 'package:upfler_mobile/shared/widgets/ui_empty_state.dart';
import 'package:upfler_mobile/shared/widgets/ui_failure.dart';
import 'package:upfler_mobile/shared/widgets/ui_icon_action.dart';
import 'package:upfler_mobile/shared/widgets/ui_page.dart';
import 'package:upfler_mobile/shared/widgets/ui_text.dart';

class NearScreen extends ConsumerStatefulWidget {
  const NearScreen({super.key, this.habitId});

  final String? habitId;

  @override
  ConsumerState<NearScreen> createState() => _NearScreenState();
}

class _NearScreenState extends ConsumerState<NearScreen> {
  late String? _habitId = widget.habitId;

  Future<void> _refresh() async {
    ref.invalidate(nearPeopleProvider);
    await ref
        .read(nearPeopleProvider(_habitId).future)
        .then<void>((_) {}, onError: (_) {});
  }

  @override
  Widget build(BuildContext context) {
    final settings = ref.watch(nearSettingsProvider);
    final value = settings.value;
    final isOn = value?.isOn ?? false;
    return UiPage(
      appBar: UiAppBar(
        title: isOn ? 'Near you · ${value!.city!.name}' : 'Near you',
        actions: [
          if (isOn)
            UiIconAction(
              icon: FontAwesomeIcons.gear,
              semanticLabel: 'Near you settings',
              onTap: () => showNearSettings(context, value!),
            ),
        ],
      ),
      onRefresh: isOn ? _refresh : null,
      body: value == null
          ? settings.hasError
                ? UiFailureInline(
                    error: settings.error,
                    onRetry: () => ref.invalidate(nearSettingsProvider),
                  )
                : const PersonListSkeleton()
          : isOn
          ? _people()
          : _Setup(settings: value),
    );
  }

  Widget _people() {
    final provider = nearPeopleProvider(_habitId);
    ref.listen(provider, (_, next) {
      final habits = next.value?.habits;
      if (_habitId != null &&
          habits != null &&
          !habits.any((habit) => habit.id == _habitId)) {
        setState(() => _habitId = null);
      }
    });
    final people = ref.watch(provider);
    final value = people.value;
    return ListView(
      physics: const AlwaysScrollableScrollPhysics(),
      padding: const EdgeInsets.only(bottom: UiSpace.s8),
      children: [
        if (value != null && !people.hasError)
          ..._content(value)
        else if (people.hasError)
          UiFailureInline(
            error: people.error,
            onRetry: () => ref.invalidate(provider),
          )
        else
          const PersonListSkeleton(),
      ],
    );
  }

  List<Widget> _content(NearPeople people) {
    if (people.habits.isEmpty) {
      return const [
        UiEmptyState(
          icon: FontAwesomeIcons.leaf,
          message: 'Add a public habit to find people',
        ),
        Padding(
          padding: EdgeInsets.symmetric(horizontal: UiSpace.s4),
          child: FirstHabitList(),
        ),
      ];
    }
    return [
      if (people.habits.length > 1)
        _HabitFilter(
          habits: people.habits,
          selected: _habitId,
          onChanged: (id) => setState(() => _habitId = id),
        ),
      for (final section in people.sections) ...[
        Padding(
          padding: const EdgeInsets.fromLTRB(
            UiSpace.s4,
            UiSpace.s4,
            UiSpace.s4,
            UiSpace.s1,
          ),
          child: UiText(
            section.kind.title(people.city),
            size: UiTextSize.sm,
            weight: UiWeight.semibold,
            color: context.ui.textHeading,
          ),
        ),
        PersonList(
          children: [
            for (final person in section.people)
              NearPersonRow(
                key: ValueKey(person.username),
                person: person,
                onToggleFollow: () => ref
                    .read(nearPeopleProvider(_habitId).notifier)
                    .toggleFollow(person.username),
              ),
          ],
        ),
      ],
      if (people.sections.isEmpty)
        UiCopyAction(
          text: Env.shareOrigin,
          errorText: 'Could not copy link',
          builder: (context, copied, copy) => UiEmptyState(
            icon: FontAwesomeIcons.locationDot,
            message: "You're the first here",
            actionLabel: copied ? 'Link copied' : 'Share UpFler',
            onAction: copy,
            variant: UiEmptyStateVariant.hero,
          ),
        ),
    ];
  }
}

class _HabitFilter extends StatelessWidget {
  const _HabitFilter({
    required this.habits,
    required this.selected,
    required this.onChanged,
  });

  final List<NearHabit> habits;
  final String? selected;
  final ValueChanged<String?> onChanged;

  @override
  Widget build(BuildContext context) {
    final options = <({String? id, String name})>[
      (id: null, name: 'All'),
      for (final habit in habits) (id: habit.id, name: habit.name),
    ];
    return SingleChildScrollView(
      scrollDirection: Axis.horizontal,
      padding: const EdgeInsets.symmetric(
        horizontal: UiSpace.s4,
        vertical: UiSpace.s2,
      ),
      child: Row(
        spacing: UiSpace.s2,
        children: [
          for (final option in options)
            _VisibleWhenSelected(
              key: ValueKey(option.id),
              selected: option.id == selected,
              child: UiChip(
                label: option.name,
                selected: option.id == selected,
                onTap: () => onChanged(option.id),
              ),
            ),
        ],
      ),
    );
  }
}

class _VisibleWhenSelected extends StatefulWidget {
  const _VisibleWhenSelected({
    super.key,
    required this.selected,
    required this.child,
  });

  final bool selected;
  final Widget child;

  @override
  State<_VisibleWhenSelected> createState() => _VisibleWhenSelectedState();
}

class _VisibleWhenSelectedState extends State<_VisibleWhenSelected> {
  @override
  void initState() {
    super.initState();
    if (!widget.selected) return;
    WidgetsBinding.instance.addPostFrameCallback((_) {
      if (mounted) Scrollable.ensureVisible(context, alignment: 0.5);
    });
  }

  @override
  Widget build(BuildContext context) => widget.child;
}

class _Setup extends ConsumerWidget {
  const _Setup({required this.settings});

  final NearSettings settings;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final ui = context.ui;
    final today = todayKey(
      ref.watch(profileTimeZoneProvider),
      now: ref.watch(clockProvider)(),
    );
    if (settings.tooYoungOn(today)) {
      return const UiEmptyState(message: 'This is only for people 18 and over');
    }
    return ListView(
      padding: const EdgeInsets.all(UiSpace.s4),
      children: [
        UiText(
          'Find people with your habits',
          size: UiTextSize.lg,
          weight: UiWeight.bold,
          color: ui.textHeading,
        ),
        const SizedBox(height: UiSpace.s1),
        UiText(
          'People who turn this on can see your name, city, streak and public habits. Turn it off any time.',
          size: UiTextSize.sm,
          color: ui.textMuted,
        ),
        const SizedBox(height: UiSpace.s6),
        NearSetupForm(settings: settings, submitLabel: 'Turn on'),
      ],
    );
  }
}
