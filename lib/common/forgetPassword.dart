import 'package:flutter/material.dart';
import '../common/colorStyle.dart';

class ForgetPasswordScreen extends StatefulWidget {
  const ForgetPasswordScreen({super.key});

  @override
  State<ForgetPasswordScreen> createState() => _ForgetPasswordScreenState();
}

class _ForgetPasswordScreenState extends State<ForgetPasswordScreen> {
  final _emailCtrl = TextEditingController();
  final _otpCtrl = TextEditingController();
  final _newPassCtrl = TextEditingController();
  final _confirmPassCtrl = TextEditingController();

  // Password requirement states (live)
  bool has8Chars = false;
  bool hasUpper = false;
  bool hasLower = false;
  bool hasDigit = false;
  bool hasSpecial = false;

  // Confirm password state (live)
  bool confirmTouched = false;
  bool confirmMatches = true;

  @override
  void initState() {
    super.initState();

    // ✅ Live updates
    _newPassCtrl.addListener(() {
      _checkPassword(_newPassCtrl.text);
      _checkConfirmMatch(_confirmPassCtrl.text);
    });

    _confirmPassCtrl.addListener(() {
      setState(() => confirmTouched = _confirmPassCtrl.text.isNotEmpty);
      _checkConfirmMatch(_confirmPassCtrl.text);
    });

    _checkPassword(_newPassCtrl.text);
    _checkConfirmMatch(_confirmPassCtrl.text);
  }

  @override
  void dispose() {
    _emailCtrl.dispose();
    _otpCtrl.dispose();
    _newPassCtrl.dispose();
    _confirmPassCtrl.dispose();
    super.dispose();
  }

  void _showMsg(String msg) {
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(content: Text(msg)),
    );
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

  void _checkConfirmMatch(String confirm) {
    final newPass = _newPassCtrl.text;
    setState(() {
      confirmMatches = confirm.isEmpty ? true : (confirm == newPass);
    });
  }

  bool _allPasswordRulesMet() {
    return has8Chars && hasUpper && hasLower && hasDigit && hasSpecial;
  }

  void _sendOtp() {
    final email = _emailCtrl.text.trim();
    if (email.isEmpty) return _showMsg("Email is required.");
    _showMsg("OTP sent ✅ (temp)");
  }

  void _resendOtp() {
    final email = _emailCtrl.text.trim();
    if (email.isEmpty) return _showMsg("Enter email first to resend OTP.");
    _showMsg("OTP resent ✅ (temp)");
  }

  void _proceedToLogin() {
    final email = _emailCtrl.text.trim();
    final otp = _otpCtrl.text.trim();
    final newPass = _newPassCtrl.text;
    final confirm = _confirmPassCtrl.text;

    if (email.isEmpty) return _showMsg("Email is required.");
    if (otp.isEmpty) return _showMsg("OTP code is required.");
    if (newPass.isEmpty) return _showMsg("New password is required.");
    if (confirm.isEmpty) return _showMsg("Confirm password is required.");

    if (!_allPasswordRulesMet()) {
      return _showMsg("Fix password requirements (red items).");
    }

    if (newPass != confirm) {
      setState(() {
        confirmTouched = true;
        confirmMatches = false;
      });
      return _showMsg("Confirm password does not match.");
    }

    _showMsg("Password updated ✅ (temp)");
    Navigator.pop(context);
  }

