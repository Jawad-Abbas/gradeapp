import 'package:flutter/material.dart';

class jawad extends StatefulWidget {
  const jawad({super.key});

  @override
  State<jawad> createState() => _jawadState();
}

class _jawadState extends State<jawad> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text("Jawad")),
      body: Center(child: Text("Welcome Jawad")),
    );
  }
}
