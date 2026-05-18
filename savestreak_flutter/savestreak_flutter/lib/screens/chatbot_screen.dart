import 'package:flutter/material.dart';

import '../theme/app_theme.dart';

class ChatbotScreen extends StatefulWidget {
  const ChatbotScreen({super.key});

  @override
  State<ChatbotScreen> createState() => _ChatbotScreenState();
}

class _ChatbotScreenState extends State<ChatbotScreen> {
  final _controller = TextEditingController();
  final _messages = <_ChatMessage>[
    _ChatMessage(
      role: _Role.bot,
      text: "Hi! I'm your finance buddy. Ask me about budgeting, streaks or saving tips.",
    ),
  ];

  // Simple keyword-based mocked responses.
  String _mockResponse(String input) {
    final t = input.toLowerCase();
    if (t.contains('streak')) {
      return "Streaks reward consistency. Save even ₹10 daily — momentum beats amount.";
    }
    if (t.contains('save') || t.contains('saving')) {
      return "Try the 50/30/20 rule: needs / wants / savings. Automate the 20% on payday.";
    }
    if (t.contains('budget')) {
      return "Track every rupee for 1 week first. Visibility kills overspend.";
    }
    if (t.contains('invest')) {
      return "Index funds + SIPs are a low-effort way to start. Don't invest emergency money.";
    }
    if (t.contains('trip') || t.contains('fuel')) {
      return "Use the Trip Estimator tab — distance / mileage × fuel price gives you exact cost.";
    }
    return "Good question! In a real build I'd plug into an LLM. For now: spend < earn, repeat.";
  }

  void _send() {
    final text = _controller.text.trim();
    if (text.isEmpty) return;
    setState(() {
      _messages.add(_ChatMessage(role: _Role.user, text: text));
    });
    _controller.clear();

    Future.delayed(const Duration(milliseconds: 450), () {
      if (!mounted) return;
      setState(() {
        _messages.add(_ChatMessage(role: _Role.bot, text: _mockResponse(text)));
      });
    });
  }

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final bottom = MediaQuery.of(context).viewInsets.bottom;
    return Padding(
      padding: EdgeInsets.only(bottom: bottom),
      child: Container(
        height: MediaQuery.of(context).size.height * 0.75,
        decoration: const BoxDecoration(
          color: AppTheme.surface,
          borderRadius: BorderRadius.vertical(top: Radius.circular(28)),
        ),
        child: Column(
          children: [
            const SizedBox(height: 8),
            Container(
              width: 48, height: 4,
              decoration: BoxDecoration(
                color: AppTheme.textSecondary,
                borderRadius: BorderRadius.circular(2),
              ),
            ),
            Padding(
              padding: const EdgeInsets.all(16),
              child: Row(
                children: [
                  CircleAvatar(
                    backgroundColor: AppTheme.accent,
                    child: const Icon(Icons.smart_toy_outlined, color: Colors.white),
                  ),
                  const SizedBox(width: 12),
                  const Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text('Finance Buddy',
                          style: TextStyle(
                            color: AppTheme.textPrimary,
                            fontWeight: FontWeight.w700, fontSize: 16,
                          )),
                      Text('Mocked AI assistant',
                          style: TextStyle(
                            color: AppTheme.textSecondary, fontSize: 12,
                          )),
                    ],
                  ),
                ],
              ),
            ),
            const Divider(color: AppTheme.surfaceElevated, height: 1),
            Expanded(
              child: ListView.builder(
                padding: const EdgeInsets.all(16),
                itemCount: _messages.length,
                itemBuilder: (_, i) => _bubble(_messages[i]),
              ),
            ),
            Padding(
              padding: const EdgeInsets.fromLTRB(12, 8, 12, 12),
              child: Row(
                children: [
                  Expanded(
                    child: TextField(
                      controller: _controller,
                      style: const TextStyle(color: AppTheme.textPrimary),
                      decoration: const InputDecoration(
                        hintText: 'Ask a money question…',
                        hintStyle: TextStyle(color: AppTheme.textSecondary),
                      ),
                      onSubmitted: (_) => _send(),
                    ),
                  ),
                  const SizedBox(width: 8),
                  CircleAvatar(
                    backgroundColor: AppTheme.accent,
                    child: IconButton(
                      icon: const Icon(Icons.send, color: Colors.white),
                      onPressed: _send,
                    ),
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _bubble(_ChatMessage m) {
    final isUser = m.role == _Role.user;
    return Align(
      alignment: isUser ? Alignment.centerRight : Alignment.centerLeft,
      child: Container(
        margin: const EdgeInsets.symmetric(vertical: 4),
        padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 10),
        constraints: BoxConstraints(maxWidth: MediaQuery.of(context).size.width * 0.75),
        decoration: BoxDecoration(
          color: isUser ? AppTheme.accent : AppTheme.surfaceElevated,
          borderRadius: BorderRadius.only(
            topLeft: const Radius.circular(16),
            topRight: const Radius.circular(16),
            bottomLeft: Radius.circular(isUser ? 16 : 4),
            bottomRight: Radius.circular(isUser ? 4 : 16),
          ),
        ),
        child: Text(
          m.text,
          style: TextStyle(
            color: isUser ? Colors.white : AppTheme.textPrimary,
          ),
        ),
      ),
    );
  }
}

enum _Role { user, bot }

class _ChatMessage {
  final _Role role;
  final String text;
  _ChatMessage({required this.role, required this.text});
}
