import 'package:flutter/material.dart';
import 'package:lesson502m/product_card.dart';
import 'package:lesson502m/settings_page.dart';

class HomePage extends StatelessWidget {
  //Построить интерфейс
  @override
  Widget build(BuildContext context) {
    // return Scaffold(appBar: AppBar(title: Text("Market", style: TextStyle(fontSize: 20))), body: Column());
    return Scaffold(
      appBar: AppBar(
        title: Text("Market"),
        actions: [
          IconButton(
            onPressed: () => Navigator.of(
              context,
            ).push(MaterialPageRoute(builder: (_) => SettingsPage())),
            icon: Icon(Icons.settings),
          ),
        ],
      ),
      body: Column(
        children: [
          Text("Cписок товаров"),
          SizedBox(height: 20),
          Expanded(
            child: GridView(
              gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
                crossAxisCount: 3,
                crossAxisSpacing: 10,
                mainAxisSpacing: 10,
                mainAxisExtent: 420,
              ),
              children: [
                ProductCard(),
                ProductCard(),
                ProductCard(),
                ProductCard(),
                ProductCard(),
                ProductCard(),
                ProductCard(),
                ProductCard(),
                ProductCard(),
                ProductCard(),
                ProductCard(),
                ProductCard(),
              ],
            ),
          ),
        ],
      ),
    );
  }
}
