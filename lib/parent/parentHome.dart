import 'dart:ui'; // ✅ للـ blur
import 'package:flutter/material.dart';
import '../common/colorStyle.dart';
import '../common/settings.dart';
import '../common/help.dart';

import 'trackChild.dart';
import 'notifications.dart';
import 'contactUs.dart';
import 'addStudent.dart';

class ParentHomeScreen extends StatefulWidget {
  const ParentHomeScreen({super.key});

  @override
  State<ParentHomeScreen> createState() => _ParentHomeScreenState();
}

class _ParentHomeScreenState extends State<ParentHomeScreen> {
  final List<StudentInfo> _students = [
    StudentInfo(name: "ABDULAZIZ", grade: "GRADE 2", status: "ARRIVED TO SCHOOL"),
    StudentInfo(name: "SARA", grade: "GRADE 5", status: "ON THE WAY"),
  ];

  int _currentStudentIndex = 0;
  int _selectedTab = 0;

  StudentInfo get _currentStudent => _students[_currentStudentIndex];

  void _nextStudent() {
    if (_students.isEmpty) return;
    if (_currentStudentIndex >= _students.length - 1) return;
    setState(() => _currentStudentIndex++);
  }

  void _prevStudent() {
    if (_students.isEmpty) return;
    if (_currentStudentIndex <= 0) return;
    setState(() => _currentStudentIndex--);
  }

