import 'package:flutter/material.dart';
import 'login.dart';
import '../common/colorStyle.dart'; // ✅ مهم

class SettingsScreen extends StatefulWidget {
  const SettingsScreen({super.key});

  @override
  State<SettingsScreen> createState() => _SettingsScreenState();
}

class _SettingsScreenState extends State<SettingsScreen> {
  final _nameController = TextEditingController();
  final _phoneController = TextEditingController();
  final _emailController = TextEditingController();
  final _passwordController = TextEditingController();

  bool _showSaveButton = false;

  // ✅ Password rules state
  bool _pMin8 = false;
  bool _pUpper = false;
  bool _pLower = false;
  bool _pNumber = false;
  bool _pSpecial = false;

  @override
  void initState() {
    super.initState();

    // أي تغيير بالكتابة = نفحص هل لازم نطلع زر الحفظ
    _nameController.addListener(_recomputeSaveVisibility);
    _phoneController.addListener(_recomputeSaveVisibility);
    _emailController.addListener(_recomputeSaveVisibility);

    // ✅ password: نحدّث الزر + نحدّث القواعد (لحظي)
    _passwordController.addListener(() {
      _recomputeSaveVisibility();
      _updatePasswordRules(_passwordController.text);
    });

    // init rules (empty)
    _updatePasswordRules(_passwordController.text);
  }

  // ✅ مضمونة 100% (وتصير خضراء فورًا)
  void _updatePasswordRules(String password) {
    setState(() {
      _pMin8 = password.length >= 8;
      _pUpper = password.contains(RegExp(r'[A-Z]'));
      _pLower = password.contains(RegExp(r'[a-z]'));
      _pNumber = password.contains(RegExp(r'[0-9]'));
      _pSpecial = password.contains(RegExp(r'[!@#$%^&*]')); // ✅ special
    });
  }

  void _recomputeSaveVisibility() {
    final hasAnyText = _nameController.text.trim().isNotEmpty ||
        _phoneController.text.trim().isNotEmpty ||
        _emailController.text.trim().isNotEmpty ||
        _passwordController.text.trim().isNotEmpty;

    if (hasAnyText != _showSaveButton) {
      setState(() => _showSaveButton = hasAnyText);
    }
  }

  void _clearAllFieldsAndHideSave() {
    _nameController.clear();
    _phoneController.clear();
    _emailController.clear();
    _passwordController.clear();

    // بعد الـ clear: نخفي الزر + نرجع القواعد false
    setState(() {
      _showSaveButton = false;
      _pMin8 = false;
      _pUpper = false;
      _pLower = false;
      _pNumber = false;
      _pSpecial = false;
    });
  }

