import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:univsystem/features/Auth/cubit/auth_cubit.dart';

/// الصفحات المتاحة بالسايدبار
enum AppPage {
  students,
  downloadSubjects,
  higherYearRequests, // 👈 جديد
  archive,
  archiveRecords,
  settings,
}

class Sidebar extends StatelessWidget {
  final ValueChanged<AppPage> onSelect;

  const Sidebar({super.key, required this.onSelect});

  @override
  Widget build(BuildContext context) {
    return Container(
      width: 240,
      color: Colors.white,
      child: Column(
        children: [
          const SizedBox(height: 40),

          const Text(
            'University System',
            style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
          ),

          const Divider(),

          _item(
            icon: Icons.school,
            title: 'سجل الطلاب',
            onTap: () => onSelect(AppPage.students),
          ),

          _item(
            icon: Icons.assignment,
            title: 'تنزيل مواد',
            onTap: () => onSelect(AppPage.downloadSubjects),
          ),

          _item(
            icon: Icons.list_alt,
            title: 'سجل طلبات تنزيل المواد',
            onTap: () => onSelect(AppPage.higherYearRequests),
          ),

          _item(
            icon: Icons.book,
            title: 'الارشفة',
            onTap: () => onSelect(AppPage.archive),
          ),

          _item(
            icon: Icons.library_books,
            title: 'سجلات الأرشيف',
            onTap: () => onSelect(AppPage.archiveRecords),
          ),

          _item(
            icon: Icons.settings,
            title: 'الإعدادات',
            onTap: () => onSelect(AppPage.settings),
          ),

          const Spacer(),

          const Divider(),

          ListTile(
            leading: const Icon(Icons.logout, color: Colors.red),
            title: const Text(
              'تسجيل الخروج',
              style: TextStyle(color: Colors.red),
            ),
            onTap: () {
              context.read<AuthCubit>().logout();
            },
          ),

          const SizedBox(height: 12),
        ],
      ),
    );
  }

  Widget _item({
    required IconData icon,
    required String title,
    required VoidCallback onTap,
  }) {
    return ListTile(leading: Icon(icon), title: Text(title), onTap: onTap);
  }
}