  /// ✅ Dialog Popup (نفس الفنكشن) لكن Design صار Glass + Gradient + Blur
  void _openEditSheet() {
    if (_students.isEmpty) return;

    final nameCtrl = TextEditingController(text: _currentStudent.name);
    final gradeCtrl = TextEditingController(text: _currentStudent.grade);

    showDialog(
      context: context,
      barrierDismissible: true,
      barrierColor: Colors.black.withOpacity(0.22), // ✅ خلفية ألطف
      builder: (ctx) {
        return Dialog(
          backgroundColor: Colors.transparent,
          insetPadding: const EdgeInsets.symmetric(horizontal: 18, vertical: 24),
          child: ClipRRect(
            borderRadius: BorderRadius.circular(26),
            child: BackdropFilter(
              filter: ImageFilter.blur(sigmaX: 14, sigmaY: 14), // ✅ blur
              child: Container(
                // ✅ Gradient border
                decoration: BoxDecoration(
                  borderRadius: BorderRadius.circular(26),
                  gradient: const LinearGradient(
                    colors: [
                      Color(0xFFB7E3FF),
                      Color(0xFFCFA9FF),
                    ],
                  ),
                  boxShadow: const [
                    BoxShadow(
                      blurRadius: 26,
                      offset: Offset(0, 14),
                      color: Colors.black26,
                    ),
                  ],
                ),
                padding: const EdgeInsets.all(1.6), // سماكة البوردر
                child: Container(
                  padding: const EdgeInsets.all(16),
                  decoration: BoxDecoration(
                    borderRadius: BorderRadius.circular(24),
                    color: Colors.white.withOpacity(0.62), // ✅ glass شفافية
                    border: Border.all(
                      color: Colors.white.withOpacity(0.35),
                      width: 1.0,
                    ),
                  ),
                  child: Column(
                    mainAxisSize: MainAxisSize.min,
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      /// ✅ Header row (عنوان + X)
                      Row(
                        children: [
                          const Icon(Icons.edit, size: 18, color: Color(0xFF2E3A8C)),
                          const SizedBox(width: 8),
                          const Expanded(
                            child: Text(
                              "Update Student Info",
                              style: TextStyle(
                                fontSize: 18,
                                fontWeight: FontWeight.w900,
                                color: Color(0xFF2E3A8C),
                              ),
                            ),
                          ),
                          InkWell(
                            onTap: () => Navigator.pop(ctx),
                            borderRadius: BorderRadius.circular(12),
                            child: Padding(
                              padding: const EdgeInsets.all(6),
                              child: Icon(
                                Icons.close,
                                size: 20,
                                color: Colors.black.withOpacity(0.65),
                              ),
                            ),
                          ),
                        ],
                      ),

                      const SizedBox(height: 12),

                      _sheetLabel("CHANGE NAME"),
                      const SizedBox(height: 8),
                      _sheetInput(nameCtrl, "e.g., Abdulaziz"),

                      const SizedBox(height: 14),

                      _sheetLabel("CHANGE GRADE"),
                      const SizedBox(height: 8),
                      _sheetInput(gradeCtrl, "e.g., Grade 2"),

                      const SizedBox(height: 16),

                      Row(
                        children: [
                          Expanded(
                            child: _sheetButton(
                              text: "CANCEL",
                              isPrimary: false,
                              onTap: () => Navigator.pop(ctx),
                            ),
                          ),
                          const SizedBox(width: 10),
                          Expanded(
                            child: _sheetButton(
                              text: "SAVE",
                              isPrimary: true,
                              onTap: () {
                                final newName = nameCtrl.text.trim();
                                final newGrade = gradeCtrl.text.trim();

                                if (newName.isEmpty || newGrade.isEmpty) {
                                  ScaffoldMessenger.of(context).showSnackBar(
                                    const SnackBar(
                                      content: Text("Name & Grade are required."),
                                    ),
                                  );
                                  return;
                                }

                                setState(() {
                                  _students[_currentStudentIndex] =
                                      _currentStudent.copyWith(
                                    name: newName,
                                    grade: newGrade,
                                  );
                                });

                                Navigator.pop(ctx);
                                ScaffoldMessenger.of(context).showSnackBar(
                                  const SnackBar(content: Text("Saved ✅")),
                                );
                              },
                            ),
                          ),
                        ],
                      ),
                    ],
                  ),
                ),
              ),
            ),
          ),
        );
      },
    );
  }

  void _onTabTapped(int index) => setState(() => _selectedTab = index);

  @override
  Widget build(BuildContext context) {
    const darkTitleColor = Color(0xFF2E3A8C);

    final tabs = <Widget>[
      _buildHomeTab(darkTitleColor),
      const NotificationsScreen(),
      const ContactUsScreen(),
      const HelpScreen(),
      const SettingsScreen(),
    ];

    return Scaffold(
      backgroundColor: Colors.transparent,
      extendBody: true,
      body: Container(
        width: double.infinity,
        height: double.infinity,
        decoration: BoxDecoration(gradient: AppColors.mainGradient),
        child: SafeArea(
          child: IndexedStack(
            index: _selectedTab,
            children: tabs,
          ),
        ),
      ),
      bottomNavigationBar: BottomNavigationBar(
        currentIndex: _selectedTab,
        onTap: _onTabTapped,
        type: BottomNavigationBarType.fixed,
        backgroundColor: Colors.white.withOpacity(0.65),
        selectedItemColor: const Color(0xFF2E3A8C),
        unselectedItemColor: Colors.black54,
        selectedFontSize: 11,
        unselectedFontSize: 10.5,
        selectedLabelStyle: const TextStyle(fontWeight: FontWeight.w900),
        unselectedLabelStyle: const TextStyle(fontWeight: FontWeight.w800),
        items: const [
          BottomNavigationBarItem(icon: Icon(Icons.home), label: "Home"),
          BottomNavigationBarItem(icon: Icon(Icons.notifications_none), label: "Notifications"),
          BottomNavigationBarItem(icon: Icon(Icons.support_agent), label: "Contact Us"),
          BottomNavigationBarItem(icon: Icon(Icons.help_outline), label: "Help"),
          BottomNavigationBarItem(icon: Icon(Icons.settings), label: "Settings"),
        ],
      ),
    );
  }

  Widget _buildHomeTab(Color darkTitleColor) {
    final hasStudents = _students.isNotEmpty;
    final hasPrev = hasStudents && _currentStudentIndex > 0;
    final hasNext = hasStudents && _currentStudentIndex < _students.length - 1;

    return SingleChildScrollView(
      padding: const EdgeInsets.all(18),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              const Spacer(),
              Image.asset(
                'assets/images/logo.png',
                width: 65,
                height: 65,
                fit: BoxFit.contain,
              ),
            ],
          ),

          const SizedBox(height: 6),

          const Text(
            "Welcome Back Parent!",
            style: TextStyle(
              fontSize: 26,
              fontWeight: FontWeight.w900,
              color: Color(0xFF2E3A8C),
            ),
          ),

          const SizedBox(height: 10),

          Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                "DAY: MONDAY",
                style: TextStyle(
                  fontSize: 13.5,
                  fontWeight: FontWeight.w600,
                  color: Colors.black.withOpacity(0.78),
                  letterSpacing: 0.6,
                ),
              ),
              const SizedBox(height: 4),
              Text(
                "DATE: 10/12/2025",
                style: TextStyle(
                  fontSize: 13.5,
                  fontWeight: FontWeight.w600,
                  color: Colors.black.withOpacity(0.78),
                  letterSpacing: 0.6,
                ),
              ),
            ],
          ),

          const SizedBox(height: 18),

          Row(
            children: [
              Expanded(
                child: Text(
                  "Student Card Info:",
                  style: TextStyle(
                    fontSize: 18,
                    fontWeight: FontWeight.w900,
                    color: darkTitleColor,
                  ),
                  overflow: TextOverflow.ellipsis,
                ),
              ),
              const SizedBox(width: 10),
              _miniGlassButton(
                text: "ADD STUDENT",
                icon: Icons.add,
                onPressed: () {
                  Navigator.push(
                    context,
                    MaterialPageRoute(builder: (_) => const AddStudentScreen()),
                  );
                },
              ),
            ],
          ),

          const SizedBox(height: 12),

          Row(
            children: [
              SizedBox(
                width: 38,
                height: 38,
                child: hasPrev
                    ? _arrowPill(icon: Icons.chevron_left, onTap: _prevStudent)
                    : const SizedBox.shrink(),
              ),
              const SizedBox(width: 10),

              Expanded(
                child: _glassCard(
                  child: Stack(
                    children: [
                      Row(
                        children: [
                          Container(
                            width: 58,
                            height: 58,
                            decoration: BoxDecoration(
                              color: Colors.white.withOpacity(0.55),
                              shape: BoxShape.circle,
                            ),
                            child: const Icon(Icons.face, size: 32),
                          ),
                          const SizedBox(width: 12),

                          Expanded(
                            child: hasStudents
                                ? Column(
                                    crossAxisAlignment: CrossAxisAlignment.start,
                                    children: [
                                      Text(
                                        _currentStudent.name,
                                        style: const TextStyle(
                                          fontSize: 20,
                                          fontWeight: FontWeight.w900,
                                          color: Colors.black87,
                                        ),
                                      ),
                                      const SizedBox(height: 3),
                                      Text(
                                        _currentStudent.grade,
                                        style: const TextStyle(
                                          fontWeight: FontWeight.w700,
                                          color: Colors.black87,
                                        ),
                                      ),
                                      const SizedBox(height: 10),
                                      Text(
                                        _currentStudent.status,
                                        style: TextStyle(
                                          fontWeight: FontWeight.w700,
                                          color: Colors.black.withOpacity(0.80),
                                        ),
                                      ),
                                    ],
                                  )
                                : const Text(
                                    "No students yet",
                                    style: TextStyle(
                                      fontWeight: FontWeight.w800,
                                      color: Colors.black87,
                                    ),
                                  ),
                          ),
                        ],
                      ),

                      Positioned(
                        top: 0,
                        right: 0,
                        child: IconButton(
                          icon: const Icon(Icons.edit, size: 22),
                          onPressed: hasStudents ? _openEditSheet : null,
                          padding: EdgeInsets.zero,
                          constraints: const BoxConstraints(),
                        ),
                      ),
                    ],
                  ),
                ),
              ),

              const SizedBox(width: 10),
              SizedBox(
                width: 38,
                height: 38,
                child: hasNext
                    ? _arrowPill(icon: Icons.chevron_right, onTap: _nextStudent)
                    : const SizedBox.shrink(),
              ),
            ],
          ),

          const SizedBox(height: 18),

          Text(
            "Today's Trip Summary:",
            style: TextStyle(
              fontSize: 20,
              fontWeight: FontWeight.w900,
              color: darkTitleColor,
            ),
          ),
          const SizedBox(height: 10),

          _glassCard(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Row(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: const [
                    Expanded(
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(
                            "HOME TO SCHOOL",
                            style: TextStyle(
                              fontWeight: FontWeight.w900,
                              color: Colors.black87,
                            ),
                          ),
                          SizedBox(height: 8),
                          Text(
                            "DEPARTURE: 6:00AM\n"
                            "ARRIVAL: 7:00AM\n"
                            "BUS: #24\n"
                            "DRIVER: AHMAD",
                            style: TextStyle(
                              fontWeight: FontWeight.w700,
                              color: Colors.black87,
                              height: 1.25,
                            ),
                          ),
                        ],
                      ),
                    ),
                    SizedBox(width: 12),
                    Expanded(
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(
                            "SCHOOL TO HOME",
                            style: TextStyle(
                              fontWeight: FontWeight.w900,
                              color: Colors.black87,
                            ),
                          ),
                          SizedBox(height: 8),
                          Text(
                            "DEPARTURE: 12:03PM\n"
                            "ARRIVAL: 12:55PM\n"
                            "BUS: #21\n"
                            "DRIVER: MOHAMMED",
                            style: TextStyle(
                              fontWeight: FontWeight.w700,
                              color: Colors.black87,
                              height: 1.25,
                            ),
                          ),
                        ],
                      ),
                    ),
                  ],
                ),
                const SizedBox(height: 14),
                Center(
                  child: _smallGradientButton(
                    text: "TRACK CHILD",
                    onPressed: () {
                      Navigator.push(
                        context,
                        MaterialPageRoute(builder: (_) => const TrackChildScreen()),
                      );
                    },
                  ),
                ),
              ],
            ),
          ),

          const SizedBox(height: 70),
        ],
      ),
    );
  }

  static Widget _glassCard({
    required Widget child,
    double opacity = 0.55,
  }) {
    return Container(
      width: double.infinity,
      padding: const EdgeInsets.all(14),
      decoration: BoxDecoration(
        color: Colors.white.withOpacity(opacity),
        borderRadius: BorderRadius.circular(18),
      ),
      child: child,
    );
  }

  static Widget _miniGlassButton({
    required String text,
    required IconData icon,
    required VoidCallback onPressed,
  }) {
    const darkTitleColor = Color(0xFF2E3A8C);

    return SizedBox(
      height: 40,
      child: OutlinedButton.icon(
        onPressed: onPressed,
        icon: Icon(icon, size: 18, color: darkTitleColor),
        label: Text(
          text,
          style: const TextStyle(
            fontSize: 12,
            fontWeight: FontWeight.w900,
            letterSpacing: 0.8,
            color: darkTitleColor,
          ),
        ),
        style: OutlinedButton.styleFrom(
          padding: const EdgeInsets.symmetric(horizontal: 12),
          backgroundColor: Colors.white.withOpacity(0.30),
          side: BorderSide(color: darkTitleColor.withOpacity(0.28), width: 1.2),
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(22),
          ),
        ),
      ),
    );
  }

  static Widget _smallGradientButton({
    required String text,
    required VoidCallback onPressed,
  }) {
    return Container(
      width: 170,
      height: 44,
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(26),
        gradient: const LinearGradient(
          colors: [Color(0xFFB7E3FF), Color(0xFFCFA9FF)],
        ),
        boxShadow: const [
          BoxShadow(
            blurRadius: 12,
            offset: Offset(0, 6),
            color: Colors.black26,
          )
        ],
      ),
      child: ElevatedButton(
        style: ElevatedButton.styleFrom(
          backgroundColor: Colors.transparent,
          shadowColor: Colors.transparent,
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(26),
          ),
        ),
        onPressed: onPressed,
        child: Text(
          text,
          maxLines: 1,
          softWrap: false,
          overflow: TextOverflow.visible,
          style: const TextStyle(
            letterSpacing: 1.0,
            fontSize: 14,
            fontWeight: FontWeight.w900,
            color: Colors.white,
          ),
        ),
      ),
    );
  }

  static Widget _arrowPill({
    required IconData icon,
    required VoidCallback onTap,
  }) {
    return Container(
      width: 38,
      height: 38,
      decoration: BoxDecoration(
        color: Colors.white.withOpacity(0.28),
        borderRadius: BorderRadius.circular(14),
      ),
      child: IconButton(
        icon: Icon(icon, size: 24, color: Colors.black87),
        onPressed: onTap,
        splashRadius: 22,
        padding: EdgeInsets.zero,
      ),
    );
  }

  static Widget _sheetLabel(String text) {
    return Text(
      text,
      style: const TextStyle(
        fontSize: 12.5,
        fontWeight: FontWeight.w900,
        letterSpacing: 1.1,
        color: Colors.black87,
      ),
    );
  }

  static Widget _sheetInput(TextEditingController ctrl, String hint) {
    return Container(
      height: 46,
      decoration: BoxDecoration(
        color: Colors.white.withOpacity(0.75),
        borderRadius: BorderRadius.circular(18),
        border: Border.all(color: Colors.black.withOpacity(0.10)),
      ),
      child: TextField(
        controller: ctrl,
        style: const TextStyle(fontWeight: FontWeight.w700),
        decoration: InputDecoration(
          hintText: hint,
          hintStyle: TextStyle(
            fontSize: 12.5,
            fontWeight: FontWeight.w600,
            color: Colors.black.withOpacity(0.40),
          ),
          border: InputBorder.none,
          contentPadding: const EdgeInsets.symmetric(horizontal: 14, vertical: 12),
        ),
      ),
    );
  }

  static Widget _sheetButton({
    required String text,
    required bool isPrimary,
    required VoidCallback onTap,
  }) {
    if (!isPrimary) {
      return Container(
        height: 46,
        decoration: BoxDecoration(
          color: Colors.black.withOpacity(0.06),
          borderRadius: BorderRadius.circular(18),
        ),
        child: InkWell(
          borderRadius: BorderRadius.circular(18),
          onTap: onTap,
          child: Center(
            child: Text(
              text,
              style: const TextStyle(
                fontWeight: FontWeight.w900,
                color: Colors.black87,
                letterSpacing: 1.0,
              ),
            ),
          ),
        ),
      );
    }

    return Container(
      height: 46,
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(18),
        gradient: const LinearGradient(
          colors: [Color(0xFFB7E3FF), Color(0xFFCFA9FF)],
        ),
      ),
      child: InkWell(
        borderRadius: BorderRadius.circular(18),
        onTap: onTap,
        child: Center(
          child: Text(
            text,
            style: const TextStyle(
              fontWeight: FontWeight.w900,
              color: Colors.white,
              letterSpacing: 1.0,
            ),
          ),
        ),
      ),
    );
  }
}

class StudentInfo {
  final String name;
  final String grade;
  final String status;

  StudentInfo({
    required this.name,
    required this.grade,
    required this.status,
  });

  StudentInfo copyWith({
    String? name,
    String? grade,
    String? status,
  }) {
    return StudentInfo(
      name: name ?? this.name,
      grade: grade ?? this.grade,
      status: status ?? this.status,
    );
  }
}