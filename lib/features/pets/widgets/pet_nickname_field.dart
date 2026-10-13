import 'package:flutter/material.dart';
import 'package:font_awesome_flutter/font_awesome_flutter.dart';
import 'package:upfler_mobile/shared/theme/ui_colors.dart';
import 'package:upfler_mobile/shared/widgets/ui_input.dart';
import 'package:upfler_mobile/shared/widgets/ui_pressable.dart';
import 'package:upfler_mobile/shared/widgets/ui_text_style.dart';

class PetNicknameField extends StatefulWidget {
  const PetNicknameField({
    required this.nickname,
    required this.onSave,
    super.key,
  });

  final String nickname;
  final ValueChanged<String> onSave;

  @override
  State<PetNicknameField> createState() => _PetNicknameFieldState();
}

class _PetNicknameFieldState extends State<PetNicknameField> {
  late final TextEditingController _controller = TextEditingController(
    text: widget.nickname,
  );
  bool _editing = false;

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  void _startEditing() {
    _controller.text = widget.nickname;
    setState(() => _editing = true);
  }

  void _save() {
    final nickname = _controller.text.trim();
    setState(() => _editing = false);
    if (nickname.isEmpty || nickname == widget.nickname) {
      return;
    }
    widget.onSave(nickname);
  }

  @override
  Widget build(BuildContext context) {
    final ui = context.ui;
    if (_editing) {
      return UiInput(
        controller: _controller,
        maxLength: 40,
        size: UiInputSize.sm,
        textInputAction: TextInputAction.done,
        onSubmitted: (_) => _save(),
      );
    }
    return UiPressable(
      onTap: _startEditing,
      builder: (context, pressed) => Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          Flexible(
            child: Text(
              widget.nickname,
              maxLines: 1,
              overflow: TextOverflow.ellipsis,
              style: uiTextStyle(
                context,
                fontSize: 20,
                lineHeight: 28,
                color: ui.textHeading,
                fontWeight: FontWeight.w800,
              ),
            ),
          ),
          const SizedBox(width: 8),
          FaIcon(FontAwesomeIcons.pen, size: 11, color: ui.textFaded),
        ],
      ),
    );
  }
}
