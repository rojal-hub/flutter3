import 'package:flutter/material.dart';

void main() {
  runApp(MyApp());
}

class Laptop {
  String model;
  String processor;
  String ram;
  String storage;
  double price;
  Laptop({
    required this.model,
    required this.processor,
    required this.ram,
    required this.storage,
    required this.price,
  });
}

class MyApp extends StatelessWidget {
  MyApp({super.key});
  final List<Laptop> laptopList = [
    Laptop(model: "Dell XPS 13", processor: "Intel i7", ram: "16GB", storage: "512GB SSD", price: 1299.99),
    Laptop(model: "MacBook Air M2", processor: "Apple M2", ram: "8GB", storage: "256GB SSD", price: 1099.99),
    Laptop(model: "HP Spectre x360", processor: "Intel i5", ram: "8GB", storage: "512GB SSD", price: 999.99),
    Laptop(model: "Lenovo ThinkPad X1", processor: "Intel i7", ram: "16GB", storage: "1TB SSD", price: 1499.99),
    Laptop(model: "Asus ZenBook 14", processor: "AMD Ryzen 7", ram: "16GB", storage: "512GB SSD", price: 899.99),
    Laptop(model: "Acer Swift 3", processor: "Intel i5", ram: "8GB", storage: "256GB SSD", price: 699.99),
  ];

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: "Laptop Specification Catalog",
      home: Scaffold(
        appBar: AppBar(
          title: Text('Laptop Specification Catalog'),
          backgroundColor: const Color.fromARGB(255, 140, 180, 240),
        ),
        body: ListView.builder(
          itemCount: laptopList.length,
          itemBuilder: (context, index) {
            final laptop = laptopList[index];
            return Column(
              children: [
                ListTile(
                  leading: CircleAvatar(
                    child: Text(laptop.model[0]),
                  ),
                  title: Text("${laptop.model}"),
                  subtitle: Text(
                      "${laptop.processor}, ${laptop.ram}, ${laptop.storage}"),
                  trailing: TextButton(
                    style: TextButton.styleFrom(
                        backgroundColor: Colors.blue,
                        foregroundColor: Colors.white),
                    onPressed: () {
                      showDialog(
                        context: context,
                        builder: (context) => AlertDialog(
                          title: Text('Laptop Details'),
                          content: Text(
                              "Model: ${laptop.model}\n"
                              "Processor: ${laptop.processor}\n"
                              "RAM: ${laptop.ram}\n"
                              "Storage: ${laptop.storage}\n"
                              "Price: \$${laptop.price.toStringAsFixed(2)}"),
                          actions: [
                            TextButton(
                                onPressed: () => Navigator.pop(context),
                                child: Text('OK'))
                          ],
                        ),
                      );
                    },
                    child: Text('View Specs'),
                  ),
                  onTap: () {
                    ScaffoldMessenger.of(context).showSnackBar(
                      SnackBar(
                        content: Text(
                            "Selected: ${laptop.model} (\$${laptop.price.toStringAsFixed(2)})"),
                        duration: Duration(seconds: 3),
                      ),
                    );
                  },
                ),
                Divider(),
              ],
            );
          },
        ),
      ),
    );
  }
}
