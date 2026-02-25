import 'package:flutter/material.dart';
import 'login.dart';
import '../common/colorStyle.dart'; // ✅ نفس خلفية باقي الصفحات

class SignUpScreen extends StatefulWidget {
  const SignUpScreen({super.key});

  @override
  State<SignUpScreen> createState() => _SignUpScreenState();
}

class _SignUpScreenState extends State<SignUpScreen> {
  String role = "Admin";

  final _firstNameCtrl = TextEditingController();
  final _lastNameCtrl = TextEditingController();
  final _idCtrl = TextEditingController();
  final _phoneCtrl = TextEditingController();
  final _emailCtrl = TextEditingController();
  final _passCtrl = TextEditingController();

  // ✅ Password requirement states (live)
  bool has8Chars = false;
  bool hasUpper = false;
  bool hasLower = false;
  bool hasDigit = false;
  bool hasSpecial = false;

  @override
  void initState() {
    super.initState();
    // عشان لو كانت الخانة فيها قيمة (أحياناً) يحدثها
    _checkPassword(_passCtrl.text);
  }

  @override
  void dispose() {
    _firstNameCtrl.dispose();
    _lastNameCtrl.dispose();
    _idCtrl.dispose();
    _phoneCtrl.dispose();
    _emailCtrl.dispose();
    _passCtrl.dispose();
    super.dispose();
  }