  @override
  Widget build(BuildContext context) {
    const darkTitleColor = Color(0xFF2E3A8C);

    return Scaffold(
      backgroundColor: Colors.transparent,
      body: Container(
        width: double.infinity,
        decoration: BoxDecoration(
          gradient: AppColors.mainGradient,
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
                      "Forget Password",
                      style: TextStyle(
                        fontSize: 26,
                        fontWeight: FontWeight.w900,
                        color: darkTitleColor,
                      ),
                    ),

                    const SizedBox(height: 24),

                    /// ✅ EMAIL + SEND OTP (جنب بعض)
                    Row(
                      crossAxisAlignment: CrossAxisAlignment.end,
                      children: [
                        Expanded(
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              _label("EMAIL"),
                              const SizedBox(height: 6),
                              _inputBox(
                                controller: _emailCtrl,
                                hint: "example@mutmainn.com",
                                keyboardType: TextInputType.emailAddress,
                              ),
                            ],
                          ),
                        ),
                        const SizedBox(width: 10),
                        _glassButton(
                          text: "SEND OTP",
                          onPressed: _sendOtp,
                        ),
                      ],
                    ),

                    const SizedBox(height: 18),

                    /// ✅ OTP + RESEND (جنب بعض)
                    Row(
                      crossAxisAlignment: CrossAxisAlignment.end,
                      children: [
                        Expanded(
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              _label("OTP CODE"),
                              const SizedBox(height: 6),
                              _inputBox(
                                controller: _otpCtrl,
                                hint: "Enter OTP",
                                keyboardType: TextInputType.number,
                              ),
                            ],
                          ),
                        ),
                        const SizedBox(width: 10),
                        _glassButton(
                          text: "RESEND",
                          onPressed: _resendOtp,
                        ),
                      ],
                    ),

                    const SizedBox(height: 18),

                    /// NEW PASSWORD
                    _label("NEW PASSWORD"),
                    const SizedBox(height: 8),
                    _inputBox(
                      controller: _newPassCtrl,
                      hint: "Create a strong password",
                      obscure: true,
                      onChanged: _checkPassword, // ✅ live
                    ),

                    const SizedBox(height: 12),

                    /// Requirements (live red/green)
                    Container(
                      width: double.infinity,
                      padding: const EdgeInsets.all(14),
                      decoration: BoxDecoration(
                        color: Colors.white.withOpacity(0.40),
                        borderRadius: BorderRadius.circular(16),
                        border: Border.all(
                          color: _allPasswordRulesMet()
                              ? Colors.green.withOpacity(0.45)
                              : Colors.black.withOpacity(0.10),
                        ),
                      ),
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          const Text(
                            "PASSWORD REQUIREMENTS 🔒",
                            style: TextStyle(
                              fontSize: 12,
                              fontWeight: FontWeight.w900,
                              color: Colors.black87,
                              letterSpacing: 0.5,
                            ),
                          ),
                          const SizedBox(height: 8),
                          _req("AT LEAST 8 CHARACTERS", has8Chars),
                          _req("ONE UPPERCASE LETTER (A–Z)", hasUpper),
                          _req("ONE LOWERCASE LETTER (a–z)", hasLower),
                          _req("ONE NUMBER (0–9)", hasDigit),
                          _req("ONE SPECIAL CHARACTER (! @ # \$ %)", hasSpecial),
                        ],
                      ),
                    ),

                    const SizedBox(height: 14),

                    /// CONFIRM PASSWORD (live match)
                    _label("CONFIRM PASSWORD"),
                    const SizedBox(height: 8),
                    _inputBox(
                      controller: _confirmPassCtrl,
                      hint: "Re-type password",
                      obscure: true,
                      showError: confirmTouched && !confirmMatches,
                      onChanged: (_) =>
                          _checkConfirmMatch(_confirmPassCtrl.text),
                    ),
                    if (confirmTouched && !confirmMatches) ...[
                      const SizedBox(height: 6),
                      const Text(
                        "⚠️ Passwords do not match.",
                        style: TextStyle(
                          fontSize: 12,
                          fontWeight: FontWeight.w900,
                          color: Colors.red,
                        ),
                      ),
                    ],

                    const SizedBox(height: 26),

                    /// ✅ PROCEED (Gradient زي قبل)
                    _gradientButton(
                      text: "PROCEED TO LOGIN PAGE",
                      onPressed: _proceedToLogin,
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

  /// ✅ Label أصغر عشان يركب جنب الأزرار
  Widget _label(String text) {
    return Text(
      text,
      style: const TextStyle(
        fontSize: 12.5,
        fontWeight: FontWeight.w800,
        letterSpacing: 1.1,
        color: Colors.black87,
      ),
    );
  }

  Widget _req(String text, bool valid) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 3),
      child: Row(
        children: [
          Icon(
            valid ? Icons.check_circle : Icons.cancel,
            size: 16,
            color: valid ? Colors.green : Colors.red,
          ),
          const SizedBox(width: 7),
          Expanded(
            child: Text(
              text,
              style: TextStyle(
                fontSize: 12,
                fontWeight: FontWeight.w800,
                color: valid ? Colors.green : Colors.red,
              ),
            ),
          ),
        ],
      ),
    );
  }

  Widget _inputBox({
    required TextEditingController controller,
    required String hint,
    bool obscure = false,
    TextInputType keyboardType = TextInputType.text,
    bool showError = false,
    Function(String)? onChanged,
  }) {
    return Container(
      height: 46,
      decoration: BoxDecoration(
        color: Colors.white.withOpacity(0.50),
        borderRadius: BorderRadius.circular(26),
        border: Border.all(
          color: showError
              ? Colors.red.withOpacity(0.70)
              : Colors.black.withOpacity(0.10),
          width: 1.1,
        ),
      ),
      child: TextField(
        controller: controller,
        keyboardType: keyboardType,
        obscureText: obscure,
        onChanged: onChanged,
        style: const TextStyle(
          fontWeight: FontWeight.w700,
          color: Colors.black87,
        ),
        decoration: InputDecoration(
          hintText: hint,
          hintStyle: TextStyle(
            fontSize: 12.5,
            fontWeight: FontWeight.w600,
            color: Colors.black.withOpacity(0.40),
          ),
          border: InputBorder.none,
          contentPadding:
              const EdgeInsets.symmetric(horizontal: 18, vertical: 12),
        ),
      ),
    );
  }

  /// ✅ زر صغير نظيف (Glass) للـ OTP
  Widget _glassButton({
    required String text,
    required VoidCallback onPressed,
  }) {
    const darkTitleColor = Color(0xFF2E3A8C);

    return SizedBox(
      height: 46,
      child: OutlinedButton(
        onPressed: onPressed,
        style: OutlinedButton.styleFrom(
          padding: const EdgeInsets.symmetric(horizontal: 14),
          side: BorderSide(
            color: darkTitleColor.withOpacity(0.35),
            width: 1.2,
          ),
          backgroundColor: Colors.white.withOpacity(0.25),
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(26),
          ),
        ),
        child: Text(
          text,
          style: const TextStyle(
            fontSize: 11.5,
            fontWeight: FontWeight.w900,
            letterSpacing: 1.0,
            color: darkTitleColor,
          ),
        ),
      ),
    );
  }

  /// ✅ زر Gradient زي قبل
  Widget _gradientButton({
    required String text,
    required VoidCallback onPressed,
  }) {
    return Container(
      width: double.infinity,
      height: 56,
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
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(30),
          ),
        ),
        onPressed: onPressed,
        child: Text(
          text,
          textAlign: TextAlign.center,
          style: const TextStyle(
            letterSpacing: 2,
            fontSize: 14,
            fontWeight: FontWeight.w900,
            color: Colors.white,
          ),
        ),
      ),
    );
  }
}