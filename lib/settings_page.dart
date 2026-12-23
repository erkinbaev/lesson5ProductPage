import 'package:flutter/material.dart';

class SettingsPage extends StatelessWidget {
  SettingsPage({super.key});

  List<String> settingsList = [
    "Редактировать профиль",
    "Настройки конфедициальности",
    "Оценить приложение",
    "Поделиться",
    "Обратная связь",
    "О нас",
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text("Настройки")),
      body: Column(
        children: [
          Container(height: 100, color: Colors.blue),
          Expanded(
            child: ListView.builder(
              itemCount: settingsList.length,
              itemBuilder: (context, index) {
                return ListTile(
                  leading: Icon(Icons.person),
                  title: Text("${settingsList[index]}"),
                 // subtitle: Text("здесь вы можете изменить данные"),
                  trailing: Icon(Icons.arrow_forward),
                );
              },
            ),
          ),
        ],
      ),
    );
  }
}
