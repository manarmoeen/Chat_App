// ignore_for_file: depend_on_referenced_packages

import 'package:bloc/bloc.dart';
import 'package:chat_app/constants.dart';
import 'package:chat_app/models/message.dart';
import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter/material.dart';
import 'package:meta/meta.dart';

part 'chat_state.dart';

class ChatCubit extends Cubit<ChatState> {
  ChatCubit() : super(ChatInitial([]));
  static var groupMessage1 =
      FirebaseFirestore.instance.collection('groupMessage1');
  static var groupMessage2 =
      FirebaseFirestore.instance.collection('groupMessage2');
  static var groupMessage3 =
      FirebaseFirestore.instance.collection('groupMessage3');
  static var groupMessage4 =
      FirebaseFirestore.instance.collection('groupMessage4');
  static var groupMessage5 =
      FirebaseFirestore.instance.collection('groupMessage5');
      List<Message> messagesList = [];

  final List<CollectionReference> groupmessages = [
    groupMessage1,
    groupMessage2,
    groupMessage3,
    groupMessage4,
    groupMessage5,
  ];

  void sendMessage(
      {required String message, required String email, required int index}) {
    final user = FirebaseAuth.instance.currentUser;
    groupmessages[index].add({
      kMessage: message,
      KCreatedAt: DateTime.now(),
      'id': user!.email,
    });
  }

  void getMessage(int index) {
    groupmessages[index]
        .orderBy(KCreatedAt, descending: true)
        .snapshots()
        .listen((event) {
      print('success');
      
      for (var doc in event.docs) {
        messagesList.add(Message.fromJson(doc));
      }
      emit(ChatSuccess(messagesList));
    });
  }
}
