import 'package:flutter/material.dart';
import '../common/colorStyle.dart';

class HelpScreen extends StatefulWidget {
  const HelpScreen({super.key});

  @override
  State<HelpScreen> createState() => _HelpScreenState();
}

class _HelpScreenState extends State<HelpScreen> {
  int? _openIndex;

  final List<FaqItem> _faqs = const [
    FaqItem(
      q: "How can I manage notification sounds and alerts?",
      a: "Go to Settings inside the app and update your notification preferences. "
          "You can keep critical alerts enabled and reduce non-critical notifications.",
    ),
    FaqItem(
      q: "I received an unexpected alert. How do I verify it?",
      a: "Review the alert details, then use Track Bus to confirm the latest status. "
          "If you still need help, send a message through Suggestions & Support.",
    ),
    FaqItem(
      q: "If I go offline, will I receive critical alerts after reconnecting?",
      a: "Yes. When you reconnect, the app will sync and display missed critical alerts (if any).",
    ),
    FaqItem(
      q: "What should I do if the app seems slow or not updating?",
      a: "Close and reopen the app, check your internet connection, and ensure you’re using the latest version.",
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
                // 🔝 Logo top-right (70x70)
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
                  "Help & FAQs",
                  style: TextStyle(
                    fontSize: 24,
                    fontWeight: FontWeight.w900,
                    color: Color(0xFF2E4BD6),
                  ),
                ),

                const SizedBox(height: 14),

                // FAQ list
                Expanded(
                  child: ListView.separated(
                    itemCount: _faqs.length,
                    separatorBuilder: (_, __) => const SizedBox(height: 14),
                    itemBuilder: (context, i) {
                      final isOpen = _openIndex == i;
                      return _faqCard(
                        item: _faqs[i],
                        isOpen: isOpen,
                        onTap: () {
                          setState(() {
                            _openIndex = isOpen ? null : i;
                          });
                        },
                      );
                    },
                  ),
                ),

                const SizedBox(height: 10),

                // ✅ بدل AI Helper: Suggestions & Support (to school/administration)
                SizedBox(
                  width: double.infinity,
                  height: 48,
                  child: DecoratedBox(
                    decoration: BoxDecoration(
                      borderRadius: BorderRadius.circular(18),
                      gradient: const LinearGradient(
                        colors: [Color(0xFFBDE7FF), Color(0xFFCFA3FF)],
                      ),
                      boxShadow: [
                        BoxShadow(
                          color: Colors.black.withOpacity(0.12),
                          blurRadius: 12,
                          offset: const Offset(0, 8),
                        ),
                      ],
                    ),
                    child: ElevatedButton(
                      style: ElevatedButton.styleFrom(
                        backgroundColor: Colors.transparent,
                        shadowColor: Colors.transparent,
                        shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(18),
                        ),
                      ),
                      onPressed: () => _openFeedbackSheet(context),
                      child: const Text(
                        "SUGGESTIONS & SUPPORT",
                        style: TextStyle(
                          color: Colors.white,
                          fontWeight: FontWeight.w900,
                          letterSpacing: 1.1,
                        ),
                      ),
                    ),
                  ),
                ),

