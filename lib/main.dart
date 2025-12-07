import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:the_dynmic_state_shard/pages/add_todo_page.dart';
import 'package:the_dynmic_state_shard/pages/todo_page.dart';
import 'package:the_dynmic_state_shard/viewmodels/app_state_viewmodel.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  // This widget is the root of your application.
  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Todo List',
      theme: ThemeData(
        colorScheme: ColorScheme.fromSeed(seedColor: Colors.deepPurple),
        useMaterial3: true,
      ),
      home: ChangeNotifierProvider(
          create: (context) => AppStateViewModel(), child: const TodoPage()),
    );
  }
}
