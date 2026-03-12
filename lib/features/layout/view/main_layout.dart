import 'package:flutter/material.dart';
import 'package:univsystem/features/Students/views/students_page.dart';
import 'package:univsystem/features/DownloadSubjects/views/download_subjects_page.dart';
import 'package:univsystem/features/archive_records/view/archive_records_home_page.dart';
import 'package:univsystem/features/higher_year_requests/views/higher_year_requests_page.dart';
import 'package:univsystem/features/student_archives/views/add_student_archive_page.dart';
import 'package:univsystem/features/student_archives/views/student_archives_page.dart';
import '../widgets/sidebar.dart';

class MainLayout extends StatefulWidget {
  const MainLayout({super.key});

  @override
  State<MainLayout> createState() => _MainLayoutState();
}

class _MainLayoutState extends State<MainLayout> {
  AppPage _currentPage = AppPage.students;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Row(
        children: [
          Sidebar(
            onSelect: (page) {
              setState(() => _currentPage = page);
            },
          ),
          Expanded(child: _buildPage()),
        ],
      ),
    );
  }

  Widget _buildPage() {
    switch (_currentPage) {
      case AppPage.students:
        return const StudentsPage();

      case AppPage.downloadSubjects:
        return const DownloadSubjectsPage();

      case AppPage.higherYearRequests:
        return const HigherYearRequestsPage(); // 👈 السجل

      case AppPage.archive:
        return const StudentArchivesPage();

      case AppPage.archiveRecords:
        return const ArchiveRecordsHomePage();

      case AppPage.settings:
        return const _ComingSoonPage(title: 'الإعدادات');
    }
  }
}

class _ComingSoonPage extends StatelessWidget {
  final String title;
  const _ComingSoonPage({required this.title});

  @override
  Widget build(BuildContext context) {
    return Center(
      child: Text(
        '$title (قريبًا)',
        style: const TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
      ),
    );
  }
}
