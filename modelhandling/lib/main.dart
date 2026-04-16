import 'package:flutter/material.dart';
import 'package:modelhandling/screen/homapage.dart';
import 'package:modelhandling/studentpage.dart';
import 'package:supabase_flutter/supabase_flutter.dart';

void main() async {
  WidgetsFlutterBinding.ensureInitialized();

  await Supabase.initialize(
    url: "https://mjttokxkdxvgaoulivqy.supabase.co",
    anonKey: "eyJhbGciOiJIUzI1NiIsInR5cCI6IkpXVCJ9.eyJpc3MiOiJzdXBhYmFzZSIsInJlZiI6Im1qdHRva3hrZHh2Z2FvdWxpdnF5Iiwicm9sZSI6ImFub24iLCJpYXQiOjE3NzA4ODcwNzQsImV4cCI6MjA4NjQ2MzA3NH0.E-kqhMnHYtnFEk42uI9JNFnAtd5mlkDyVCrG1V-MiwA",
  );

  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Flutter Demo',
      theme: ThemeData(
        colorScheme: ColorScheme.fromSeed(
          seedColor: Colors.deepPurple,
        ),
      ),
      home: StudentPage(),
    );
  }
}
