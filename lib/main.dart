import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'screens/story_list_screen.dart';
import 'providers/story_provider.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return ChangeNotifierProvider(
      create: (_) => StoryProvider(),
      child: MaterialApp(
        title: 'AI Story Buddy',
        debugShowCheckedModeBanner: false,
        theme: ThemeData(
          primarySwatch: Colors.purple,
          fontFamily: 'Comic Sans MS',
          scaffoldBackgroundColor: const Color(0xFFFFF8E7),
          useMaterial3: true,
        ),
        home: const StoryListScreen(),
      ),
    );
  }
}
