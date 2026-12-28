import 'package:chat_app/constants.dart';
import 'package:chat_app/models/message.dart';
import 'package:flutter/material.dart';
import 'package:chat_app/constants.dart';
class ChatBuble extends StatelessWidget {
   const ChatBuble({
    super.key,
    required this.message,
  });
  final Message message;
  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.only(left: 16, top: 32, bottom: 32, right: 132),
      margin: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
      decoration: const BoxDecoration(
        borderRadius: BorderRadius.only(
          topLeft: Radius.circular(32),
          topRight: Radius.circular(32),
          bottomLeft: Radius.circular(32),
        ),
        color: s,
      ),
      child: Text(
        message.message,
        style: TextStyle(
          color: Colors.white,
        ),
      ),
    );
  }
}

class ChatBubleforfriend extends StatelessWidget {
   const ChatBubleforfriend({
    super.key,
    required this.message,
  });
  final Message message;
  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.only(left: 16, top: 32, bottom: 32, right: 132),
      margin: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
      decoration: const BoxDecoration(
        borderRadius: BorderRadius.only(
          topLeft: Radius.circular(32),
          topRight: Radius.circular(32),
          bottomRight: Radius.circular(32),
        ),
        //color: Color.fromARGB(255, 205, 190, 211),
        color: Colors.grey,
      ),
      child: Text(
        message.message,
        style: TextStyle(
          color: Colors.black,
        ),
      ),
    );
  }
}
