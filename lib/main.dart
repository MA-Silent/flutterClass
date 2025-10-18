import 'dart:io';
import 'package:empty/aboutme.dart';
import 'package:empty/req_dialog.dart';
import 'package:empty/top_ten.dart';
import 'package:flutter/material.dart';

void main() {
  runApp(const MaterialApp(home: MainApp()));
}

const top10RandomWords = [
    "orchid",
    "lantern",
    "swift",
    "copper",
    "meadow",
    "echo",
    "velvet",
    "harbor",
    "quartz",
    "ember",
  ];

class MainApp extends StatelessWidget {
  const MainApp({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Column(
        children: [
          const AboutMe(),
          const TopTen(stringArray: top10RandomWords),
          ReqDialog("ToS", "Do you Agree to Die?", () {
            exit(0);
          }),
        ],
      ),
    );
  }
}
