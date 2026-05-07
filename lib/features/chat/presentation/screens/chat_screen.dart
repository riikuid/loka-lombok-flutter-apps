import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:loka_lombok/core/styles/colors.dart';
import 'package:loka_lombok/features/chat/models/chat_message.dart';
import 'package:loka_lombok/features/chat/presentation/cubit/chat_cubit.dart';
import 'package:loka_lombok/features/chat/presentation/cubit/chat_state.dart';
import 'package:loka_lombok/features/chat/presentation/widgets/ai_bubble.dart';
import 'package:loka_lombok/features/chat/presentation/widgets/chat_composer.dart';
import 'package:loka_lombok/features/chat/presentation/widgets/error_bubble.dart';
import 'package:loka_lombok/features/chat/presentation/widgets/loading_bubble.dart';
import 'package:loka_lombok/features/chat/presentation/widgets/suggested_prompts.dart';
import 'package:loka_lombok/features/chat/presentation/widgets/user_bubble.dart';

class ChatScreen extends StatefulWidget {
  const ChatScreen({super.key});

  @override
  State<ChatScreen> createState() => _ChatScreenState();
}

class _ChatScreenState extends State<ChatScreen> {
  final _scrollController = ScrollController();
  final _textController = TextEditingController();

  @override
  void dispose() {
    _scrollController.dispose();
    _textController.dispose();
    super.dispose();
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

  void _sendMessage(String text) {
    context.read<ChatCubit>().sendMessage(text);
    _scrollToBottom();
  }

  void _handleChipTap(String prompt) {
    _textController.text = prompt;
    _sendMessage(prompt);
    _textController.clear();
  }

  Future<void> _confirmClear() async {
    final cubit = context.read<ChatCubit>();
    final confirmed = await showDialog<bool>(
      context: context,
      builder: (_) => AlertDialog(
        title: const Text('Hapus percakapan'),
        content: const Text('Hapus semua percakapan ini?'),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(context, false),
            child: const Text('Batal'),
          ),
          TextButton(
            onPressed: () => Navigator.pop(context, true),
            style: TextButton.styleFrom(foregroundColor: AppColors.accent),
            child: const Text('Hapus'),
          ),
        ],
      ),
    );
    if (confirmed == true) cubit.clearAll();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: _buildAppBar(),
      body: Column(
        children: [
          Expanded(
            child: BlocConsumer<ChatCubit, ChatState>(
              listener: (_, state) {
                if (state.messages.isNotEmpty) _scrollToBottom();
              },
              builder: (_, state) {
                if (state.messages.isEmpty) {
                  return SuggestedPrompts(onTap: _handleChipTap);
                }
                return ListView.builder(
                  controller: _scrollController,
                  padding: const EdgeInsets.symmetric(vertical: 12),
                  itemCount: state.messages.length,
                  itemBuilder: (_, i) => _buildMessage(state.messages[i]),
                );
              },
            ),
          ),
          BlocBuilder<ChatCubit, ChatState>(
            builder: (context, state) => ChatComposer(
              isLoading: state.isLoading,
              controller: _textController,
              onSend: _sendMessage,
              onStop: () => context.read<ChatCubit>().cancel(),
            ),
          ),
        ],
      ),
    );
  }

  PreferredSizeWidget _buildAppBar() {
    return PreferredSize(
      preferredSize: const Size.fromHeight(70),
      child: Container(
        color: AppColors.background,
        child: SafeArea(
          bottom: false,
          child: Padding(
            padding: const EdgeInsets.fromLTRB(20, 8, 8, 8),
            child: Row(
              children: [
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      Text(
                        'Loka Lombok',
                        style: GoogleFonts.plusJakartaSans(
                          fontSize: 18,
                          fontWeight: FontWeight.bold,
                          color: AppColors.textPrimary,
                        ),
                      ),
                      const SizedBox(height: 3),
                      Row(
                        children: [
                          Container(
                            width: 7,
                            height: 7,
                            decoration: const BoxDecoration(
                              color: AppColors.accent,
                              shape: BoxShape.circle,
                            ),
                          ),
                          const SizedBox(width: 6),
                          Text(
                            'Siap bantu cari wisata, rute, dan suasana tempat',
                            style: GoogleFonts.plusJakartaSans(
                              fontSize: 12,
                              color: AppColors.textSecondary,
                            ),
                          ),
                        ],
                      ),
                    ],
                  ),
                ),
                BlocBuilder<ChatCubit, ChatState>(
                  builder: (context, state) => IconButton(
                    icon: const Icon(Icons.delete_outline_rounded),
                    color: state.messages.isEmpty
                        ? AppColors.textSecondary.withAlpha(100)
                        : AppColors.textSecondary,
                    onPressed:
                        state.messages.isEmpty ? null : _confirmClear,
                    tooltip: 'Hapus percakapan',
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }

  Widget _buildMessage(ChatMessage msg) {
    return switch (msg) {
      UserMessage(:final text) => UserBubble(text: text),
      AiMessage(:final answer, :final places) =>
        AiBubble(answer: answer, places: places),
      LoadingMessage() => const LoadingBubble(),
      ErrorMessage(:final failedQuery) => ErrorBubble(
          onRetry: () => context.read<ChatCubit>().retry(failedQuery),
        ),
    };
  }
}
