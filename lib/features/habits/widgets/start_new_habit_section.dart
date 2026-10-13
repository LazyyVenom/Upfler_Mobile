import 'dart:async';

import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:font_awesome_flutter/font_awesome_flutter.dart';
import 'package:upfler_mobile/core/api/api_error.dart';
import 'package:upfler_mobile/features/habits/providers/habit_templates_provider.dart';
import 'package:upfler_mobile/features/habits/widgets/habit_take_sheet.dart';
import 'package:upfler_mobile/features/habits/widgets/habit_template_tile.dart';
import 'package:upfler_mobile/features/profile/models/category.dart';
import 'package:upfler_mobile/shared/theme/ui_colors.dart';
import 'package:upfler_mobile/shared/widgets/ui_dropdown.dart';
import 'package:upfler_mobile/shared/widgets/ui_input.dart';
import 'package:upfler_mobile/shared/widgets/ui_text_style.dart';

const _searchDebounce = Duration(milliseconds: 250);

class StartNewHabitSection extends ConsumerStatefulWidget {
  const StartNewHabitSection({super.key});

  @override
  ConsumerState<StartNewHabitSection> createState() =>
      _StartNewHabitSectionState();
}

class _StartNewHabitSectionState extends ConsumerState<StartNewHabitSection> {
  final TextEditingController _search = TextEditingController();
  Timer? _debounce;
  String _categoryId = '';
  HabitTemplateQuery _query = (categoryId: null, searchQuery: null);

  @override
  void dispose() {
    _debounce?.cancel();
    _search.dispose();
    super.dispose();
  }

  void _scheduleQuery() {
    _debounce?.cancel();
    _debounce = Timer(_searchDebounce, () {
      if (!mounted) {
        return;
      }
      final trimmed = _search.text.trim();
      setState(() {
        _query = (
          categoryId: _categoryId.isEmpty ? null : _categoryId,
          searchQuery: trimmed.isEmpty ? null : trimmed,
        );
      });
    });
  }

  @override
  Widget build(BuildContext context) {
    final ui = context.ui;
    final categories = ref.watch(habitCategoriesProvider);
    final templates = ref.watch(habitTemplateSearchProvider(_query));
    final categoryOptions = [
      const UiDropdownOption<String>(value: '', label: 'All categories'),
      for (final c in categories.value ?? const <Category>[])
        UiDropdownOption<String>(value: c.id, label: c.name),
    ];

    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      spacing: 10,
      children: [
        UiInput(
          controller: _search,
          size: UiInputSize.sm,
          hint: 'Search habits...',
          prefix: FaIcon(
            FontAwesomeIcons.magnifyingGlass,
            size: 11,
            color: ui.textMuted,
          ),
          onChanged: (_) => _scheduleQuery(),
        ),
        if (categories.hasValue && categoryOptions.length > 1)
          UiDropdown<String>(
            options: categoryOptions,
            value: _categoryId,
            compact: true,
            onChanged: (value) {
              setState(() => _categoryId = value);
              _scheduleQuery();
            },
          ),
        if (templates.hasError)
          _Note(
            text: apiErrorMessage(templates.error!, 'Failed to load templates'),
            color: ui.danger,
          )
        else if (templates.isLoading && !templates.hasValue)
          _Note(text: 'Loading...', color: ui.textMuted)
        else if ((templates.value ?? const []).isEmpty)
          const _EmptyBox(
            icon: FontAwesomeIcons.compass,
            text: 'No habit templates found.',
          )
        else
          Column(
            spacing: 6,
            children: [
              for (final template in templates.value!)
                HabitTemplateTile(
                  name: template.name,
                  category: template.categoryName,
                  iconUrl: template.iconUrl,
                  onTap: () => showHabitTakeSheet(context, template),
                ),
            ],
          ),
      ],
    );
  }
}

class _Note extends StatelessWidget {
  const _Note({required this.text, required this.color});

  final String text;
  final Color color;

  @override
  Widget build(BuildContext context) {
    return Text(
      text,
      style: uiTextStyle(context, fontSize: 12, lineHeight: 16, color: color),
    );
  }
}

class _EmptyBox extends StatelessWidget {
  const _EmptyBox({required this.icon, required this.text});

  final FaIconData icon;
  final String text;

  @override
  Widget build(BuildContext context) {
    final ui = context.ui;
    return Container(
      padding: const EdgeInsets.all(12),
      decoration: BoxDecoration(
        border: Border.all(color: ui.border),
        borderRadius: BorderRadius.circular(12),
      ),
      child: Column(
        spacing: 6,
        children: [
          FaIcon(icon, size: 12, color: ui.textMuted),
          Text(
            text,
            textAlign: TextAlign.center,
            style: uiTextStyle(
              context,
              fontSize: 12,
              lineHeight: 16,
              color: ui.textMuted,
            ),
          ),
        ],
      ),
    );
  }
}
