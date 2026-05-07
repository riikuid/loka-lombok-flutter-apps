import 'package:flutter/material.dart';
import 'package:loka_lombok/core/styles/colors.dart';

class ChatComposer extends StatefulWidget {
  final bool isLoading;
  final void Function(String text) onSend;
  final VoidCallback onStop;
  final TextEditingController controller;

  const ChatComposer({
    super.key,
    required this.isLoading,
    required this.onSend,
    required this.onStop,
    required this.controller,
  });

  @override
  State<ChatComposer> createState() => _ChatComposerState();
}

class _ChatComposerState extends State<ChatComposer> {
  bool _hasText = false;

  @override
  void initState() {
    super.initState();
    widget.controller.addListener(_onTextChanged);
  }

  void _onTextChanged() {
    final hasText = widget.controller.text.trim().isNotEmpty;
    if (hasText != _hasText) setState(() => _hasText = hasText);
  }

  @override
  void dispose() {
    widget.controller.removeListener(_onTextChanged);
    super.dispose();
  }

  void _handleSend() {
    final text = widget.controller.text.trim();
    if (text.isEmpty) return;
    widget.onSend(text);
    widget.controller.clear();
    setState(() => _hasText = false);
  }

  @override
  Widget build(BuildContext context) {
    return Container(
      decoration: const BoxDecoration(
        color: AppColors.background,
        border: Border(top: BorderSide(color: AppColors.divider, width: 1)),
      ),
      padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
      child: SafeArea(
        top: false,
        child: Row(
          children: [
            Expanded(
              child: Container(
                decoration: BoxDecoration(
                  color: Colors.white,
                  borderRadius: BorderRadius.circular(28),
                  border: Border.all(color: AppColors.cardBorder),
                ),
                child: TextField(
                  controller: widget.controller,
                  textInputAction: TextInputAction.send,
                  maxLines: null,
                  onSubmitted: (_) => _handleSend(),
                  decoration: const InputDecoration(
                    hintText: 'Tulis pertanyaan tentang wisata',
                    hintStyle: TextStyle(
                      color: AppColors.textSecondary,
                      fontSize: 15,
                    ),
                    border: InputBorder.none,
                    contentPadding: EdgeInsets.symmetric(
                      horizontal: 18,
                      vertical: 12,
                    ),
                  ),
                ),
              ),
            ),
            const SizedBox(width: 10),
            _SendButton(
              isLoading: widget.isLoading,
              hasText: _hasText,
              onSend: _handleSend,
              onStop: widget.onStop,
            ),
          ],
        ),
      ),
    );
  }
}

class _SendButton extends StatelessWidget {
  final bool isLoading;
  final bool hasText;
  final VoidCallback onSend;
  final VoidCallback onStop;

  const _SendButton({
    required this.isLoading,
    required this.hasText,
    required this.onSend,
    required this.onStop,
  });

  @override
  Widget build(BuildContext context) {
    final active = isLoading || hasText;
    return AnimatedContainer(
      duration: const Duration(milliseconds: 200),
      width: 48,
      height: 48,
      child: Material(
        color: active ? AppColors.accent : AppColors.accent.withAlpha(100),
        borderRadius: BorderRadius.circular(24),
        child: InkWell(
          borderRadius: BorderRadius.circular(24),
          onTap: isLoading ? onStop : (hasText ? onSend : null),
          child: Center(
            child: Icon(
              isLoading ? Icons.stop_rounded : Icons.send_rounded,
              color: Colors.white,
              size: 22,
            ),
          ),
        ),
      ),
    );
  }
}
