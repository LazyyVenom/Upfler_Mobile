import 'package:flutter/material.dart';
import 'package:font_awesome_flutter/font_awesome_flutter.dart';

import '../theme/ui_colors.dart';
import 'bottom_nav_item.dart';
import 'nav_destinations.dart';
import 'side_bar_item.dart';

class AppShell extends StatelessWidget {
  const AppShell({
    super.key,
    required this.location,
    required this.onNavigate,
    required this.child,
    this.unreadCount = 0,
    this.profile,
  });

  static const double tabletBreakpoint = 840;
  static const double railWidth = 272;

  final String location;
  final ValueChanged<String> onNavigate;
  final Widget child;
  final int unreadCount;
  final Widget? profile;

  @override
  Widget build(BuildContext context) {
    return LayoutBuilder(
      builder: (context, constraints) {
        if (constraints.maxWidth >= tabletBreakpoint) {
          return _TabletShell(
            location: location,
            onNavigate: onNavigate,
            unreadCount: unreadCount,
            profile: profile,
            child: child,
          );
        }
        return _PhoneShell(
          location: location,
          onNavigate: onNavigate,
          unreadCount: unreadCount,
          child: child,
        );
      },
    );
  }
}

class _PhoneShell extends StatelessWidget {
  const _PhoneShell({
    required this.location,
    required this.onNavigate,
    required this.unreadCount,
    required this.child,
  });

  final String location;
  final ValueChanged<String> onNavigate;
  final int unreadCount;
  final Widget child;

  @override
  Widget build(BuildContext context) {
    return ColoredBox(
      color: context.ui.base,
      child: Column(
        children: [
          Expanded(child: child),
          _BottomNavBar(
            location: location,
            onNavigate: onNavigate,
            unreadCount: unreadCount,
          ),
        ],
      ),
    );
  }
}

class _BottomNavBar extends StatelessWidget {
  const _BottomNavBar({
    required this.location,
    required this.onNavigate,
    required this.unreadCount,
  });

  final String location;
  final ValueChanged<String> onNavigate;
  final int unreadCount;

  bool get _moreActive =>
      moreNavDestinations.any((d) => matchesLocation(location, d.path));

  Future<void> _openMore(BuildContext context) {
    final ui = context.ui;
    return showModalBottomSheet<void>(
      context: context,
      backgroundColor: ui.surface,
      showDragHandle: true,
      shape: const RoundedRectangleBorder(
        borderRadius: BorderRadius.vertical(top: Radius.circular(16)),
      ),
      builder: (sheetContext) {
        return SafeArea(
          child: Padding(
            padding: const EdgeInsets.fromLTRB(12, 0, 12, 12),
            child: Column(
              mainAxisSize: MainAxisSize.min,
              crossAxisAlignment: CrossAxisAlignment.stretch,
              children: [
                for (final destination in moreNavDestinations)
                  Padding(
                    padding: const EdgeInsets.only(bottom: 4),
                    child: SideBarItem(
                      title: destination.title,
                      icon: destination.icon,
                      active: matchesLocation(location, destination.path),
                      count: destination.showsUnreadCount ? unreadCount : 0,
                      onTap: () {
                        Navigator.of(sheetContext).pop();
                        onNavigate(destination.path);
                      },
                    ),
                  ),
              ],
            ),
          ),
        );
      },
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
          height: 60,
          child: Row(
            children: [
              for (final destination in primaryNavDestinations)
                BottomNavItem(
                  title: destination.shortTitle,
                  icon: destination.icon,
                  active: matchesLocation(location, destination.path),
                  onTap: () => onNavigate(destination.path),
                ),
              BottomNavItem(
                title: 'More',
                icon: FontAwesomeIcons.ellipsis,
                active: _moreActive,
                onTap: () => _openMore(context),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

class _TabletShell extends StatelessWidget {
  const _TabletShell({
    required this.location,
    required this.onNavigate,
    required this.unreadCount,
    required this.profile,
    required this.child,
  });

  final String location;
  final ValueChanged<String> onNavigate;
  final int unreadCount;
  final Widget? profile;
  final Widget child;

  @override
  Widget build(BuildContext context) {
    final ui = context.ui;
    return ColoredBox(
      color: ui.base,
      child: SafeArea(
        child: Padding(
          padding: const EdgeInsets.all(12),
          child: Row(
            children: [
              SizedBox(
                width: AppShell.railWidth,
                child: _SidebarRail(
                  location: location,
                  onNavigate: onNavigate,
                  unreadCount: unreadCount,
                  profile: profile,
                ),
              ),
              const SizedBox(width: 12),
              Expanded(child: child),
            ],
          ),
        ),
      ),
    );
  }
}

class _SidebarRail extends StatelessWidget {
  const _SidebarRail({
    required this.location,
    required this.onNavigate,
    required this.unreadCount,
    required this.profile,
  });

  final String location;
  final ValueChanged<String> onNavigate;
  final int unreadCount;
  final Widget? profile;

  @override
  Widget build(BuildContext context) {
    final ui = context.ui;
    return DecoratedBox(
      decoration: BoxDecoration(
        color: ui.surface,
        borderRadius: BorderRadius.circular(16),
        border: Border.all(color: ui.border),
      ),
      child: ClipRRect(
        borderRadius: BorderRadius.circular(16),
        child: Column(
          children: [
            DecoratedBox(
              decoration: BoxDecoration(
                border: Border(bottom: BorderSide(color: ui.border)),
              ),
              child: Padding(
                padding: const EdgeInsets.symmetric(
                  horizontal: 20,
                  vertical: 16,
                ),
                child: Align(
                  alignment: Alignment.centerLeft,
                  child: Text(
                    'Upfler',
                    style: TextStyle(
                      fontSize: 18,
                      fontWeight: FontWeight.w800,
                      letterSpacing: 0.5,
                      color: ui.textHeading,
                    ),
                  ),
                ),
              ),
            ),
            Expanded(
              child: ListView(
                padding: const EdgeInsets.symmetric(
                  horizontal: 12,
                  vertical: 4,
                ),
                children: [
                  for (final destination in navDestinations)
                    Padding(
                      padding: const EdgeInsets.only(bottom: 4),
                      child: SideBarItem(
                        title: destination.title,
                        icon: destination.icon,
                        active: matchesLocation(location, destination.path),
                        count: destination.showsUnreadCount ? unreadCount : 0,
                        onTap: () => onNavigate(destination.path),
                      ),
                    ),
                ],
              ),
            ),
            if (profile != null)
              DecoratedBox(
                decoration: BoxDecoration(
                  border: Border(top: BorderSide(color: ui.border)),
                ),
                child: Padding(
                  padding: const EdgeInsets.all(12),
                  child: profile,
                ),
              ),
          ],
        ),
      ),
    );
  }
}
