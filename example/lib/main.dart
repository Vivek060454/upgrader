import 'package:flutter/material.dart';
import 'package:smart_upgrader/smart_upgrader.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Updater Demo',
      home: AppUpdateWrapper(
        apiUrl:
        'http://192.168.1.129:8000/api/get-version?project_id=1&platform=android',
        currentVersion: '1.0.0',
        child: const HomeScreen(),
      ),
    );
  }
}

class HomeScreen extends StatelessWidget {
  const HomeScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Home')),
      body: Center(
        child: ElevatedButton(
          child: const Text('Go to Next Screen'),
          onPressed: () {
            Navigator.push(
              context,
              MaterialPageRoute(
                builder: (_) => AppUpdateWrapper(
                  apiUrl:
                  'http://127.0.0.1:8000/api/get-version?project_id=1&platform=android',
                  currentVersion: '1.0.0',
                  child: const SecondScreen(),
                ),
              ),
            );
          },
        ),
      ),
    );
  }
}

class SecondScreen extends StatelessWidget {
  const SecondScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Second Screen')),
      body: const Center(
        child: Text('Update check happens here too'),
      ),
    );
  }
}
