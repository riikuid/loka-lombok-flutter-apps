import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:go_router/go_router.dart';
import 'package:loka_lombok/features/chat/presentation/cubit/chat_cubit.dart';
import 'package:loka_lombok/features/chat/presentation/screens/chat_screen.dart';
import 'package:loka_lombok/features/chat/repositories/chat_repository.dart';

final routes = GoRouter(
  initialLocation: '/',
  routes: [
    GoRoute(
      path: '/',
      builder: (context, state) => BlocProvider(
        create: (_) => ChatCubit(ChatRepository()),
        child: const ChatScreen(),
      ),
    ),
  ],
);