  @override
  void dispose() {
    _nameController.removeListener(_recomputeSaveVisibility);
    _phoneController.removeListener(_recomputeSaveVisibility);
    _emailController.removeListener(_recomputeSaveVisibility);

    // مهب لازم removeListener للـ password لأننا حطيناه inline (بس عادي)
    _passwordController.removeListener(_recomputeSaveVisibility);

    _nameController.dispose();
    _phoneController.dispose();
    _emailController.dispose();
    _passwordController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.transparent, // ✅ مهم
      body: Container(
        width: double.infinity,
        decoration: BoxDecoration(
          gradient: AppColors.mainGradient, // ✅ نفس كل الصفحات
        ),
        child: SafeArea(
          child: Padding(
            padding: const EdgeInsets.all(18),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                /// 🔝 Logo فوق يمين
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

                const SizedBox(height: 30),

                _editableFieldRow(
                  label: "Change name",
                  controller: _nameController,
                  hint: "Type your name",
                  keyboardType: TextInputType.name,
                ),
                const SizedBox(height: 14),

                _editableFieldRow(
                  label: "Change phone",
                  controller: _phoneController,
                  hint: "05xxxxxxxx",
                  keyboardType: TextInputType.phone,
                ),
                const SizedBox(height: 14),

                _editableFieldRow(
                  label: "Change email",
                  controller: _emailController,
                  hint: "example@email.com",
                  keyboardType: TextInputType.emailAddress,
                ),
                const SizedBox(height: 14),

                _editableFieldRow(
                  label: "Change password",
                  controller: _passwordController,
                  hint: "New password",
                  keyboardType: TextInputType.visiblePassword,
                  obscureText: true,
                ),

                const SizedBox(height: 18),

                /// 🔒 Password box (Dynamic)
                Container(
                  width: double.infinity,
                  padding: const EdgeInsets.all(14),
                  decoration: BoxDecoration(
                    color: Colors.white.withOpacity(0.55),
                    borderRadius: BorderRadius.circular(18),
                  ),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      const Text(
                        "PASSWORD REQUIREMENTS 🔒",
                        style: TextStyle(
                          fontSize: 12.5,
                          fontWeight: FontWeight.w900,
                          color: Colors.black87,
                          height: 1.2,
                          letterSpacing: 0.6,
                        ),
                      ),
                      const SizedBox(height: 10),

                      _reqLine("AT LEAST 8 CHARACTERS", _pMin8),
                      _reqLine("INCLUDE ONE UPPERCASE LETTER (A–Z)", _pUpper),
                      _reqLine("INCLUDE ONE LOWERCASE LETTER (a–z)", _pLower),
                      _reqLine("INCLUDE ONE NUMBER (0–9)", _pNumber),
                      _reqLine(
                        "INCLUDE ONE SPECIAL CHARACTER (e.g., ! @ # \$ %)",
                        _pSpecial,
                      ),
                    ],
                  ),
                ),

                const SizedBox(height: 14),

                /// 💾 Save Changes (يطلع فقط إذا فيه كتابة)
                if (_showSaveButton)
                  _gradientButton(
                    text: "SAVE CHANGES",
                    onPressed: () {
                      ScaffoldMessenger.of(context).showSnackBar(
                        const SnackBar(content: Text("Changes saved ✅")),
                      );
                      _clearAllFieldsAndHideSave();
                    },
                  ),

                const Spacer(),

                /// 🚪 LOG OUT
                _gradientButton(
                  text: "LOG OUT",
                  onPressed: () {
                    Navigator.pushAndRemoveUntil(
                      context,
                      MaterialPageRoute(builder: (_) => const LoginScreen()),
                      (route) => false,
                    );
                  },
                ),

                const SizedBox(height: 18),
              ],
            ),
          ),
        ),
      ),
    );
  }

  // ✅ Requirement line: أحمر إذا لا، أخضر إذا نعم
  Widget _reqLine(String text, bool ok) {
    final color = ok ? Colors.green : Colors.red;
    final icon = ok ? Icons.check_circle : Icons.cancel;

    return Padding(
      padding: const EdgeInsets.only(bottom: 6),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Icon(icon, size: 16, color: color),
          const SizedBox(width: 8),
          Expanded(
            child: Text(
              text,
              style: TextStyle(
                fontSize: 11.8,
                fontWeight: FontWeight.w800,
                color: color.withOpacity(0.95),
                height: 1.25,
              ),
            ),
          ),
        ],
      ),
    );
  }

  // ✅ كل العناوين Bold + نفس الخط + أكبر
  Widget _editableFieldRow({
    required String label,
    required TextEditingController controller,
    required String hint,
    required TextInputType keyboardType,
    bool obscureText = false,
  }) {
    return Row(
      crossAxisAlignment: CrossAxisAlignment.center,
      children: [
        Expanded(
          flex: 3,
          child: Text(
            label,
            style: const TextStyle(
              fontSize: 16.5,
              fontWeight: FontWeight.w900,
              letterSpacing: 0.2,
              color: Colors.black87,
            ),
          ),
        ),
        const SizedBox(width: 14),
        Expanded(
          flex: 4,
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
              keyboardType: keyboardType,
              obscureText: obscureText,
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

  Widget _gradientButton({
    required String text,
    required VoidCallback onPressed,
  }) {
    return Center(
      child: Container(
        width: 220,
        height: 54,
        decoration: BoxDecoration(
          borderRadius: BorderRadius.circular(30),
          gradient: const LinearGradient(
            colors: [Color(0xFFBDE7FF), Color(0xFFCFA3FF)],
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
          onPressed: onPressed,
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