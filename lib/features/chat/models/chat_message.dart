import 'place.dart';

int _idCounter = 0;
String _nextId() => (++_idCounter).toString();

sealed class ChatMessage {
  final String id;
  const ChatMessage(this.id);
}

class UserMessage extends ChatMessage {
  final String text;
  UserMessage(this.text) : super(_nextId());
}

class AiMessage extends ChatMessage {
  final String answer;
  final List<Place> places;
  AiMessage({required this.answer, required this.places}) : super(_nextId());
}

class LoadingMessage extends ChatMessage {
  LoadingMessage() : super(_nextId());
}

class ErrorMessage extends ChatMessage {
  final String failedQuery;
  ErrorMessage(this.failedQuery) : super(_nextId());
}
