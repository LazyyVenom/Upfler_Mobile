import 'package:flutter/material.dart';
import 'package:font_awesome_flutter/font_awesome_flutter.dart';
import 'package:go_router/go_router.dart';

import '../theme/ui.dart';
import '../widgets/ui_toast.dart';
import 'bottom_nav_item.dart';
import 'create_sheet.dart';

class TabDestination {
  const TabDestination({required this.label, required this.icon});

  final String label;
  final FaIconData icon;
}

const double uiTabBarHeight = 60;

const tabDestinations = <TabDestination>[
  TabDestination(label: 'Feed', icon: FontAwesomeIcons.house),
  TabDestination(label: 'Today', icon: FontAwesomeIcons.listCheck),
  TabDestination(label: 'Focus', icon: FontAwesomeIcons.clock),
  TabDestination(label: 'You', icon: FontAwesomeIcons.user),
];

class UiTabShell extends StatelessWidget {
  const UiTabShell({super.key, required this.navigationShell, this.banner});

  final StatefulNavigationShell navigationShell;
  final Widget? banner;

  void _select(BuildContext context, int index) {
    if (index == 1 && navigationShell.currentIndex == 1) {
      final router = GoRouter.of(context);
      while (router.canPop()) {
        router.pop();
      }
      return;
    }
    navigationShell.goBranch(
      index,
      initialLocation: index == navigationShell.currentIndex,
    );
  }

  @override
  Widget build(BuildContext context) {
    final onFeed = navigationShell.currentIndex == 0;
    return PopScope(
      canPop: onFeed,
      onPopInvokedWithResult: (didPop, _) {
        if (!didPop && !onFeed) {
          navigationShell.goBranch(0);
        }
      },
      child: UiTabScaffold(
        currentIndex: navigationShell.currentIndex,
        onSelect: (index) => _select(context, index),
        onCreate: () => showCreateSheet(context),
        banner: banner,
        child: navigationShell,
      ),
    );
  }
}

class UiTabScaffold extends StatelessWidget {
  const UiTabScaffold({
    super.key,
    required this.currentIndex,
    required this.onSelect,
    required this.onCreate,
    required this.child,
    this.banner,
  });

  final int currentIndex;
  final ValueChanged<int> onSelect;
  final VoidCallback onCreate;
  final Widget child;
  final Widget? banner;

  @override
  Widget build(BuildContext context) {
    final media = MediaQuery.of(context);
    final keyboardUp = media.viewInsets.bottom > 0;
    return Material(
      type: MaterialType.transparency,
      child: ColoredBox(
        color: context.ui.base,
        child: Padding(
          padding: EdgeInsets.only(bottom: media.viewInsets.bottom),
          child: Column(
            children: [
              Expanded(
                child: MediaQuery(
                  data: media.copyWith(
                    padding: media.padding.copyWith(bottom: 0),
                    viewPadding: media.viewPadding.copyWith(bottom: 0),
                    viewInsets: media.viewInsets.copyWith(bottom: 0),
                  ),
                  child: Stack(
                    children: [
                      Positioned.fill(child: child),
                      if (banner != null)
                        Positioned(
                          left: UiSpace.s4,
                          right: UiSpace.s4,
                          bottom: UiSpace.s3,
                          child: banner!,
                        ),
                    ],
                  ),
                ),
              ),
              if (!keyboardUp)
                UiToastInset(
                  height: uiTabBarHeight,
                  child: _TabBar(
                    currentIndex: currentIndex,
                    onSelect: onSelect,
                    onCreate: onCreate,
                  ),
                ),
            ],
          ),
        ),
      ),
    );
  }
}

class _TabBar extends StatelessWidget {
  const _TabBar({
    required this.currentIndex,
    required this.onSelect,
    required this.onCreate,
  });

  final int currentIndex;
  final ValueChanged<int> onSelect;
  final VoidCallback onCreate;

  Widget _item(int index) {
    final tab = tabDestinations[index];
    return BottomNavItem(
      title: tab.label,
      icon: tab.icon,
      active: index == currentIndex,
      onTap: () => onSelect(index),
    );
  }

  @override
  Widget build(BuildContext context) {
    final ui = context.ui;
    return DecoratedBox(
      decoration: BoxDecoration(
        color: ui.surface,
        border: Border(top: BorderSide(color: ui.border)),
      ),
      child: SafeArea(
        top: false,
        child: SizedBox(
          height: uiTabBarHeight,
          child: Row(
            children: [
              _item(0),
              _item(1),
              Expanded(child: _CreateButton(onTap: onCreate)),
              _item(2),
              _item(3),
            ],
          ),
        ),
      ),
    );
  }
}

class _CreateButton extends StatelessWidget {
  const _CreateButton({required this.onTap});

  static const double size = 44;

  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    final ui = context.ui;
    return Center(
      child: Semantics(
        button: true,
        label: 'Create',
        excludeSemantics: true,
        child: GestureDetector(
          behavior: HitTestBehavior.opaque,
          onTap: onTap,
          child: Container(
            key: const Key('tab-create'),
            width: size,
            height: size,
            decoration: BoxDecoration(color: ui.accent, shape: BoxShape.circle),
            alignment: Alignment.center,
            child: FaIcon(
              FontAwesomeIcons.plus,
              size: UiIconSize.xl,
              color: ui.accentContrast,
            ),
          ),
        ),
      ),
    );
  }
}
