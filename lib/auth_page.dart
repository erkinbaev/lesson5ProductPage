import 'package:flutter/material.dart';
import 'package:lesson502m/home_page.dart';
import 'package:lesson502m/otp_page.dart';
import 'package:lesson502m/terms_page.dart';

class AuthPage extends StatefulWidget {
  @override
  State<StatefulWidget> createState() => _AuthPageState();
}

class _AuthPageState extends State<AuthPage> {
  TextEditingController textEditingController = TextEditingController();
  bool isTermsAccepted = false;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text("Вход")),
      body: Center(
        child: Column(
          children: [
            Text("Добро пожаловать"),
            Text("Введите номер телефона"),
            TextField(
              controller: textEditingController,
              decoration: InputDecoration(
                border: OutlineInputBorder(),
                labelText: "Введите номер телефона",
              ),
            ),
            Row(
              children: [
                Checkbox(
                  value: isTermsAccepted,
                  onChanged: (value) {
                    setState(() {
                      isTermsAccepted = !isTermsAccepted;
                    });
                  },
                ),
                GestureDetector(
                  child: Text(
                    "Я принимаю условия пользовательского соглашения",
                    style: TextStyle(color: Colors.blue),
                  ),
                  onTap: _onTermsTap,
                ),
              ],
            ),
            ElevatedButton(
              onPressed: _onContinueTap,
              child: Text("Продолжить"),
            ),
          ],
        ),
      ),
    );
  }

  void _onContinueTap() {
    Navigator.of(context).push(
      MaterialPageRoute(
        builder: (_) => OtpPage(phoneNumber: textEditingController.text),
      ),
    );
  }

  void _onTermsTap() async {
    final result = await Navigator.of(context).push(
      MaterialPageRoute(
        builder: (_) => TermsPage(),
      ),
    );

    if (result != null) {
      setState(() {
        isTermsAccepted = result;
      });
    }
  }
}
