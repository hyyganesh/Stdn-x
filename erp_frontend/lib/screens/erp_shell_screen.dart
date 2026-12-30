import 'package:flutter/material.dart';
import 'package:flutter/services.dart';

import '../services/erp_auth_service.dart';
import 'erp_login_screen.dart';

/// Enterprise Campus ERP workspace with all 12 management modules.
class ErpShellScreen extends StatefulWidget {
  const ErpShellScreen({super.key, required this.user});
  final ErpUser user;

  @override
  State<ErpShellScreen> createState() => _ErpShellScreenState();
}

class _ErpShellScreenState extends State<ErpShellScreen> {
  int _selectedModule = 0;

  // Demo in-memory student records for CRUD demonstration
  final List<Map<String, String>> _demoStudents = [
    {'id': '24SDT1001', 'name': 'Demo Student (CSE)', 'dept': 'CSE', 'sem': 'IV'},
    {'id': '24SDT1002', 'name': 'Demo Student (ECE)', 'dept': 'ECE', 'sem': 'IV'},
    {'id': '24SDT1003', 'name': 'Demo Student (IT)', 'dept': 'IT', 'sem': 'II'},
  ];

  static const _modules = [
    ('Overview & Analytics', Icons.dashboard_rounded),
    ('1. Student Database (CRUD)', Icons.school_rounded),
    ('2. Faculty Database', Icons.badge_rounded),
    ('3. Departments & Branches', Icons.apartment_rounded),
    ('4. Years, Semesters & Sections', Icons.layers_rounded),
    ('5. Daily Attendance', Icons.fact_check_rounded),
    ('6. Attendance Reports', Icons.bar_chart_rounded),
    ('7. Exams & Results', Icons.grade_rounded),
    ('8. Fee Management', Icons.payments_rounded),
    ('9. Timetable Management', Icons.calendar_month_rounded),
    ('10. Announcements & Alerts', Icons.campaign_rounded),
    ('11. Account Management', Icons.manage_accounts_rounded),
    ('12. Exportable Reports', Icons.download_rounded),
  ];

  void _addDemoStudent() {
    final nextNum = 1004 + _demoStudents.length;
    setState(() {
      _demoStudents.add({
        'id': '24SDT$nextNum',
        'name': 'New Demo Student $nextNum',
        'dept': 'CSE',
        'sem': 'II',
      });
    });
  }

