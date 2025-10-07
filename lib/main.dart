import 'package:flutter/material.dart';
import 'package:tugas_modul/hello_world.dart';
import 'package:tugas_modul/column_widget.dart';
import 'package:tugas_modul/row_widget.dart';
import 'package:tugas_modul/ui/produk_form.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return const MaterialApp(
      debugShowCheckedModeBanner: false,
      title: "Belajar Flutter",
      home: HomePage(),
    );
  }
}

class HomePage extends StatelessWidget {
  const HomePage({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text("Menu Utama"), centerTitle: true),
      body: Center(
        child: SingleChildScrollView(
          scrollDirection: Axis.horizontal, // ⬅️ tombol bisa digeser ke kanan
          child: Row(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              _menuButton(context, "Hello World", const HelloWorld()),
              const SizedBox(width: 10),
              _menuButton(context, "Widget Column", const ColumnWidget()),
              const SizedBox(width: 10),
              _menuButton(context, "Widget Row", const RowWidget()),
              const SizedBox(width: 10),
              _menuButton(context, "Form Produk", const ProdukForm()),
            ],
          ),
        ),
      ),
    );
  }

  Widget _menuButton(BuildContext context, String title, Widget page) {
    return ElevatedButton(
      style: ElevatedButton.styleFrom(
        padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 16),
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
      ),
      onPressed: () {
        Navigator.push(context, MaterialPageRoute(builder: (context) => page));
      },
      child: Text(title, style: const TextStyle(fontSize: 16)),
    );
  }
}
