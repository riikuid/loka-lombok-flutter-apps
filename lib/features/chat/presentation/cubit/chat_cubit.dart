import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:loka_lombok/core/result.dart';
import 'package:loka_lombok/features/chat/models/chat_message.dart';
import 'package:loka_lombok/features/chat/repositories/chat_repository.dart';
import 'package:loka_lombok/features/chat/usecases/send_message_usecase.dart';

import 'chat_state.dart';

class ChatCubit extends Cubit<ChatState> {
  final ChatRepository _repo;
  late final SendMessageUseCase _sendMessage;

  ChatCubit(this._repo) : super(const ChatState()) {
    _sendMessage = SendMessageUseCase(_repo);
  }

  Future<void> sendMessage(String query) async {
    final trimmed = query.trim();
    if (trimmed.isEmpty) return;

    final userMsg = UserMessage(trimmed);
    final loadingMsg = LoadingMessage();

    emit(state.copyWith(
      messages: [...state.messages, userMsg, loadingMsg],
      isLoading: true,
    ));

    final result = await _sendMessage(trimmed);

    final msgs = List<ChatMessage>.from(state.messages)
      ..removeWhere((m) => m.id == loadingMsg.id);

    switch (result) {
      case Success(:final value):
        emit(state.copyWith(
          messages: [
            ...msgs,
            AiMessage(answer: value.answer, places: value.places),
          ],
          isLoading: false,
        ));
      case Failed(:final message):
        emit(state.copyWith(
          messages: [...msgs, ErrorMessage(trimmed)],
          isLoading: false,
        ));
        // ignore: unused_local_variable
        final _ = message;
      case Cancelled():
        emit(state.copyWith(messages: msgs, isLoading: false));
    }
  }

  void cancel() {
    _repo.cancel();
  }

  Future<void> retry(String failedQuery) async {
    final msgs = List<ChatMessage>.from(state.messages)
      ..removeWhere((m) => m is ErrorMessage && m.failedQuery == failedQuery);
    emit(state.copyWith(messages: msgs));
    await sendMessage(failedQuery);
  }

  void clearAll() {
    if (state.isLoading) _repo.cancel();
    emit(const ChatState());
  }
}
