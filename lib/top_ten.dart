import 'package:flutter/material.dart';

class TopTen extends StatelessWidget {
  const TopTen({required this.stringArray, super.key});
  final List<String> stringArray;

  @override
  Widget build(BuildContext context) {
    return Expanded(
      child: ListView(
        children: <Widget>[
          for (final (index, title) in stringArray.indexed)
            ListTile(title: Text(title), leading: Text("${index + 1}.")),
        ],
      ),
    );
  }
}
