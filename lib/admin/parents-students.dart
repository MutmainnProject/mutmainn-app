import 'package:flutter/material.dart';
import '../common/colorStyle.dart';

class ParentsStudentsPage extends StatelessWidget {
  const ParentsStudentsPage({super.key});

  // Dummy data (بدّليها لاحقًا من DB/API)
  final List<StudentParentsRow> rows = const [
    StudentParentsRow(
      student: 'Ahmad - 1002345',
      parent1: 'Parent 1: Essa 055615053',
      parent2: 'Parent 2: Sara 05561505',
    ),
    StudentParentsRow(
      student: 'Noura - 1002873',
      parent1: 'Parent 1: Essa 055615053',
      parent2: 'Parent 2: Sara 05561505',
    ),
    StudentParentsRow(
      student: 'Sara - 1003733',
      parent1: 'Parent 1: Essa 055615053',
      parent2: 'Parent 2: Sara 05561505',
    ),
    StudentParentsRow(
      student: 'Noura - 1002873',
      parent1: 'Parent 1: Essa 055615053',
      parent2: 'Parent 2: Sara 05561505',
    ),
    StudentParentsRow(
      student: 'Noura - 1002873',
      parent1: 'Parent 1: Essa 055615053',
      parent2: 'Parent 2: Sara 05561505',
    ),
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.transparent,
      body: Container(
        decoration: BoxDecoration(
          gradient: AppColors.mainGradient,
        ),
        child: SafeArea(
          child: Padding(
            padding: const EdgeInsets.symmetric(horizontal: 18, vertical: 14),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                // ✅ Top: Logo right (70x70) no Mutma'inn text
                Row(
                  children: [
                    const Spacer(),
                    Image.asset(
                      'assets/images/logo.png',
                      width: 70,
                      height: 70,
                      fit: BoxFit.contain,
                    ),
                  ],
                ),

                const SizedBox(height: 6),

                const Text(
                  "Student & Parents",
                  style: TextStyle(
                    fontSize: 22,
                    fontWeight: FontWeight.w800,
                    color: Color(0xFF2E4BD6),
                  ),
                ),

                const SizedBox(height: 14),

                // Table container
                Expanded(
                  child: Container(
                    decoration: BoxDecoration(
                      color: Colors.transparent,
                      borderRadius: BorderRadius.circular(12),
                      border: Border.all(
                        color: Colors.white.withOpacity(0.7),
                        width: 1.2,
                      ),
                    ),
                    child: Column(
                      children: [
                        // Header row
                        Container(
                          decoration: BoxDecoration(
                            color: Colors.white.withOpacity(0.25),
                            border: Border(
                              bottom: BorderSide(
                                color: Colors.white.withOpacity(0.7),
                                width: 1.2,
                              ),
                            ),
                          ),
                          child: Row(
                            children: [
                              _headerCell("STUDENTS", rightBorder: true),
                              _headerCell("PARENTS", rightBorder: false),
                            ],
                          ),
                        ),

                        // Body rows
                        Expanded(
                          child: ListView.builder(
                            itemCount: rows.length,
                            itemBuilder: (context, i) {
                              final r = rows[i];
                              return _tableRow(r);
                            },
                          ),
                        ),
                      ],
                    ),
                  ),
                ),

                const SizedBox(height: 10),
              ],
            ),
          ),
        ),
      ),
    );
  }

  Widget _headerCell(String text, {required bool rightBorder}) {
    return Expanded(
      child: Container(
        padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 14),
        decoration: BoxDecoration(
          border: Border(
            right: rightBorder
                ? BorderSide(color: Colors.white.withOpacity(0.7), width: 1.2)
                : BorderSide.none,
          ),
        ),
        child: Text(
          text,
          style: const TextStyle(
            fontSize: 16,
            fontWeight: FontWeight.w900,
            color: Colors.black,
          ),
        ),
      ),
    );
  }

  Widget _tableRow(StudentParentsRow r) {
    return Container(
      decoration: BoxDecoration(
        border: Border(
          bottom: BorderSide(color: Colors.white.withOpacity(0.7), width: 1.2),
        ),
      ),
      child: Row(
        children: [
          // Student cell
          Expanded(
            child: Container(
              padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 18),
              decoration: BoxDecoration(
                color: Colors.white.withOpacity(0.18),
                border: Border(
                  right: BorderSide(color: Colors.white.withOpacity(0.7), width: 1.2),
                ),
              ),
              child: Text(
                r.student,
                style: const TextStyle(
                  fontSize: 16,
                  fontWeight: FontWeight.w700,
                  color: Colors.black,
                ),
              ),
            ),
          ),

          // Parents cell
          Expanded(
            child: Container(
              padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 12),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    r.parent1,
                    style: const TextStyle(
                      fontSize: 13,
                      fontWeight: FontWeight.w800,
                      color: Colors.black,
                    ),
                  ),
                  const SizedBox(height: 10),
                  Text(
                    r.parent2,
                    style: const TextStyle(
                      fontSize: 13,
                      fontWeight: FontWeight.w800,
                      color: Colors.black,
                    ),
                  ),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }
}

class StudentParentsRow {
  final String student;
  final String parent1;
  final String parent2;

  const StudentParentsRow({
    required this.student,
    required this.parent1,
    required this.parent2,
  });
}