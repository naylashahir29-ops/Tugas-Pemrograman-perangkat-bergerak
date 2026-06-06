import 'package:flutter/material.dart';

class Soal5Page extends StatefulWidget {
  const Soal5Page({super.key});

  @override
  State<Soal5Page> createState() => _Soal5PageState();
}

class _Soal5PageState extends State<Soal5Page> {
  final formKey = GlobalKey<FormState>();

  final jalan = TextEditingController();
  final pos = TextEditingController();
  final kota = TextEditingController();

  String globalError = "";

  @override
  void dispose() {
    jalan.dispose();
    pos.dispose();
    kota.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.all(16),
      child: Form(
        key: formKey,
        child: SingleChildScrollView(
          child: Column(
            children: [
              TextFormField(
                controller: jalan,
                decoration:
                    const InputDecoration(labelText: "Alamat Jalan"),
                validator: (value) {
                  if (value == null || value.isEmpty) {
                    return "Wajib diisi";
                  }

                  if (value.length < 10) {
                    return "Minimal 10 karakter";
                  }

                  if (!RegExp(r'^(Jl\.|Jalan)')
                      .hasMatch(value)) {
                    return "Alamat harus diawali dengan 'Jl.' atau 'Jalan'";
                  }

                  return null;
                },
              ),
              TextFormField(
                controller: pos,
                decoration:
                    const InputDecoration(labelText: "Kode Pos"),
                validator: (value) {
                  if (value == null || value.isEmpty) {
                    return "Wajib diisi";
                  }

                  if (!RegExp(r'^\d{5}$')
                      .hasMatch(value)) {
                    return "Kode Pos harus 5 digit angka";
                  }

                  return null;
                },
              ),
              TextFormField(
                controller: kota,
                decoration:
                    const InputDecoration(labelText: "Kota"),
                validator: (value) {
                  if (value == null || value.isEmpty) {
                    return "Wajib diisi";
                  }

                  if (value.length < 3) {
                    return "Minimal 3 karakter";
                  }

                  if (!RegExp(r'^[a-zA-Z\s]+$')
                      .hasMatch(value)) {
                    return "Kota hanya boleh huruf dan spasi";
                  }

                  return null;
                },
              ),
              const SizedBox(height: 20),
              ElevatedButton(
                onPressed: () {
                  setState(() {
                    globalError = "";
                  });

                  if (formKey.currentState!.validate()) {
                    String gabung =
                        "${jalan.text} ${pos.text} ${kota.text}";

                    if (gabung.length > 200) {
                      setState(() {
                        globalError =
                            "Alamat terlalu panjang, ringkas!";
                      });

                      ScaffoldMessenger.of(context)
                          .showSnackBar(
                        const SnackBar(
                          content: Text(
                              "Alamat terlalu panjang, ringkas!"),
                        ),
                      );
                    } else {
                      print({
                        "jalan": jalan.text,
                        "pos": pos.text,
                        "kota": kota.text
                      });
                    }
                  }
                },
                child: const Text("Kirim"),
              ),
              const SizedBox(height: 10),
              Text(
                globalError,
                style: const TextStyle(
                  color: Colors.red,
                ),
              )
            ],
          ),
        ),
      ),
    );
  }
}