import 'package:flutter/material.dart';
import 'package:intl/intl.dart';
import 'package:provider/provider.dart';

import '../../theme/app_colors.dart';
import '../../theme/app_text_styles.dart';
import '../../theme/app_theme.dart';
import '../../widgets/butterfly_logo.dart';
import '../../widgets/valkryia_chip.dart';
import '../onboarding/onboarding_controller.dart';

class AiChatScreen extends StatefulWidget {
  const AiChatScreen({super.key});

  @override
  State<AiChatScreen> createState() => _AiChatScreenState();
}

class _AiChatScreenState extends State<AiChatScreen> {
  final _controller = TextEditingController();
  final _scrollController = ScrollController();
  final _messages = <_ChatMessage>[
    _ChatMessage(
      text:
          "Hi Priya! I'm Valkryia, your personal health companion. Ask me anything about PMOS, your cycle, or your symptoms.",
      isUser: false,
      time: DateTime.now().subtract(const Duration(minutes: 5)),
    ),
    _ChatMessage(
      text: 'What lifestyle changes help with insulin resistance?',
      isUser: true,
      time: DateTime.now().subtract(const Duration(minutes: 4)),
    ),
    _ChatMessage(
      text:
          'Focus on low-glycemic meals, regular movement after meals, adequate sleep, and stress management. A clinician can personalize this for your labs and symptoms.',
      isUser: false,
      time: DateTime.now().subtract(const Duration(minutes: 3)),
    ),
  ];

  static const _suggestions = [
    'What causes PMOS?',
    'How do I manage insulin resistance?',
    'What foods help with hormonal balance?',
    'What are the symptoms of PMOS?',
  ];

  @override
  void dispose() {
    _controller.dispose();
    _scrollController.dispose();
    super.dispose();
  }

  void _send([String? text]) {
    final content = (text ?? _controller.text).trim();
    if (content.isEmpty) return;
    setState(() {
      _messages.add(
        _ChatMessage(text: content, isUser: true, time: DateTime.now()),
      );
      _controller.clear();
    });
    _scrollToBottom();
    Future.delayed(const Duration(milliseconds: 600), () {
      if (!mounted) return;
      setState(() {
        _messages.add(
          _ChatMessage(
            text:
                'Thank you for your question. For personalized guidance, please discuss this with your healthcare provider. I can share general wellness information in the meantime.',
            isUser: false,
            time: DateTime.now(),
          ),
        );
      });
      _scrollToBottom();
    });
  }

  void _scrollToBottom() {
    WidgetsBinding.instance.addPostFrameCallback((_) {
      if (_scrollController.hasClients) {
        _scrollController.animateTo(
          _scrollController.position.maxScrollExtent,
          duration: const Duration(milliseconds: 300),
          curve: Curves.easeOut,
        );
      }
    });
  }

