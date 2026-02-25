import 'package:flutter/material.dart';
import '../common/colorStyle.dart';
import 'faceId.dart';

class AddStudentScreen extends StatefulWidget {
  const AddStudentScreen({super.key});

  @override
  State<AddStudentScreen> createState() => _AddStudentScreenState();
}

class _AddStudentScreenState extends State<AddStudentScreen> {
  final _nameController = TextEditingController();
  final _idController = TextEditingController();
  final _gradeController = TextEditingController();
  final _cityController = TextEditingController();

  bool _faceIdDone = false;
  bool _canSubmit = false;

  @override
  void initState() {
    super.initState();
    _nameController.addListener(_recomputeCanSubmit);
    _idController.addListener(_recomputeCanSubmit);
    _gradeController.addListener(_recomputeCanSubmit);
    _cityController.addListener(_recomputeCanSubmit);
    _recomputeCanSubmit();
  }

  void _recomputeCanSubmit() {
    final ok = _nameController.text.trim().isNotEmpty &&
        _idController.text.trim().isNotEmpty &&
        _gradeController.text.trim().isNotEmpty &&
        _cityController.text.trim().isNotEmpty &&
        _faceIdDone;

    if (ok != _canSubmit) setState(() => _canSubmit = ok);
  }

  Future<void> _openFaceId() async {
    final result = await Navigator.push<bool>(
      context,
      MaterialPageRoute(builder: (_) => const FaceIdScreen()),
    );

    if (result == true) {
      setState(() => _faceIdDone = true);
      _recomputeCanSubmit();
    }
  }

