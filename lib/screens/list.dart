import 'package:flutter/material.dart';

List<Student> students = [
  Student('jawad'),
  Student('rayan'),
  Student('mhmd'),
];

class Student {
  final String name;
  final String id;

  Student(this.name) : id = name.toLowerCase();

  @override
  String toString() {
    return name;
  }
}
