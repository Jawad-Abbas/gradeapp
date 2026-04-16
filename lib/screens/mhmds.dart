import 'package:flutter/material.dart';

class Mhmds extends StatefulWidget {
  const Mhmds({super.key});

  @override
  State<Mhmds> createState() => _MhmdsState();
}

class _MhmdsState extends State<Mhmds> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text("Mhmd")),
      body: Center(child: Text("Welcome Mhmd")),
    );
  }
}
