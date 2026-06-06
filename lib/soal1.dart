import 'package:flutter/material.dart';

class Soal1Page extends StatefulWidget {
  const Soal1Page({super.key});

  @override
  State<Soal1Page> createState() => _Soal1PageState();
}

class _Soal1PageState extends State<Soal1Page> {
  final formKey = GlobalKey<FormState>();
  final namaController = TextEditingController();

  @override
  void dispose() {
    namaController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.all(16),
      child: Form(
        key: formKey,
        child: Column(
          children: [
            TextFormField(
              controller: namaController,
              decoration: const InputDecoration(
                labelText: "Nama Produk",
              ),
              validator: (value) {
                if (value == null || value.isEmpty) {
                  return "Wajib diisi";
                }

                if (value.length < 5 || value.length > 30) {
                  return "Panjang 5-30 karakter";
                }

                if (!RegExp(r'\d').hasMatch(value)) {
                  return "Harus ada angka";
                }

                if (!RegExp(r'[A-Z]').hasMatch(value)) {
                  return "Harus ada huruf kapital";
                }

                return null;
              },
            ),
            const SizedBox(height: 20),
            ElevatedButton(
              onPressed: () {
                if (formKey.currentState!.validate()) {
                  print(namaController.text);
                }
              },
              child: const Text("Cek Nama"),
            )
          ],
        ),
      ),
    );
  }
}