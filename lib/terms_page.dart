
import 'package:flutter/material.dart';

class TermsPage extends StatelessWidget {

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Column(
        children: [ElevatedButton(onPressed: () => _onAcceptTap(context), child: Text("Принять"))],
      ),
    );
  }

  void _onAcceptTap(BuildContext context) {
    Navigator.of(context).pop(true);
  }
}