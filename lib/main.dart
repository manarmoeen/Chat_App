import 'package:chat_app/BlocObsever.dart';
import 'package:chat_app/firebase_options.dart';
import 'package:chat_app/pages/Home_Page.dart';
import 'package:chat_app/pages/chat_page.dart';
import 'package:chat_app/pages/cubits/login_cubit/login_cubit.dart';
import 'package:chat_app/pages/cubits/register_cubit/register_cubit.dart';
import 'package:chat_app/pages/lists_page.dart';
import 'package:chat_app/pages/login_page.dart';
import 'package:chat_app/pages/register_page.dart';
import 'package:firebase_core/firebase_core.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

void main() async {
  WidgetsFlutterBinding.ensureInitialized();
  await Firebase.initializeApp(
    options: DefaultFirebaseOptions.currentPlatform,
  );
  Bloc.observer = MyBlocObserver();
  runApp(const ScholarChat());
}

class ScholarChat extends StatelessWidget {
  const ScholarChat({super.key});

  @override
  Widget build(BuildContext context) {
    return MultiBlocProvider(
      providers: [
        BlocProvider(create: (context) => RegisterCubit()),
        // BlocProvider<ChatCubit>(create: (context) => ChatCubit()),
        // ),
      ],
      child: MaterialApp(
          // '/login'
          routes: {
            LoginPage.id: (newcontext) => BlocProvider(
                  create: (context) => LoginCubit(),
                  child: LoginPage(),
                ),
            ListsPage.id: (context) => ListsPage(),
            HomePage.id: (context) => const HomePage(),
            //Chatpage.id: (context) => Chatpage(),
            //'Chatpage': (context) => Chatpage(),
            Chatpage.id: (newcontext) => Chatpage(),

            RegisterPage.id: (context) => RegisterPage(),
          },
          initialRoute: LoginPage.id,

          //       onGenerateRoute: (settings) {
          //   if (settings.name == 'Chatpage') {
          //     final  Map<String, dynamic>? data = settings.arguments as Map<String, dynamic>?;
          //     return MaterialPageRoute(
          //       builder: (_) => Chatpage(
          //       indexm : data!['index'] as int,
          //       email: data['email'] as String,

          //       ),
          //     );
          //   }
          //   return null;
          // },

          debugShowCheckedModeBanner: false,
          home: LoginPage()),
    );
  }
}
