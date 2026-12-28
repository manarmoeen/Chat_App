import 'package:chat_app/pages/Activity_page.dart';
import 'package:chat_app/pages/cubits/chat_cubit/chat_cubit.dart';
import 'package:chat_app/pages/lists_page.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

class HomePage extends StatefulWidget {
  const HomePage({super.key});
 static String id = 'HomePage';
 
  @override
  State<HomePage> createState() => _HomePageState();
}

class _HomePageState extends State<HomePage> {
  int currentPage = 0;
  
  
  List<Widget> screens = [ListsPage(), ActivityPage()];
  @override
  Widget build(BuildContext context) {
    var email =  ModalRoute.of(context)!.settings.arguments ;

    return BlocProvider<ChatCubit>(
  create: (context) => ChatCubit(),
  child: 
    Scaffold(
      bottomNavigationBar: BottomNavigationBar(
        backgroundColor: const Color.fromARGB(255, 207, 100, 226),
        selectedItemColor: const Color.fromARGB(255, 53, 48, 61),
        showUnselectedLabels:
            true, //تحدد اذا كانت اسماء العناصر غير المحددة ستظهر ام لا
        onTap: (value) {
          setState(() {
            currentPage = value;
          });
        },
        items: [
          BottomNavigationBarItem(icon: Icon(Icons.message), label: 'Message'),
          BottomNavigationBarItem(icon: Icon(Icons.group), label: 'Activity')
        ],

        currentIndex: currentPage,
      ),
      body: screens[currentPage],
    ),
);
  }
}
