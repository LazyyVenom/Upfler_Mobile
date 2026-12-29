import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:upfler_mobile/core/api/api_error.dart';
import 'package:upfler_mobile/features/near/data/near_repository.dart';
import 'package:upfler_mobile/features/near/models/near.dart';
import 'package:upfler_mobile/shared/theme/ui.dart';
import 'package:upfler_mobile/shared/widgets/ui_empty_state.dart';
import 'package:upfler_mobile/shared/widgets/ui_pressable.dart';
import 'package:upfler_mobile/shared/widgets/ui_search_input.dart';
import 'package:upfler_mobile/shared/widgets/ui_sheet.dart';
import 'package:upfler_mobile/shared/widgets/ui_text.dart';

const citySearchDebounce = Duration(milliseconds: 250);

Future<City?> showCityPicker(BuildContext context) => showUiSheet<City>(
  context,
  title: 'City',
  builder: (_) => const _CityPicker(),
);

class _CityPicker extends ConsumerStatefulWidget {
  const _CityPicker();

  @override
  ConsumerState<_CityPicker> createState() => _CityPickerState();
}

class _CityPickerState extends ConsumerState<_CityPicker> {
  int _request = 0;
  List<City> _cities = const [];
  String? _message;

  Future<void> _search(String value) async {
    final request = ++_request;
    final query = value.trim();
    if (query.isEmpty) {
      setState(() {
        _cities = const [];
        _message = null;
      });
      return;
    }
    List<City> cities = const [];
    String? message;
    try {
      cities = await ref.read(nearRepositoryProvider).searchCities(query);
      if (cities.isEmpty) message = 'Not found. Try the nearest bigger city.';
    } on Object catch (error) {
      message = apiErrorMessage(error, 'Could not search cities');
    }
    if (!mounted || request != _request) return;
    setState(() {
      _cities = cities;
      _message = message;
    });
  }

  @override
  Widget build(BuildContext context) {
    final ui = context.ui;
    final message = _message;
    return Column(
      mainAxisSize: MainAxisSize.min,
      crossAxisAlignment: CrossAxisAlignment.stretch,
      spacing: UiSpace.s2,
      children: [
        UiSearchInput(
          placeholder: 'Search your city',
          autofocus: true,
          debounce: citySearchDebounce,
          onChanged: _search,
        ),
        if (message != null)
          UiEmptyState(message: message, variant: UiEmptyStateVariant.compact),
        for (final city in _cities)
          UiPressable(
            key: ValueKey(city.id),
            onTap: () => Navigator.of(context).pop(city),
            builder: (context, pressed) => Container(
              padding: const EdgeInsets.all(UiSpace.s3),
              color: pressed ? ui.hover : null,
              child: UiText(city.label, size: UiTextSize.sm, color: ui.text),
            ),
          ),
      ],
    );
  }
}
