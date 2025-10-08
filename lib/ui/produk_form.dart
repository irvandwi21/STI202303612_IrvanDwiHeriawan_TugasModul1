import 'package:flutter/material.dart';
import 'package:tugas_modul/ui/produk_detail.dart';

class ProdukForm extends StatefulWidget {
  const ProdukForm({Key? key}) : super(key: key);

  @override
  _ProdukFormState createState() => _ProdukFormState();
}

class _ProdukFormState extends State<ProdukForm> {
  final kodeProdukController = TextEditingController();
  final namaProdukController = TextEditingController();
  final hargaController = TextEditingController();

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text("Form Produk")),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(16),
        child: Column(
          children: [
            _textboxKodeProduk(),
            _textboxNamaProduk(),
            _textboxHargaProduk(),
            const SizedBox(height: 20),
            _tombolSimpan(),
          ],
        ),
      ),
    );
  }

  Widget _textboxKodeProduk() {
    return TextField(
      controller: kodeProdukController,
      decoration: const InputDecoration(labelText: "Kode Produk"),
    );
  }

  Widget _textboxNamaProduk() {
    return TextField(
      controller: namaProdukController,
      decoration: const InputDecoration(labelText: "Nama Produk"),
    );
  }

  Widget _textboxHargaProduk() {
    return TextField(
      controller: hargaController,
      decoration: const InputDecoration(labelText: "Harga"),
      keyboardType: TextInputType.number,
    );
  }

  Widget _tombolSimpan() {
    return ElevatedButton(
      onPressed: () {
        String kode = kodeProdukController.text;
        String nama = namaProdukController.text;
        String harga = hargaController.text;

        // Navigasi ke halaman detail
        Navigator.push(
          context,
          MaterialPageRoute(
            builder: (context) => ProdukDetail(
              kodeProduk: kode,
              namaProduk: nama,
              harga: harga,
            ),
          ),
        );
      },
      child: const Text("Simpan"),
    );
  }
}
