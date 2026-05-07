import 'package:loka_lombok/core/result.dart';
import 'package:loka_lombok/core/usecase.dart';
import 'package:loka_lombok/features/chat/models/chat_response.dart';
import 'package:loka_lombok/features/chat/repositories/chat_repository.dart';

class SendMessageUseCase implements UseCase<Result<ChatResponse>, String> {
  final ChatRepository _repo;
  const SendMessageUseCase(this._repo);

  @override
  Future<Result<ChatResponse>> call(String query) => _repo.send(query);
}
