import 'dart:developer';

import 'package:chat_app/constants.dart';
import 'package:chat_app/pages/cubits/chat_cubit/chat_cubit.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

class ListsPage extends StatelessWidget {
  ListsPage({super.key});
  final List<String> years = [
    "The first year",
    "The secound year",
    "the third year",
    "The fourth year",
    "the fifth year"
  ];

  static String id = 'List Page';
  @override
  Widget build(BuildContext context) {
    var email = ModalRoute.of(context)?.settings.arguments as String?;
    //  var email = (ModalRoute.of(context)?.settings.arguments as String?) ?? '';
    //BlocProvider(create: (context) => ChatCubit());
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
        body: BlocConsumer<ChatCubit, ChatState>(
          listener: (context, state) {
            //    log(state.messages.toString());
            for (var x in state.messages) {
              log(x.message);
            }
          },
          builder: (context, state) {
            return ListView.separated(
              itemBuilder: (BuildContext context, int index) {
                return ListTile(
                  onTap: () {
                    log('indexxxxxxxxx{$index}');
                    BlocProvider.of<ChatCubit>(context).getMessage(index);

                    Navigator.pushNamed(context, 'Chatpage', arguments: {
                      'email': email,
                      'index': index,
                    });

                    //to move to the chat page
                  },
                  tileColor: Colors.white,
                  title: Text(years[index]),
                  leading: const Icon(
                    Icons.group,
                    color: kPrimaryColor,
                  ),
                  trailing: Text("500"),
                  textColor: kPrimaryColor,
                  iconColor: kPrimaryColor,
                );
              },
              itemCount: 5,
              separatorBuilder: (context, index) {
                return Divider(
                  height: 5,
                  thickness: 2,
                );
              },
            );
          },
        ));
    //  ,
    //  );
  }
}
