import 'package:flutter/material.dart';

class Soal3Page extends StatefulWidget {
  const Soal3Page({super.key});

  @override
  State<Soal3Page> createState() => _Soal3PageState();
}

class _Soal3PageState extends State<Soal3Page> {
  final formKey = GlobalKey<FormState>();
  final telepon = TextEditingController();

  @override
  void dispose() {
    telepon.dispose();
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
              controller: telepon,
              decoration:
                  const InputDecoration(labelText: "Nomor Telepon"),
              validator: (value) {
  if (value == null || value.isEmpty) {
    return "Wajib diisi";
  }

  if (!RegExp(r'^(\+62|\+1)\d+$').hasMatch(value)) {
    return "Format nomor tidak valid";
  }

  if (value.length < 10 || value.length > 15) {
    return "Panjang nomor harus 10-15 karakter";
  }

  return null;
},
            ),
            const SizedBox(height: 20),
            ElevatedButton(
              onPressed: () {
                if (formKey.currentState!.validate()) {
                  print(telepon.text);
                }
              },
              child: const Text("Simpan"),
            )
          ],
        ),
      ),
    );
  }
}