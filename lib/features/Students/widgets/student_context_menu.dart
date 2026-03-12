import 'package:flutter/material.dart';

class StudentContextMenu extends StatelessWidget {
  const StudentContextMenu({super.key});

  @override
  Widget build(BuildContext context) {
    return MouseRegion(
      cursor: SystemMouseCursors.click, // 👈 هون بالضبط
      child: GestureDetector(
        onTapDown: (details) async {
          final position = details.globalPosition;

          await showMenu(
            context: context,
            position: RelativeRect.fromLTRB(
              position.dx,
              position.dy,
              position.dx,
              position.dy,
            ),
            items: _menuItems(),
          );
        },
        child: const Icon(Icons.more_vert),
      ),
    );
  }

  List<PopupMenuEntry> _menuItems() {
    return [
      _item(Icons.person, 'عرض الملف'),
      const PopupMenuDivider(),
      _item(Icons.pause_circle, 'إيقاف الطالب'),
      _item(Icons.play_circle, 'إلغاء الإيقاف'),
      _item(Icons.block, 'ترقين'),
      _item(Icons.block, 'إلغاء ترقين'),
      _item(Icons.swap_horiz, 'تحويل متماثل'),
    ];
  }

  PopupMenuItem _item(IconData icon, String text) {
    return PopupMenuItem(
      child: Row(
        children: [Icon(icon, size: 20), const SizedBox(width: 10), Text(text)],
      ),
    );
  }
}
