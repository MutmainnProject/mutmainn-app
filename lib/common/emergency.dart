import 'package:flutter/material.dart';
import '../common/colorStyle.dart';

class EmergencyPage extends StatelessWidget {
  /// ✅ True = المستخدم يقدر يتصل
  /// Admin: غالباً false افتراضياً، يصير true وقت alert
  /// Driver: true دائماً
  final bool canCall;

  /// Optional: عنوان بسيط (إذا تبين تغيرينه حسب الدور)
  final String title;

  /// Optional: رسالة تظهر لما الاتصال مقفول (للـ admin عادة)
  final String lockedMessage;

  const EmergencyPage({
    super.key,
    required this.canCall,
    this.title = "Manually Calling",
    this.lockedMessage =
        "Calling is locked by default.\nIt will be enabled automatically when a critical alert is received.",
  });

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.transparent,
      body: Container(
        decoration: BoxDecoration(
          gradient: AppColors.mainGradient, // ✅ نفس لون المشروع
        ),
        child: SafeArea(
          child: Padding(
            padding: const EdgeInsets.symmetric(horizontal: 18, vertical: 14),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                // 🔝 Logo top-right 70x70 (بدون back لأنك قلتي بتحطينها حسب الصفحة اللي بتناديها)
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

                Text(
                  title,
                  style: const TextStyle(
                    fontSize: 24,
                    fontWeight: FontWeight.w900,
                    color: Color(0xFF2E4BD6),
                  ),
                ),

                const SizedBox(height: 12),

                // 🔒 Locked message (اذا canCall = false)
                if (!canCall)
                  Container(
                    width: double.infinity,
                    padding: const EdgeInsets.all(14),
                    decoration: BoxDecoration(
                      color: Colors.white.withOpacity(0.55),
                      borderRadius: BorderRadius.circular(18),
                      border: Border.all(
                        color: Colors.white.withOpacity(0.65),
                        width: 1.1,
                      ),
                    ),
                    child: Text(
                      lockedMessage,
                      style: TextStyle(
                        fontSize: 14,
                        fontWeight: FontWeight.w800,
                        color: Colors.black.withOpacity(0.75),
                        height: 1.2,
                      ),
                    ),
                  ),

                const SizedBox(height: 18),

                _callButton(context, "NAJM", enabled: canCall),
                _callButton(context, "911", enabled: canCall),
                _callButton(context, "Ambulance", enabled: canCall),
                _callButton(context, "Civil Defense", enabled: canCall),

                const Spacer(),

                // ✨ شيء “إبداع” بسيط تحت: ملاحظة/تنبيه
                Container(
                  width: double.infinity,
                  padding: const EdgeInsets.all(12),
                  decoration: BoxDecoration(
                    color: Colors.white.withOpacity(0.35),
                    borderRadius: BorderRadius.circular(18),
                  ),
                  child: Text(
                    "Tip: Use this section only for urgent situations.\n"
                    "If it’s not urgent, send a message through Support.",
                    style: TextStyle(
                      fontSize: 13,
                      fontWeight: FontWeight.w800,
                      color: Colors.black.withOpacity(0.70),
                      height: 1.2,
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

  Widget _callButton(BuildContext context, String text, {required bool enabled}) {
    return Container(
      width: double.infinity,
      margin: const EdgeInsets.symmetric(horizontal: 22, vertical: 10),
      child: ElevatedButton(
        style: ElevatedButton.styleFrom(
          backgroundColor:
              enabled ? Colors.white.withOpacity(0.85) : Colors.white.withOpacity(0.35),
          padding: const EdgeInsets.symmetric(vertical: 15),
          shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(20)),
          elevation: enabled ? 2 : 0,
        ),
        onPressed: enabled
            ? () {
                // TODO: لاحقاً ربط tel: أو workflow
                // مثال: launchUrl(Uri.parse("tel:911"));
              }
            : null,
        child: Text(
          text,
          style: TextStyle(
            color: Colors.black.withOpacity(enabled ? 1.0 : 0.45),
            fontWeight: FontWeight.bold,
            fontSize: 18,
          ),
        ),
      ),
    );
  }
}