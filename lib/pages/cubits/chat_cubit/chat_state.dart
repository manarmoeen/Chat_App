// ignore_for_file: must_be_immutable

part of 'chat_cubit.dart';

@immutable
sealed class ChatState {
  final List<Message> messages;
  ChatState(this.messages);
}

final class ChatInitial extends ChatState {
  ChatInitial(super.messages);
}

final class ChatSuccess extends ChatState {
  ChatSuccess(super.messages);
  //ChatSuccess({required this.messages});
}
