import 'package:flutter/material.dart';

class Soal4Page extends StatefulWidget {
  const Soal4Page({super.key});

  @override
  State<Soal4Page> createState() => _Soal4PageState();
}

class _Soal4PageState extends State<Soal4Page> {
  final formKey = GlobalKey<FormState>();
  final tanggal = TextEditingController();

  String hasil = "";

  @override
  void dispose() {
    tanggal.dispose();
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
              controller: tanggal,
              decoration:
                  const InputDecoration(labelText: "Tanggal Lahir"),
              validator: (value) {
                if (value == null || value.isEmpty) {
                  return "Wajib diisi";
                }

                if (!RegExp(r'^\d{2}-\d{2}-\d{4}$')
                    .hasMatch(value)) {
                  return "Format DD-MM-YYYY";
                }

                List<String> p = value.split('-');

                String format =
                    "${p[2]}-${p[1]}-${p[0]}";

                DateTime? date =
                    DateTime.tryParse(format);

                if (date == null) {
                  return "Tanggal tidak valid";
                }

                if (date.isAfter(DateTime.now())) {
                  return "Tanggal tidak boleh di masa depan";
                }

                return null;
              },
            ),
            const SizedBox(height: 20),
            ElevatedButton(
              onPressed: () {
                if (formKey.currentState!.validate()) {
                  List<String> p =
                      tanggal.text.split('-');

                  setState(() {
                    hasil =
                        "${p[2]}-${p[1]}-${p[0]}";
                  });
                }
              },
              child: const Text("Proses"),
            ),
            const SizedBox(height: 20),
            Text(hasil)
          ],
        ),
      ),
    );
  }
}