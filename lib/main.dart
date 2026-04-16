import 'package:firebaseapp/screens/auth.dart';
import 'package:firebaseapp/screens/home.dart';
import 'package:firebaseapp/screens/login.dart';
import 'package:firebaseapp/screens/signup.dart';
import 'package:flutter/material.dart';
import 'package:firebase_core/firebase_core.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:firebaseapp/studentsgrades.dart';

void main() async {
  WidgetsFlutterBinding.ensureInitialized();
  await Firebase.initializeApp(
    options: const FirebaseOptions(
      apiKey: "AIzaSyDEAHIUEWbTz4gDsXLbGde_nnycNDc0xN4",
      appId: "1:277744436594:android:864b5ab41a7209271689eb",
      messagingSenderId: "277744436594",
      projectId: "lastproj-bbe8a",
      storageBucket: "com.example.firebaseapp1",
    ),
  );
  FirebaseApp secondaryApp = await Firebase.initializeApp(
    name: 'gradesDatabase',
    options: FirebaseOptions(
      apiKey: "AIzaSyBS1F8b4Bvo-3nQxLPJ8190Dmr8fUYE3VY",
      appId: "1:883222501952:android:4798480a0528672b6d1da5",
      messagingSenderId: "883222501952",
      projectId: "jrm-school-bfdb1",
      storageBucket: "com.example.firebaseapp",
    ),
  );
  runApp(MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'AppWithFireBase',
      theme: ThemeData(
        primarySwatch: Colors.blue,
      ),
      routes: {
        "/": (context) => Auth(),
        "Login": (context) => Login(),
        "SignUp": (context) => Signup(),
        "Home": (context) => Home(),
      },
    );
  }
}