  Widget _buildBody() {
    if (_selectedModule == 0) {
      return ListView(
        padding: const EdgeInsets.all(20),
        children: [
          Text(
            'Welcome, ${widget.user.fullName} (${widget.user.role.toUpperCase()})',
            style: const TextStyle(fontSize: 22, fontWeight: FontWeight.w800),
          ),
          const SizedBox(height: 4),
          const Text('Connected to shared SDTn-X architecture • Demo Data'),
          const SizedBox(height: 20),
          Wrap(
            spacing: 12,
            runSpacing: 12,
            children: const [
              _KpiBox('Total Students (Demo)', '1,240', Icons.school_rounded),
              _KpiBox('Faculty Members', '86', Icons.badge_rounded),
              _KpiBox('Departments', '5', Icons.apartment_rounded),
              _KpiBox('Avg Attendance', '84.2%', Icons.fact_check_rounded),
              _KpiBox('Fee Collection', '91.4%', Icons.payments_rounded),
            ],
          ),
        ],
      );
    }

    if (_selectedModule == 1) {
      return Padding(
        padding: const EdgeInsets.all(20),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                const Text(
                  'Student Database (CRUD Demo)',
                  style: TextStyle(fontSize: 18, fontWeight: FontWeight.w700),
                ),
                FilledButton.icon(
                  onPressed: _addDemoStudent,
                  icon: const Icon(Icons.add),
                  label: const Text('Add Student'),
                ),
              ],
            ),
            const SizedBox(height: 12),
            Expanded(
              child: ListView.separated(
                itemCount: _demoStudents.length,
                separatorBuilder: (_, __) => const SizedBox(height: 8),
                itemBuilder: (ctx, i) {
                  final s = _demoStudents[i];
                  return Card(
                    child: ListTile(
                      title: Text('${s['id']} • ${s['name']}'),
                      subtitle: Text('Dept: ${s['dept']} • Semester: ${s['sem']}'),
                      trailing: IconButton(
                        icon: const Icon(Icons.delete_outline),
                        onPressed: () => setState(() => _demoStudents.removeAt(i)),
                      ),
                    ),
                  );
                },
              ),
            ),
          ],
        ),
      );
    }

    if (_selectedModule == 12) {
      const csvSample =
          'student_id,name,department,attendance_pct\n24SDT1001,Demo Student (CSE),CSE,86%';
      return Padding(
        padding: const EdgeInsets.all(20),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            const Text(
              'Exportable College Reports (CSV Demo)',
              style: TextStyle(fontSize: 18, fontWeight: FontWeight.w700),
            ),
            const SizedBox(height: 12),
            Card(
              child: Padding(
                padding: const EdgeInsets.all(16),
                child: SelectableText(csvSample),
              ),
            ),
            const SizedBox(height: 12),
            FilledButton.icon(
              onPressed: () {
                Clipboard.setData(const ClipboardData(text: csvSample));
                ScaffoldMessenger.of(context).showSnackBar(
                  const SnackBar(content: Text('CSV report copied to clipboard.')),
                );
              },
              icon: const Icon(Icons.copy),
              label: const Text('Copy CSV Report'),
            ),
          ],
        ),
      );
    }

    final (title, icon) = _modules[_selectedModule];
    return Center(
      child: Card(
        margin: const EdgeInsets.all(24),
        child: Padding(
          padding: const EdgeInsets.all(28),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              Icon(icon, size: 42, color: const Color(0xFF0A2540)),
              const SizedBox(height: 12),
              Text(
                title,
                style: const TextStyle(fontSize: 18, fontWeight: FontWeight.w700),
              ),
              const SizedBox(height: 6),
              Text(
                'Authorized for ${widget.user.role.toUpperCase()} • Connected to shared /api/v1/erp/* endpoints.',
                textAlign: TextAlign.center,
              ),
            ],
          ),
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    final isWide = MediaQuery.sizeOf(context).width >= 900;

    final nav = ListView.builder(
      itemCount: _modules.length,
      itemBuilder: (ctx, idx) {
        final (label, icon) = _modules[idx];
        return ListTile(
          selected: _selectedModule == idx,
          leading: Icon(icon),
          title: Text(label, style: const TextStyle(fontSize: 13.5)),
          onTap: () {
            setState(() => _selectedModule = idx);
            if (!isWide) Navigator.of(context).pop();
          },
        );
      },
    );

    return Scaffold(
      appBar: AppBar(
        title: Text('SDTn-X Campus ERP • ${_modules[_selectedModule].$1}'),
        actions: [
          IconButton(
            tooltip: 'Sign Out',
            icon: const Icon(Icons.logout_rounded),
            onPressed: () {
              Navigator.of(context).pushReplacement(
                MaterialPageRoute(builder: (_) => const ErpLoginScreen()),
              );
            },
          ),
        ],
      ),
      drawer: isWide ? null : Drawer(child: nav),
      body: Row(
        children: [
          if (isWide) SizedBox(width: 260, child: Material(child: nav)),
          Expanded(child: _buildBody()),
        ],
      ),
    );
  }
}

class _KpiBox extends StatelessWidget {
  const _KpiBox(this.label, this.value, this.icon);
  final String label;
  final String value;
  final IconData icon;

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      width: 210,
      child: Card(
        child: Padding(
          padding: const EdgeInsets.all(16),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Icon(icon, color: const Color(0xFF0A2540)),
              const SizedBox(height: 8),
              Text(value,
                  style: const TextStyle(
                      fontSize: 22, fontWeight: FontWeight.w800)),
              Text(label, style: const TextStyle(color: Colors.black54)),
            ],
          ),
        ),
      ),
    );
  }
}
