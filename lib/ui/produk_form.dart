import 'package:flutter/material.dart';
import 'produk_detail.dart';

class ProdukForm extends StatefulWidget {
  @override
  _ProdukFormState createState() => _ProdukFormState();
}

class _ProdukFormState extends State<ProdukForm> {
  final _kodeProdukController = TextEditingController();
  final _namaProdukController = TextEditingController();
  final _hargaProdukController = TextEditingController();

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text('Form Produk')),
      body: SingleChildScrollView(
        child: Column(
          children: [
            TextField(
              controller: _kodeProdukController,
              decoration: const InputDecoration(labelText: "Kode Produk"),
            ),
            TextField(
              controller: _namaProdukController,
              decoration: const InputDecoration(labelText: "Nama Produk"),
            ),
            TextField(
              controller: _hargaProdukController,
              decoration: const InputDecoration(labelText: "Harga"),
              keyboardType: TextInputType.number,
            ),
            const SizedBox(height: 20),
            ElevatedButton(
              onPressed: () {
                // Navigasi ke halaman detail
                Navigator.push(
                  context,
                  MaterialPageRoute(
                    builder: (context) => ProdukDetail(
                      kodeProduk: _kodeProdukController.text,
                      namaProduk: _namaProdukController.text,
                      harga: int.parse(_hargaProdukController.text),
                    ),
                  ),
                );
              },
              child: const Text("Simpan"),
            ),
          ],
        ),
      ),
    );
  }
}