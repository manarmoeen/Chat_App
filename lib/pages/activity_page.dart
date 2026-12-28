import 'package:chat_app/constants.dart';
import 'package:flutter/material.dart';

class ActivityPage extends StatelessWidget {
   ActivityPage({super.key});

  final List<String> years = [
    "The 1 year",
    "The 2 year",
    "the third year",
    "The fourth year",
    "the fifth year"
  ];
  static String id = 'List Page';
  @override
  Widget build(BuildContext context) {
    var email =  ModalRoute.of(context)!.settings.arguments ;
    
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
        body: ListView.separated(
          itemBuilder: (BuildContext context, int index) {
            return ListTile(
              onTap: () {
                Navigator.pushNamed(context, 'Chatpage', arguments: email);
                //to move to the chat page
              },
              tileColor: Colors.white,
              title: Text(years[index]),
              leading: const Icon(
                Icons.group,
                color: Colors.red,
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
        ));
  }
}