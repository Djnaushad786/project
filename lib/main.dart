import 'package:flutter/material.dart';
import 'package:project/page/RegisterPage.dart';
import 'package:project/page/login_screen.dart';
import 'package:project/providers/auth_provider.dart';
import 'package:provider/provider.dart';
import 'providers/note_provider.dart';

void main() {
  runApp(
    MultiProvider(providers: [
      ChangeNotifierProvider(create: (_) => AuthProvider()),
      ChangeNotifierProvider(create: (context) => NoteProvider()..loadNotes(),)
    ],
    child: MyApp(),)
        
  );
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return Consumer<NoteProvider>(
      builder: (context, provider, child) {
        return MaterialApp(
          debugShowCheckedModeBanner: false,
          title: 'Notes App',
          theme: ThemeData(
            brightness:
            provider.isDarkMode ? Brightness.dark : Brightness.light,
            useMaterial3: true,
            colorSchemeSeed: Colors.deepPurple,
          ),
          home: const LoginScreen(),
        );
      },
    );
  }
}
