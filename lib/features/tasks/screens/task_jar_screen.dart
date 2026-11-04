import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:upfler_mobile/features/tasks/providers/tasks_provider.dart';
import 'package:upfler_mobile/features/tasks/widgets/task_jar.dart';
import 'package:upfler_mobile/shared/theme/ui.dart';
import 'package:upfler_mobile/shared/widgets/ui_app_bar.dart';
import 'package:upfler_mobile/shared/widgets/ui_page.dart';

class TaskJarScreen extends ConsumerStatefulWidget {
  const TaskJarScreen({super.key});

  @override
  ConsumerState<TaskJarScreen> createState() => _TaskJarScreenState();
}

class _TaskJarScreenState extends ConsumerState<TaskJarScreen> {
  @override
  void initState() {
    super.initState();
    WidgetsBinding.instance.addPostFrameCallback((_) {
      if (mounted) {
        ref.read(tasksProvider.notifier).fetchStats();
      }
    });
  }

  @override
  Widget build(BuildContext context) {
    return UiPage(
      appBar: const UiAppBar(title: 'Task Jar'),
      onRefresh: () => ref.read(tasksProvider.notifier).fetchStats(),
      body: ListView(
        physics: const AlwaysScrollableScrollPhysics(),
        padding: const EdgeInsets.all(UiSpace.s4),
        children: const [TaskJar(heading: 'Current jar')],
      ),
    );
  }
}
