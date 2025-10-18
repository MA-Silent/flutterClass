import 'package:flutter/material.dart';

class ReqDialog extends StatefulWidget {
  final String title;
  final String content;
  final Function callback;

  const ReqDialog(this.title, this.content, this.callback, {super.key});

  @override
  _ReqDialogState createState() => _ReqDialogState();
}

class _ReqDialogState extends State<ReqDialog> {
  bool _shown = false; // ensures dialog shows only once

  @override
  void initState() {
    super.initState();
    WidgetsBinding.instance.addPostFrameCallback((_) => _showDialog());
  }

  Future<void> _showDialog() async {
    if (_shown) return; // safety check
    _shown = true;

    bool? accepted = await showDialog<bool>(
      context: context,
      builder: (context) => AlertDialog(
        title: Text(widget.title),
        content: Text(widget.content),
        actions: [
          TextButton(
            child: const Text("Deny"),
            onPressed: () => Navigator.of(context).pop(false),
          ),
          TextButton(
            child: const Text("Accept"),
            onPressed: () => Navigator.of(context).pop(true),
          ),
        ],
      ),
    );

    if (accepted == true) {
      widget.callback();
    }
  }

  @override
  Widget build(BuildContext context) {
    return const SizedBox.shrink(); // no UI needed
  }
}