  @override
  Widget build(BuildContext context) {
    final name = context.watch<OnboardingController>().profile.name;
    final timeFormat = DateFormat('h:mm a');

    return Scaffold(
      backgroundColor: AppColors.kBackground,
      appBar: AppBar(
        automaticallyImplyLeading: false,
        title: Row(
          children: [
            const ButterflyLogo(size: 32),
            const SizedBox(width: 12),
            Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text('Valkryia', style: AppTextStyles.kHeading3),
                Text(
                  'Your health companion',
                  style: AppTextStyles.kCaption,
                ),
              ],
            ),
          ],
        ),
      ),
      body: Column(
        children: [
          Expanded(
            child: ListView.builder(
              controller: _scrollController,
              padding: const EdgeInsets.all(AppTheme.screenPadding),
              itemCount: _messages.length,
              itemBuilder: (context, index) {
                final msg = _messages[index];
                final displayText = index == 0 && !msg.isUser
                    ? msg.text.replaceFirst('Priya', name)
                    : msg.text;
                return _ChatBubble(
                  text: displayText,
                  isUser: msg.isUser,
                  time: timeFormat.format(msg.time),
                );
              },
            ),
          ),
          Container(
            color: AppColors.kSurface,
            padding: const EdgeInsets.symmetric(vertical: 8),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                SizedBox(
                  height: 40,
                  child: ListView.separated(
                    scrollDirection: Axis.horizontal,
                    padding: const EdgeInsets.symmetric(
                      horizontal: AppTheme.screenPadding,
                    ),
                    itemCount: _suggestions.length,
                    separatorBuilder: (_, _) => const SizedBox(width: 8),
                    itemBuilder: (context, i) {
                      return ValkryiaChip(
                        label: _suggestions[i],
                        selected: false,
                        onSelected: (_) => _send(_suggestions[i]),
                      );
                    },
                  ),
                ),
                Padding(
                  padding: const EdgeInsets.symmetric(
                    horizontal: AppTheme.screenPadding,
                    vertical: 4,
                  ),
                  child: Text(
                    '⚠️ Not a diagnosis. Always consult a qualified doctor.',
                    style: AppTextStyles.kCaption.copyWith(
                      fontStyle: FontStyle.italic,
                    ),
                  ),
                ),
                Padding(
                  padding: const EdgeInsets.fromLTRB(
                    AppTheme.screenPadding,
                    0,
                    AppTheme.screenPadding,
                    8,
                  ),
                  child: Row(
                    children: [
                      Expanded(
                        child: TextField(
                          controller: _controller,
                          decoration: InputDecoration(
                            hintText: 'Ask Valkryia...',
                            hintStyle: AppTextStyles.kBodyMedium.copyWith(
                              color: AppColors.kTextHint,
                            ),
                            contentPadding: const EdgeInsets.symmetric(
                              horizontal: 16,
                              vertical: 12,
                            ),
                            border: OutlineInputBorder(
                              borderRadius: BorderRadius.circular(100),
                              borderSide: const BorderSide(
                                color: AppColors.kDivider,
                              ),
                            ),
                            enabledBorder: OutlineInputBorder(
                              borderRadius: BorderRadius.circular(100),
                              borderSide: const BorderSide(
                                color: AppColors.kDivider,
                              ),
                            ),
                            focusedBorder: OutlineInputBorder(
                              borderRadius: BorderRadius.circular(100),
                              borderSide: const BorderSide(
                                color: AppColors.kPrimary,
                              ),
                            ),
                          ),
                          onSubmitted: (_) => _send(),
                        ),
                      ),
                      const SizedBox(width: 8),
                      Material(
                        color: AppColors.kPrimary,
                        shape: const CircleBorder(),
                        child: IconButton(
                          icon: const Icon(Icons.send_rounded, color: Colors.white),
                          onPressed: () => _send(),
                        ),
                      ),
                    ],
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}

class _ChatMessage {
  _ChatMessage({
    required this.text,
    required this.isUser,
    required this.time,
  });

  final String text;
  final bool isUser;
  final DateTime time;
}

class _ChatBubble extends StatelessWidget {
  const _ChatBubble({
    required this.text,
    required this.isUser,
    required this.time,
  });

  final String text;
  final bool isUser;
  final String time;

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 16),
      child: Column(
        crossAxisAlignment:
            isUser ? CrossAxisAlignment.end : CrossAxisAlignment.start,
        children: [
          Container(
            constraints: BoxConstraints(
              maxWidth: MediaQuery.sizeOf(context).width * 0.78,
            ),
            padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
            decoration: BoxDecoration(
              color: isUser ? AppColors.kPrimaryDark : AppColors.kAccentPink,
              borderRadius: BorderRadius.only(
                topLeft: const Radius.circular(16),
                topRight: const Radius.circular(16),
                bottomLeft: Radius.circular(isUser ? 16 : 4),
                bottomRight: Radius.circular(isUser ? 4 : 16),
              ),
            ),
            child: Text(
              text,
              style: AppTextStyles.kBodyMedium.copyWith(
                color: isUser ? Colors.white : AppColors.kPrimary,
              ),
            ),
          ),
          const SizedBox(height: 4),
          Text(time, style: AppTextStyles.kCaption),
        ],
      ),
    );
  }
}
