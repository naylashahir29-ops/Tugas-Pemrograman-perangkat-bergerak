import 'package:flutter/material.dart';

class Soal2Page extends StatefulWidget {
  const Soal2Page({super.key});

  @override
  State<Soal2Page> createState() => _Soal2PageState();
}

class _Soal2PageState extends State<Soal2Page> {
  final formKey = GlobalKey<FormState>();

  final email = TextEditingController();
  final password = TextEditingController();
  final konfirmasi = TextEditingController();

  String sukses = "";

  @override
  void dispose() {
    email.dispose();
    password.dispose();
    konfirmasi.dispose();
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
              controller: email,
              decoration: const InputDecoration(labelText: "Email"),
              validator: (value) {
                if (value == null || value.isEmpty) {
                  return "Email wajib diisi";
                }

                if (!RegExp(
                        r"^[a-zA-Z0-9.]+@[a-zA-Z0-9]+\.[a-zA-Z]+$")
                    .hasMatch(value)) {
                  return "Email tidak valid";
                }

                return null;
              },
            ),
            TextFormField(
              controller: password,
              decoration: const InputDecoration(labelText: "Password"),
              obscureText: true,
              validator: (value) {
                if (value == null || value.isEmpty) {
                  return "Password wajib";
                }

                if (!RegExp(
                        r'^(?=.*[a-z])(?=.*[A-Z])(?=.*\d).{8,}$')
                    .hasMatch(value)) {
                  return "Password tidak valid";
                }

                return null;
              },
            ),
            TextFormField(
              controller: konfirmasi,
              decoration:
                  const InputDecoration(labelText: "Konfirmasi Password"),
              obscureText: true,
              validator: (value) {
                if (value == null || value.isEmpty) {
                  return "Wajib diisi";
                }

                if (value != password.text) {
                  return "Password tidak sama";
                }

                return null;
              },
            ),
            const SizedBox(height: 20),
            ElevatedButton(
              onPressed: () {
                if (formKey.currentState!.validate()) {
                  setState(() {
                    sukses = "Pendaftaran berhasil";
                  });
                }
              },
              child: const Text("Daftar"),
            ),
            Text(
              sukses,
              style: const TextStyle(color: Colors.green),
            )
          ],
        ),
      ),
    );
  }
}