  void _showMsg(String msg) {
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(content: Text(msg)),
    );
  }

  bool _isValidEmail(String email) {
    return RegExp(r'^[^@\s]+@[^@\s]+\.[^@\s]+$').hasMatch(email);
  }

  bool _isValidPassword(String p) {
    if (p.length < 8) return false;
    final hasUpper = RegExp(r'[A-Z]').hasMatch(p);
    final hasLower = RegExp(r'[a-z]').hasMatch(p);
    final hasDigit = RegExp(r'[0-9]').hasMatch(p);
    final hasSpecial = RegExp(
      r'[!@#\$%\^&\*\(\)_\+\-=\[\]\{\};:"\\|,.<>\/\?]',
    ).hasMatch(p);
    return hasUpper && hasLower && hasDigit && hasSpecial;
  }

  void _checkPassword(String p) {
    setState(() {
      has8Chars = p.length >= 8;
      hasUpper = RegExp(r'[A-Z]').hasMatch(p);
      hasLower = RegExp(r'[a-z]').hasMatch(p);
      hasDigit = RegExp(r'[0-9]').hasMatch(p);
      hasSpecial = RegExp(
        r'[!@#\$%\^&\*\(\)_\+\-=\[\]\{\};:"\\|,.<>\/\?]',
      ).hasMatch(p);
    });
  }

  bool _allPasswordRulesMet() {
    return has8Chars && hasUpper && hasLower && hasDigit && hasSpecial;
  }

  void _signUp() {
    final first = _firstNameCtrl.text.trim();
    final last = _lastNameCtrl.text.trim();
    final id = _idCtrl.text.trim();
    final phone = _phoneCtrl.text.trim();
    final email = _emailCtrl.text.trim();
    final pass = _passCtrl.text;

    // ✅ Required checks
    if (first.isEmpty) return _showMsg("First name is required.");
    if (last.isEmpty) return _showMsg("Last name is required.");
    if (id.isEmpty) return _showMsg("ID number is required.");
    if (phone.isEmpty) return _showMsg("Phone number is required.");
    if (email.isEmpty) return _showMsg("Email is required.");
    if (pass.isEmpty) return _showMsg("Password is required.");

    // ✅ Basic format checks
    if (!_isValidEmail(email)) return _showMsg("Please enter a valid email.");

    // ✅ Password rules (مع إننا أصلاً نلوّنها، لكن هنا تمنع التسجيل)
    if (!_isValidPassword(pass)) {
      return _showMsg("Please fix the password requirements (red items).");
    }

    // ✅ مؤقتًا: بعد التسجيل نرجع لصفحة اللوقن
    _showMsg("Account created ✅ (temp)");
    Navigator.pushReplacement(
      context,
      MaterialPageRoute(builder: (_) => const LoginScreen()),
    );
  }

  @override
  Widget build(BuildContext context) {
    const darkTitleColor = Color(0xFF2E3A8C);

    return Scaffold(
      backgroundColor: Colors.transparent,
      body: Container(
        width: double.infinity,
        decoration: BoxDecoration(
          gradient: AppColors.mainGradient, // ✅ نفس باقي الصفحات
        ),
        child: SafeArea(
          child: SingleChildScrollView(
            child: ConstrainedBox(
              constraints: BoxConstraints(
                minHeight: MediaQuery.of(context).size.height,
              ),
              child: Padding(
                padding: const EdgeInsets.all(20),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    /// 🔝 Logo فوق يمين
                    Row(
                      children: [
                        const Spacer(),
                        Image.asset('assets/images/logo.png', width: 70),
                      ],
                    ),

                    const SizedBox(height: 10),

                    const Text(
                      "Welcome to Mutma'inn !",
                      style: TextStyle(
                        fontSize: 26,
                        fontWeight: FontWeight.w900,
                        color: darkTitleColor,
                      ),
                    ),

                    const SizedBox(height: 18),

                    const Text(
                      "Select Your Role:",
                      style: TextStyle(
                        fontSize: 16,
                        fontWeight: FontWeight.w800,
                        color: darkTitleColor,
                      ),
                    ),
                    const SizedBox(height: 12),

                    Row(
                      children: [
                        _roleChip("Admin"),
                        const SizedBox(width: 10),
                        _roleChip("Driver"),
                        const SizedBox(width: 10),
                        _roleChip("Parent"),
                      ],
                    ),

                    const SizedBox(height: 22),

                    _rowField(
                      "FIRST NAME",
                      controller: _firstNameCtrl,
                      hint: "e.g., Rayana",
                      required: true,
                    ),
                    const SizedBox(height: 14),

                    _rowField(
                      "LAST NAME",
                      controller: _lastNameCtrl,
                      hint: "e.g., Aldulaijan",
                      required: true,
                    ),
                    const SizedBox(height: 14),

                    _rowField(
                      "ID NUMBER",
                      controller: _idCtrl,
                      hint: "e.g., 10XXXXXXXX",
                      keyboardType: TextInputType.number,
                      required: true,
                    ),
                    const SizedBox(height: 14),

                    _rowField(
                      "PHONE NUMBER",
                      controller: _phoneCtrl,
                      hint: "+966 5X XXX XXXX",
                      keyboardType: TextInputType.phone,
                      required: true,
                    ),
                    const SizedBox(height: 14),

                    _rowField(
                      "EMAIL",
                      controller: _emailCtrl,
                      hint: "example@mutmainn.com",
                      keyboardType: TextInputType.emailAddress,
                      required: true,
                    ),
                    const SizedBox(height: 14),

                    _rowField(
                      "PASSWORD",
                      controller: _passCtrl,
                      hint: "Create a strong password",
                      obscure: true,
                      required: true,
                      onChanged: _checkPassword, // ✅ live update
                    ),

                    const SizedBox(height: 14),

                    /// ✅ Password requirements (live red/green)
                    Container(
                      width: double.infinity,
                      padding: const EdgeInsets.all(14),
                      decoration: BoxDecoration(
                        color: Colors.white.withOpacity(0.40),
                        borderRadius: BorderRadius.circular(16),
                        border: Border.all(
                          color: _allPasswordRulesMet()
                              ? Colors.green.withOpacity(0.5)
                              : Colors.red.withOpacity(0.25),
                        ),
                      ),
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          const Text(
                            "PASSWORD REQUIREMENTS 🔒",
                            style: TextStyle(
                              fontSize: 12,
                              fontWeight: FontWeight.w800,
                              color: Colors.black87,
                            ),
                          ),
                          const SizedBox(height: 6),

                          _req("AT LEAST 8 CHARACTERS", has8Chars),
                          _req("ONE UPPERCASE LETTER (A–Z)", hasUpper),
                          _req("ONE LOWERCASE LETTER (a–z)", hasLower),
                          _req("ONE NUMBER (0–9)", hasDigit),
                          _req("ONE SPECIAL CHARACTER (! @ # \$ %)", hasSpecial),
                        ],
                      ),
                    ),

                    const SizedBox(height: 18),

                    Center(
                      child: _gradientButton(
                        text: "SIGN UP",
                        onPressed: _signUp,
                      ),
                    ),

                    const SizedBox(height: 10),
                  ],
                ),
              ),
            ),
          ),
        ),
      ),
    );
  }

  Widget _req(String text, bool valid) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 2),
      child: Row(
        children: [
          Icon(
            valid ? Icons.check_circle : Icons.cancel,
            size: 16,
            color: valid ? Colors.green : Colors.red,
          ),
          const SizedBox(width: 6),
          Text(
            text,
            style: TextStyle(
              fontSize: 12,
              fontWeight: FontWeight.w700,
              color: valid ? Colors.green : Colors.red,
            ),
          ),
        ],
      ),
    );
  }

  Widget _roleChip(String value) {
    final isSelected = role == value;
    return Expanded(
      child: GestureDetector(
        onTap: () => setState(() => role = value),
        child: Container(
          height: 40,
          alignment: Alignment.center,
          decoration: BoxDecoration(
            color: Colors.white.withOpacity(isSelected ? 0.75 : 0.45),
            borderRadius: BorderRadius.circular(22),
            border: Border.all(color: Colors.white.withOpacity(0.7)),
          ),
          child: Text(
            "o $value",
            style: TextStyle(
              fontSize: 14,
              fontWeight: FontWeight.w800,
              color: isSelected ? Colors.black : Colors.black54,
            ),
          ),
        ),
      ),
    );
  }

  Widget _rowField(
    String label, {
    required TextEditingController controller,
    required String hint,
    bool obscure = false,
    bool required = false,
    TextInputType keyboardType = TextInputType.text,
    Function(String)? onChanged, // ✅ NEW
  }) {
    return Row(
      crossAxisAlignment: CrossAxisAlignment.center,
      children: [
        Expanded(
          flex: 4,
          child: Text(
            required ? "$label *" : label,
            style: const TextStyle(
              fontSize: 13.5,
              fontWeight: FontWeight.w800,
              letterSpacing: 1.2,
              color: Colors.black87,
            ),
          ),
        ),
        Expanded(
          flex: 6,
          child: Container(
            height: 44,
            decoration: BoxDecoration(
              color: Colors.white.withOpacity(0.55),
              borderRadius: BorderRadius.circular(26),
            ),
            child: TextField(
              controller: controller,
              keyboardType: keyboardType,
              obscureText: obscure,
              onChanged: onChanged,
              decoration: InputDecoration(
                hintText: hint,
                hintStyle: TextStyle(
                  fontSize: 12.5,
                  fontWeight: FontWeight.w600,
                  color: Colors.black.withOpacity(0.40),
                ),
                border: InputBorder.none,
                contentPadding:
                    const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
              ),
            ),
          ),
        ),
      ],
    );
  }

  static Widget _gradientButton({
    required String text,
    required VoidCallback onPressed,
  }) {
    return Container(
      width: 240,
      height: 54,
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(30),
        gradient: const LinearGradient(
          colors: [Color(0xFFB7E3FF), Color(0xFFCFA9FF)],
        ),
        boxShadow: [
          BoxShadow(
            blurRadius: 14,
            offset: const Offset(0, 8),
            color: Colors.black.withOpacity(0.18),
          ),
        ],
      ),
      child: ElevatedButton(
        style: ElevatedButton.styleFrom(
          backgroundColor: Colors.transparent,
          shadowColor: Colors.transparent,
          shape:
              RoundedRectangleBorder(borderRadius: BorderRadius.circular(30)),
        ),
        onPressed: onPressed,
        child: Text(
          text,
          style: const TextStyle(
            letterSpacing: 2,
            fontSize: 18,
            fontWeight: FontWeight.w900,
            color: Colors.white,
          ),
        ),
      ),
    );
  }
}