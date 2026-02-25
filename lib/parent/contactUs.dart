import 'package:flutter/material.dart';
import '../common/colorStyle.dart';

class ContactUsScreen extends StatefulWidget {
  final bool showBackArrow; // ✅ جديد

  const ContactUsScreen({
    super.key,
    this.showBackArrow = false, // ✅ الافتراضي بدون سهم
  });

  @override
  State<ContactUsScreen> createState() => _ContactUsScreenState();
}

class _ContactUsScreenState extends State<ContactUsScreen> {
  final TextEditingController _msgCtrl = TextEditingController();

  late final List<_ChatMsg> _messages = [
    _ChatMsg(
      text:
          "Hi! How can I help you today?\nWe are more than happy to help you from 7AM to 3PM.",
      isMe: false,
      kind: _MsgKind.admin,
    ),
  ];

  @override
  void dispose() {
    _msgCtrl.dispose();
    super.dispose();
  }

  void _send() {
    final text = _msgCtrl.text.trim();
    if (text.isEmpty) return;

    setState(() {
      _messages.add(_ChatMsg(text: text, isMe: true, kind: _MsgKind.user));
      _msgCtrl.clear();

      // ✅ كل مرة تكتبين، يرد بنفس البابل (Got it + ✅)
      _messages.add(
        _ChatMsg(
          text: "Got it,\n✅ We'll get back to you.",
          isMe: false,
          kind: _MsgKind.adminConfirm,
        ),
      );
    });
  }

  void _callAdmin() {
    ScaffoldMessenger.of(context).showSnackBar(
      const SnackBar(content: Text("Calling admin 📞")),
    );
  }

  void _goBack() {
    if (Navigator.canPop(context)) {
      Navigator.pop(context);
    }
  }

  @override
  Widget build(BuildContext context) {
    const darkTitleColor = Color(0xFF2E3A8C);

    return Scaffold(
      backgroundColor: Colors.transparent,
      body: Container(
        width: double.infinity,
        height: double.infinity,
        decoration: BoxDecoration(gradient: AppColors.mainGradient),
        child: SafeArea(
          child: Padding(
            padding: const EdgeInsets.all(18),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                /// Top Row: Back (اختياري) + Call (left) + Logo (right)
                Row(
                  children: [
                    if (widget.showBackArrow) ...[
                      IconButton(
                        onPressed: _goBack,
                        icon: const Icon(Icons.arrow_back_ios_new),
                        iconSize: 26,
                        color: Colors.black87,
                        splashRadius: 22,
                      ),
                      const SizedBox(width: 2),
                    ],

                    IconButton(
                      onPressed: _callAdmin,
                      icon: const Icon(Icons.call),
                      iconSize: 34, // ✅ أكبر شوي
                      color: Colors.black87,
                      splashRadius: 24,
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

                const SizedBox(height: 8),

                const Text(
                  "Contact Us",
                  style: TextStyle(
                    fontSize: 26,
                    fontWeight: FontWeight.w900,
                    color: darkTitleColor,
                  ),
                ),

                const SizedBox(height: 14),

                /// Chat box
                Expanded(
                  child: Container(
                    width: double.infinity,
                    padding: const EdgeInsets.all(14),
                    decoration: BoxDecoration(
                      color: Colors.white.withOpacity(0.35),
                      borderRadius: BorderRadius.circular(26),
                    ),
                    child: Column(
                      children: [
                        Expanded(
                          child: ListView.builder(
                            itemCount: _messages.length,
                            itemBuilder: (_, i) {
                              final m = _messages[i];

                              final align = m.isMe
                                  ? Alignment.centerRight
                                  : Alignment.centerLeft;

                              final bubbleColor = m.isMe
                                  ? Colors.white.withOpacity(0.75)
                                  : (m.kind == _MsgKind.adminConfirm
                                      ? Colors.white.withOpacity(0.72)
                                      : Colors.white.withOpacity(0.55));

                              return Align(
                                alignment: align,
                                child: Container(
                                  margin:
                                      const EdgeInsets.symmetric(vertical: 6),
                                  padding: const EdgeInsets.symmetric(
                                    horizontal: 14,
                                    vertical: 10,
                                  ),
                                  constraints:
                                      const BoxConstraints(maxWidth: 340),
                                  decoration: BoxDecoration(
                                    color: bubbleColor,
                                    borderRadius: BorderRadius.circular(18),
                                    border: m.kind == _MsgKind.adminConfirm
                                        ? Border.all(
                                            color:
                                                Colors.green.withOpacity(0.22),
                                            width: 1.2,
                                          )
                                        : null,
                                  ),
                                  child: _bubbleText(m),
                                ),
                              );
                            },
                          ),
                        ),

                        const SizedBox(height: 12),

                        /// Input row
                        Container(
                          padding: const EdgeInsets.symmetric(
                              horizontal: 10, vertical: 8),
                          decoration: BoxDecoration(
                            color: Colors.white.withOpacity(0.65),
                            borderRadius: BorderRadius.circular(18),
                          ),
                          child: Row(
                            children: [
                              IconButton(
                                onPressed: () {},
                                icon: const Icon(Icons.add, size: 22),
                                splashRadius: 20,
                              ),
                              Expanded(
                                child: TextField(
                                  controller: _msgCtrl,
                                  textInputAction: TextInputAction.send,
                                  onSubmitted: (_) => _send(),
                                  decoration: const InputDecoration(
                                    hintText: "Hello...",
                                    border: InputBorder.none,
                                    isDense: true,
                                  ),
                                ),
                              ),
                              IconButton(
                                onPressed: _send,
                                icon: const Icon(Icons.send, size: 22),
                                splashRadius: 20,
                              ),
                            ],
                          ),
                        ),
                      ],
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

  /// ✅ هنا الإبداع: نخلي ✅ خضراء داخل النص
  Widget _bubbleText(_ChatMsg m) {
    final baseStyle = TextStyle(
      fontSize: 14.5,
      fontWeight: FontWeight.w700,
      color: Colors.black.withOpacity(0.80),
      height: 1.25,
    );

    if (m.kind == _MsgKind.adminConfirm) {
      return RichText(
        text: TextSpan(
          style: baseStyle,
          children: const [
            TextSpan(text: "Got it"),
            TextSpan(
              text: " ✅ ",
              style: TextStyle(color: Colors.green, fontWeight: FontWeight.w900),
            ),
            TextSpan(text: "We'll get back to you!"),
          ],
        ),
      );
    }

    return Text(m.text, style: baseStyle);
  }
}

enum _MsgKind { user, admin, adminConfirm }

class _ChatMsg {
  final String text;
  final bool isMe;
  final _MsgKind kind;

  _ChatMsg({
    required this.text,
    required this.isMe,
    required this.kind,
  });
}