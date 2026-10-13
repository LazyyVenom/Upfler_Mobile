import 'package:flutter/material.dart';

class UpflerApp extends StatelessWidget {
  const UpflerApp({super.key});

  @override
  Widget build(BuildContext context) {
    return const MaterialApp(
      title: 'Upfler',
      debugShowCheckedModeBanner: false,
      home: Scaffold(body: Center(child: Text('Upfler'))),
    );
  }
}
