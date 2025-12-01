import 'package:flutter/material.dart';
import 'code_controller.dart';

/// Simple keyboard toolbar with common code characters
class CodeKeyboardToolbar extends StatelessWidget {
  final CodeController controller;
  final FocusNode? focusNode;
  final Color? backgroundColor;
  final double height;

  const CodeKeyboardToolbar({
    Key? key,
    required this.controller,
    this.focusNode,
    this.backgroundColor,
    this.height = 48,
  }) : super(key: key);

  @override
  Widget build(BuildContext context) {
    final bgColor = backgroundColor ?? const Color(0xFF2D2D2D);

    return Container(
      height: height,
      decoration: BoxDecoration(
        color: bgColor,
        border: Border(
          top: BorderSide(
            color: Colors.grey[800]!,
            width: 0.5,
          ),
        ),
      ),
      child: Row(
        children: [
          Expanded(
            child: ListView(
              scrollDirection: Axis.horizontal,
              padding: const EdgeInsets.symmetric(horizontal: 8),
              children: [
                _btn('()', '()', -1),
                const SizedBox(width: 6),
                _btn('[]', '[]', -1),
                const SizedBox(width: 6),
                _btn('{}', '{}', -1),
                const SizedBox(width: 6),
                _btn('<>', '<>', -1),
                const SizedBox(width: 6),
                _btn('""', '""', -1),
                const SizedBox(width: 6),
                _btn("''", "''", -1),
                const SizedBox(width: 6),
                _btn(';', ';', 0),
                const SizedBox(width: 6),
                _btn(':', ':', 0),
                const SizedBox(width: 6),
                _btn('=', '=', 0),
                const SizedBox(width: 6),
                _btn('/', '/', 0),
                const SizedBox(width: 6),
                _btn('#', '#', 0),
                const SizedBox(width: 6),
                _btn('.', '.', 0),
                const SizedBox(width: 6),
                _btn('_', '_', 0),
                const SizedBox(width: 6),
                _btn('-', '-', 0),
                const SizedBox(width: 6),
                _btn('+', '+', 0),
                const SizedBox(width: 6),
                _btn('*', '*', 0),
              ],
            ),
          ),
          _actionBtn(Icons.keyboard_tab_rounded, () {
            controller.insertTextAtCursor('  ');
          }),
          if (focusNode != null)
            _actionBtn(Icons.keyboard_hide_rounded, () {
              focusNode!.unfocus();
            }),
        ],
      ),
    );
  }

  Widget _btn(String label, String text, int offset) {
    return Material(
      color: Colors.transparent,
      child: InkWell(
        onTap: () => controller.insertTextAtCursor(text, cursorOffset: offset),
        borderRadius: BorderRadius.circular(6),
        child: Container(
          padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 8),
          decoration: BoxDecoration(
            color: Colors.grey[800],
            borderRadius: BorderRadius.circular(6),
            border: Border.all(color: Colors.grey[700]!, width: 1),
          ),
          child: Text(
            label,
            style: const TextStyle(
              fontSize: 13,
              fontWeight: FontWeight.w600,
              color: Colors.white,
              fontFamily: 'monospace',
            ),
          ),
        ),
      ),
    );
  }

  Widget _actionBtn(IconData icon, VoidCallback onPressed) {
    return Material(
      color: Colors.transparent,
      child: InkWell(
        onTap: onPressed,
        child: SizedBox(
          width: 48,
          height: 48,
          child: Icon(icon, color: Colors.white70, size: 22),
        ),
      ),
    );
  }
}