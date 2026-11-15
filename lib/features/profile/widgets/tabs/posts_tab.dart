import 'package:flutter/material.dart';
import 'package:upfler_mobile/features/social/widgets/user_posts_list.dart';
import 'package:upfler_mobile/shared/widgets/ui_widgets.dart';

class PostsTab extends StatelessWidget {
  const PostsTab({super.key, required this.username});

  final String username;

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.fromLTRB(
        UiSpace.s4,
        UiSpace.s4,
        UiSpace.s4,
        UiSpace.s6,
      ),
      child: UserPostsList(username: username),
    );
  }
}
