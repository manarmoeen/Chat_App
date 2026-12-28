// ignore_for_file: must_be_immutable

import 'dart:developer';

import 'package:chat_app/constants.dart';
import 'package:chat_app/models/message.dart';
import 'package:chat_app/pages/cubits/chat_cubit/chat_cubit.dart';
import 'package:chat_app/widget/chat_buble.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

//final CollectionReference<Map<String, dynamic>>? messages;
class Chatpage extends StatelessWidget {
  final int? indexm;
  final String? email;
  Chatpage({super.key, this.indexm, this.email});

  static String id = 'Chatpage';

  final _controller = ScrollController();
  List<Message> messagesList = [];
  TextEditingController controller = TextEditingController();

  @override
  Widget build(BuildContext context) {
    //  String email = ModalRoute.of(context)!.settings.arguments as String;

    final Map<String, dynamic>? args =
        ModalRoute.of(context)!.settings.arguments as Map<String, dynamic>?;
    final int indexm = args?['index'];
    // log(args?['indexm']);
    final String? email = args?['email'];

    //final chatCubit = BlocProvider.of<ChatCubit>(context);
    //final messages = chatCubit.messages;

    log('$email');
    // return StreamBuilder<QuerySnapshot>(
    //   stream:
    //       messages[indexm!]!.orderBy(KCreatedAt, descending: true).snapshots(),
    //   builder: (context, snapshot) {
    //     print("snapshot:${snapshot.data}");
    //     if (snapshot.hasData) {
    //       List<Message> messagesList = [];
    //       for (int i = 0; i < snapshot.data!.docs.length; i++) {
    //         messagesList.add(Message.fromJson(snapshot.data!.docs[i]));
    //       }
    //  BlocProvider(create: (context) => ChatCubit());
    return Scaffold(
      appBar: AppBar(
        automaticallyImplyLeading: false,
        backgroundColor: kPrimaryColor,
        title: const Row(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            //Image.asset('مسار اللوغو'),
            Text('Chat'),
          ],
        ),
      ),
      body: BlocProvider(
        create: (context) => ChatCubit(),
        child: BlocConsumer<ChatCubit, ChatState>(
          listener: (context, state) {
            log(state.toString());
            messagesList = state.messages;
            log(messagesList.toString());
          },
          builder: (context, state) {
            return Column(
              children: [
                Expanded(
                  child: ListView.builder(
                      reverse: true,
                      controller: _controller,
                      itemCount: messagesList.length,
                      itemBuilder: (context, index) {
                        return messagesList[index].id == email
                            ? Align(
                                alignment: Alignment.centerRight,
                                child: ChatBuble(
                                  message: messagesList[index],
                                ),
                              )
                            : Align(
                                alignment: Alignment.centerLeft,
                                child: ChatBubleforfriend(
                                    message: messagesList[index]));
                      }),
                ),
                Padding(
                  padding: const EdgeInsets.all(16),
                  child: TextField(
                    controller: controller,
                    onSubmitted: (data) {
                      //final chatCubit = BlocProvider.of<ChatCubit>(context);

                      BlocProvider.of<ChatCubit>(context).sendMessage(
                          message: data, email: email!, index: indexm);
                      controller.clear();
                      _controller.animateTo(0,
                          duration: const Duration(seconds: 1),
                          curve: Curves.fastOutSlowIn);
                    },
                    decoration: InputDecoration(
                      hintText: 'Send Message',
                      suffixIcon: IconButton(
                        icon: const Icon(Icons.send),
                        color: kPrimaryColor,
                        onPressed: () {
                          //  FocuseScope.of(context).unfocus();
                        },
                      ),
                      border: OutlineInputBorder(
                        borderRadius: BorderRadius.circular(16),
                      ),
                      enabledBorder: OutlineInputBorder(
                        borderRadius: BorderRadius.circular(16),
                        borderSide: const BorderSide(
                          color: kPrimaryColor,
                        ),
                      ),
                    ),
                  ),
                )
              ],
            );
          },
        ),
      ),
    );
    // } else {
    //   return Text('Loading..');
    // }
    //   },
    // );
  }
}