                const SizedBox(height: 6),
              ],
            ),
          ),
        ),
      ),
    );
  }

  Widget _faqCard({
    required FaqItem item,
    required bool isOpen,
    required VoidCallback onTap,
  }) {
    return GestureDetector(
      onTap: onTap,
      child: AnimatedContainer(
        duration: const Duration(milliseconds: 180),
        padding: const EdgeInsets.symmetric(horizontal: 18, vertical: 16),
        decoration: BoxDecoration(
          color: const Color(0xFF9ED6F2).withOpacity(0.55),
          borderRadius: BorderRadius.circular(22),
          border: Border.all(
            color: Colors.white.withOpacity(0.65),
            width: 1.1,
          ),
        ),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // Question row
            Row(
              children: [
                Expanded(
                  child: Text(
                    item.q,
                    style: const TextStyle(
                      fontSize: 16,
                      fontWeight: FontWeight.w900,
                      color: Colors.black87,
                      height: 1.25,
                    ),
                  ),
                ),
                const SizedBox(width: 10),
                AnimatedRotation(
                  duration: const Duration(milliseconds: 180),
                  turns: isOpen ? 0.5 : 0.0,
                  child: const Icon(Icons.keyboard_arrow_down_rounded, size: 34),
                ),
              ],
            ),

            // Answer (expand/collapse)
            AnimatedCrossFade(
              firstChild: const SizedBox.shrink(),
              secondChild: Padding(
                padding: const EdgeInsets.only(top: 12),
                child: Text(
                  item.a,
                  style: TextStyle(
                    fontSize: 14,
                    fontWeight: FontWeight.w700,
                    color: Colors.black.withOpacity(0.75),
                    height: 1.35,
                  ),
                ),
              ),
              crossFadeState:
                  isOpen ? CrossFadeState.showSecond : CrossFadeState.showFirst,
              duration: const Duration(milliseconds: 180),
            ),
          ],
        ),
      ),
    );
  }

  void _openFeedbackSheet(BuildContext context) {
    showModalBottomSheet(
      context: context,
      isScrollControlled: true,
      backgroundColor: Colors.transparent,
      builder: (_) {
        return Padding(
          padding: EdgeInsets.only(
            left: 14,
            right: 14,
            bottom: MediaQuery.of(context).viewInsets.bottom + 14,
          ),
          child: Container(
            padding: const EdgeInsets.all(16),
            decoration: BoxDecoration(
              color: Colors.white.withOpacity(0.92),
              borderRadius: BorderRadius.circular(22),
            ),
            child: Column(
              mainAxisSize: MainAxisSize.min,
              children: [
                Container(
                  width: 44,
                  height: 5,
                  decoration: BoxDecoration(
                    color: Colors.black.withOpacity(0.15),
                    borderRadius: BorderRadius.circular(20),
                  ),
                ),
                const SizedBox(height: 12),

                const Text(
                  "Suggestions & Support",
                  style: TextStyle(
                    fontSize: 18,
                    fontWeight: FontWeight.w900,
                    color: Color(0xFF2E4BD6),
                  ),
                ),

                const SizedBox(height: 6),

                Text(
                  "Share your feedback, report an issue, or suggest improvements. "
                  "Your message will be forwarded to the responsible team.",
                  textAlign: TextAlign.center,
                  style: TextStyle(
                    fontSize: 13,
                    fontWeight: FontWeight.w700,
                    color: Colors.black.withOpacity(0.65),
                    height: 1.25,
                  ),
                ),

                const SizedBox(height: 12),

                TextField(
                  minLines: 1,
                  maxLines: 1,
                  decoration: InputDecoration(
                    hintText: "Subject (optional)",
                    filled: true,
                    fillColor: Colors.grey.withOpacity(0.08),
                    border: OutlineInputBorder(
                      borderRadius: BorderRadius.circular(16),
                      borderSide: BorderSide.none,
                    ),
                  ),
                ),

                const SizedBox(height: 10),

                TextField(
                  minLines: 3,
                  maxLines: 6,
                  decoration: InputDecoration(
                    hintText: "Write your message here...",
                    filled: true,
                    fillColor: Colors.grey.withOpacity(0.08),
                    border: OutlineInputBorder(
                      borderRadius: BorderRadius.circular(16),
                      borderSide: BorderSide.none,
                    ),
                  ),
                ),

                const SizedBox(height: 12),

                SizedBox(
                  width: double.infinity,
                  height: 44,
                  child: ElevatedButton(
                    style: ElevatedButton.styleFrom(
                      backgroundColor: const Color(0xFF2E4BD6),
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(16),
                      ),
                    ),
                    onPressed: () {
                      Navigator.pop(context);
                      // ✅ لاحقاً: اربطيه بإرسال (Firebase/Email/API)
                      // حاليا UI فقط
                    },
                    child: const Text(
                      "SEND",
                      style: TextStyle(
                        color: Colors.white,
                        fontWeight: FontWeight.w900,
                        letterSpacing: 1.0,
                      ),
                    ),
                  ),
                ),
              ],
            ),
          ),
        );
      },
    );
  }
}

class FaqItem {
  final String q;
  final String a;

  const FaqItem({required this.q, required this.a});
}