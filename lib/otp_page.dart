import 'package:flutter/material.dart';

class OtpPage extends StatelessWidget {

  OtpPage({required this.phoneNumber});
  
  String phoneNumber = "";

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Center(
        child: Column(
          children: [
            Text("Введите код, отправленные на номер: +996 $phoneNumber"),
            TextField(
              decoration: InputDecoration(
                border: OutlineInputBorder(),
                labelText: "Введите код",
              ),
            ),
            ElevatedButton(onPressed: () => (), child: Text("Подтвердить")),
          ],
        ),
      ),
    );
  }
}
