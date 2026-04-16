import 'package:flutter/material.dart';

class rayan extends StatefulWidget {
  const rayan({super.key});

  @override
  State<rayan> createState() => _rayanState();
}

class _rayanState extends State<rayan> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text("Rayan")),
      body: Center(child: Text("Welcome Rayan")),
    );
  }
}