  void _onAddStudentPressed() {
    if (!_canSubmit) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text("Please complete all required fields")),
      );
      return;
    }

    // ✅ يرجع للـ Main Page + يرسل نتيجة عشان يطلع "Student added ✅" هناك
    Navigator.pop(context, true);
  }

  @override
  void dispose() {
    _nameController.dispose();
    _idController.dispose();
    _gradeController.dispose();
    _cityController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    const titleColor = Color(0xFF2E3A8C);

    return Scaffold(
      backgroundColor: Colors.transparent,
      body: Container(
        width: double.infinity,
        height: double.infinity,
        decoration: BoxDecoration(
          gradient: AppColors.mainGradient,
        ),
        child: SafeArea(
          child: Padding(
            padding: const EdgeInsets.all(18),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                /// 🔝 Top bar
                Row(
                  children: [
                    IconButton(
                      icon: const Icon(Icons.arrow_back_ios_new),
                      onPressed: () => Navigator.pop(context),
                    ),
                    const Spacer(),
                    Image.asset(
                      'assets/images/logo.png',
                      width: 70,
                      height: 70,
                      fit: BoxFit.contain,
                    ),
                  ],
                ),

                const SizedBox(height: 10),

                const Text(
                  "Add Student",
                  style: TextStyle(
                    fontSize: 26,
                    fontWeight: FontWeight.w900,
                    color: titleColor,
                  ),
                ),

                const SizedBox(height: 18),

                _field(
                  label: "Student Name",
                  hint: "e.g., Sarah Ali",
                  controller: _nameController,
                ),
                const SizedBox(height: 12),

                _field(
                  label: "Student ID",
                  hint: "e.g., 20251234",
                  controller: _idController,
                ),
                const SizedBox(height: 12),

                _field(
                  label: "Student Grade",
                  hint: "e.g., 5A",
                  controller: _gradeController,
                ),
                const SizedBox(height: 12),

                _field(
                  label: "City",
                  hint: "e.g., Dammam",
                  controller: _cityController,
                ),

                const SizedBox(height: 14),

                /// ✅ Face ID row + green check after done
                _faceIdRow(),

                /// ✅ يخلي الزر ينزل لتحت بس نرفعه شوي
                const Spacer(flex: 2),

                Padding(
                  padding: const EdgeInsets.only(bottom: 18),
                  child: Center(
                    child: _gradientButton(
                      text: "ADD STUDENT",
                      enabled: _canSubmit,
                      onPressed: _onAddStudentPressed,
                    ),
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }

  Widget _field({
    required String label,
    required String hint,
    required TextEditingController controller,
  }) {
    return Row(
      children: [
        Expanded(
          flex: 4,
          child: RichText(
            text: TextSpan(
              children: [
                TextSpan(
                  text: label,
                  style: const TextStyle(
                    fontSize: 14.5,
                    fontWeight: FontWeight.w900,
                    color: Colors.black87,
                  ),
                ),
                const TextSpan(
                  text: " *",
                  style: TextStyle(
                    color: Colors.black,
                    fontWeight: FontWeight.w900,
                    fontSize: 14.5,
                  ),
                ),
              ],
            ),
          ),
        ),
        const SizedBox(width: 12),
        Expanded(
          flex: 5,
          child: Container(
            height: 44,
            padding: const EdgeInsets.symmetric(horizontal: 14),
            decoration: BoxDecoration(
              color: Colors.white.withOpacity(0.55),
              borderRadius: BorderRadius.circular(22),
            ),
            alignment: Alignment.center,
            child: TextField(
              controller: controller,
              style: const TextStyle(
                fontSize: 13.5,
                fontWeight: FontWeight.w600,
                color: Colors.black87,
              ),
              decoration: InputDecoration(
                hintText: hint,
                hintStyle: TextStyle(
                  fontSize: 12.5,
                  fontWeight: FontWeight.w500,
                  color: Colors.black.withOpacity(0.45),
                ),
                border: InputBorder.none,
                isDense: true,
                contentPadding: const EdgeInsets.only(bottom: 2),
              ),
            ),
          ),
        ),
      ],
    );
  }

  Widget _faceIdRow() {
    return Row(
      children: [
        Expanded(
          flex: 4,
          child: RichText(
            text: const TextSpan(
              children: [
                TextSpan(
                  text: "Face ID",
                  style: TextStyle(
                    fontSize: 14.5,
                    fontWeight: FontWeight.w900,
                    color: Colors.black87,
                  ),
                ),
                TextSpan(
                  text: " *",
                  style: TextStyle(
                    color: Colors.black,
                    fontWeight: FontWeight.w900,
                    fontSize: 14.5,
                  ),
                ),
              ],
            ),
          ),
        ),
        const SizedBox(width: 12),
        Expanded(
          flex: 5,
          child: Align(
            alignment: Alignment.centerLeft,
            child: Row(
              mainAxisSize: MainAxisSize.min,
              children: [
                GestureDetector(
                  onTap: _openFaceId,
                  child: Container(
                    width: 140,
                    height: 40,
                    decoration: BoxDecoration(
                      borderRadius: BorderRadius.circular(30),
                      gradient: const LinearGradient(
                        colors: [Color(0xFFBDE7FF), Color(0xFFCFA3FF)],
                      ),
                      border: Border.all(
                        color: Colors.white.withOpacity(0.65),
                        width: 1.2,
                      ),
                    ),
                    child: const Center(
                      child: Text(
                        "FACE ID",
                        style: TextStyle(
                          color: Colors.white,
                          fontWeight: FontWeight.w900,
                          letterSpacing: 1.0,
                        ),
                      ),
                    ),
                  ),
                ),
                const SizedBox(width: 10),
                if (_faceIdDone)
                  const Icon(
                    Icons.check_circle,
                    color: Colors.green,
                    size: 24,
                  ),
              ],
            ),
          ),
        ),
      ],
    );
  }

  Widget _gradientButton({
    required String text,
    required VoidCallback onPressed,
    required bool enabled,
  }) {
    return Opacity(
      opacity: enabled ? 1 : 0.45,
      child: Container(
        width: 240,
        height: 54,
        decoration: BoxDecoration(
          borderRadius: BorderRadius.circular(30),
          gradient: const LinearGradient(
            colors: [Color(0xFFBDE7FF), Color(0xFFCFA3FF)],
          ),
          border: Border.all(
            color: Colors.white.withOpacity(0.70),
            width: 1.3,
          ),
          boxShadow: const [
            BoxShadow(
              blurRadius: 12,
              offset: Offset(0, 6),
              color: Colors.black26,
            ),
          ],
        ),
        child: ElevatedButton(
          onPressed: enabled ? onPressed : null,
          style: ElevatedButton.styleFrom(
            backgroundColor: Colors.transparent,
            shadowColor: Colors.transparent,
            shape: RoundedRectangleBorder(
              borderRadius: BorderRadius.circular(30),
            ),
          ),
          child: Text(
            text,
            style: const TextStyle(
              fontSize: 16.5,
              fontWeight: FontWeight.w900,
              color: Colors.white,
              letterSpacing: 1.6,
            ),
          ),
        ),
      ),
    );
  }
}