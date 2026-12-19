import 'package:flutter/material.dart';

class HomePage extends StatelessWidget {
  //Построить интерфейс
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text("Market")),
      body: Padding(
        padding: EdgeInsets.all(25),
        child: Container(
          padding: EdgeInsets.all(15),
          height: 400,
          decoration: BoxDecoration(
            border: Border.all(color: Colors.grey), 
            borderRadius: BorderRadius.circular(16)
          ),
          child: Column(
            children: [
              Image.network(
                "https://encrypted-tbn0.gstatic.com/images?q=tbn:ANd9GcRbiK-ItuZfKetcIGQIjJfHXFn2M5Zh-uHpnKRFgnbDP9P2Gucrx1-Quyw&s=10",
                height: 180,
                width: double.infinity,
                fit: .contain,
              ),
              SizedBox(height: 20),
              Row(
                mainAxisAlignment: .spaceBetween,
                children: [
                  Text(
                    "Кроссовки Nike",
                    style: TextStyle(fontWeight: .bold, fontSize: 20),
                  ),
                  Icon(Icons.favorite, color: Colors.red),
                ],
              ),

              SizedBox(height: 10),
              Text(
                "Cпортивные беговые кроссовки для тренировок и повседневной жизни",
              ),
              SizedBox(height: 15),
              Row(
                mainAxisAlignment: .spaceBetween,
                children: [
                  Text(
                    "8000 сом",
                    style: TextStyle(
                      fontWeight: .bold,
                      fontSize: 16,
                      color: Colors.indigo,
                    ),
                  ),
                  ElevatedButton(
                    onPressed: () => (),
                    child: Text("Добавить в корзину"),
                  ),
                ],
              ),
            ],
          ),
        ),
      ),
    );
  }
}
