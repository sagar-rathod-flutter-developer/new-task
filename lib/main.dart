import 'package:flutter/material.dart';
import 'package:firebase_core/firebase_core.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'chat_screen.dart';

void main() async {
  WidgetsFlutterBinding.ensureInitialized();
  await Firebase.initializeApp();

  // Anonymous login for testing
  await FirebaseAuth.instance.signInAnonymously();

  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    const testTaskId = 'TASK_ID_123'; // Replace with real taskId

    return MaterialApp(
      title: 'Task Chat',
      theme: ThemeData(primarySwatch: Colors.blue),
      home: ChatScreen(taskId: testTaskId),
    );
  }
}
