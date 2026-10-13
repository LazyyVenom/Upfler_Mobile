import 'package:font_awesome_flutter/font_awesome_flutter.dart';

class NavDestination {
  const NavDestination({
    required this.title,
    required this.path,
    required this.icon,
    this.tabLabel,
    this.isPrimary = false,
    this.showsUnreadCount = false,
  });

  final String title;
  final String path;
  final FaIconData icon;
  final String? tabLabel;
  final bool isPrimary;
  final bool showsUnreadCount;

  String get shortTitle => tabLabel ?? title;
}

const notificationsPath = '/notifications';

const navDestinations = <NavDestination>[
  NavDestination(
    title: 'Home',
    path: '/home',
    icon: FontAwesomeIcons.house,
    isPrimary: true,
  ),
  NavDestination(
    title: 'Your Habits',
    tabLabel: 'Habits',
    path: '/habits',
    icon: FontAwesomeIcons.leaf,
    isPrimary: true,
  ),
  NavDestination(
    title: 'Tasks',
    path: '/tasks',
    icon: FontAwesomeIcons.listCheck,
    isPrimary: true,
  ),
  NavDestination(
    title: 'Notifications',
    path: notificationsPath,
    icon: FontAwesomeIcons.bell,
    showsUnreadCount: true,
  ),
  NavDestination(
    title: 'Saved',
    path: '/saved',
    icon: FontAwesomeIcons.bookmark,
  ),
  NavDestination(
    title: 'Progress',
    path: '/progress',
    icon: FontAwesomeIcons.chartLine,
  ),
  NavDestination(
    title: 'Timer',
    path: '/timer',
    icon: FontAwesomeIcons.clock,
    isPrimary: true,
  ),
  NavDestination(
    title: 'Learnings',
    path: '/learnings',
    icon: FontAwesomeIcons.lightbulb,
  ),
  NavDestination(title: 'Pets', path: '/pets', icon: FontAwesomeIcons.paw),
  NavDestination(
    title: 'Treasures',
    path: '/treasures',
    icon: FontAwesomeIcons.gem,
  ),
  NavDestination(
    title: 'You',
    path: '/you',
    icon: FontAwesomeIcons.user,
    isPrimary: true,
  ),
];

final primaryNavDestinations = [
  for (final destination in navDestinations)
    if (destination.isPrimary) destination,
];

final moreNavDestinations = [
  for (final destination in navDestinations)
    if (!destination.isPrimary) destination,
];

bool matchesLocation(String location, String path) {
  return location == path || location.startsWith('$path/');
}
