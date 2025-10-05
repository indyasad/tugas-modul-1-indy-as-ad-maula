import 'package:flutter/material.dart';

// ----------------------------------------------------
// 1. Membuat Hello World (Diterapkan di runApp dan MyApp)
// ----------------------------------------------------
void main() {
  runApp(const MyApp());
}

// ----------------------------------------------------
// 4. StatelessWidget dan StatefulWidget
// ----------------------------------------------------
class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'STI202202744 - Tugas Modul 1', // Disesuaikan dengan NIM
      theme: ThemeData(
        primarySwatch: Colors.blue,
      ),
      // 5. Membuat Form (Menggunakan FormDemo sebagai halaman utama)
      home: const FormDemo(),
    );
  }
}

// ----------------------------------------------------
// 5. Membuat Form (StatefulWidget untuk mengelola state input)
// ----------------------------------------------------
class FormDemo extends StatefulWidget {
  const FormDemo({super.key});

  @override
  State<FormDemo> createState() => _FormDemoState();
}

class _FormDemoState extends State<FormDemo> {
  final _formKey = GlobalKey<FormState>();
  String _nama = '';
  String _nim = '';
  String _hasilSubmit = 'Belum ada data disubmit.';

  void _submitForm() {
    if (_formKey.currentState!.validate()) {
      _formKey.currentState!.save();
      setState(() {
        _hasilSubmit = 'Nama: $_nama \nNIM: $_nim \nForm Berhasil Disubmit!';
      });
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Tugas Modul 1 - Indy As\'ad Maula'), // Disesuaikan
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(16.0),
        child: Form(
          key: _formKey,
          child: Column(
            // ----------------------------------------------------
            // 2. Membuat Widget Column (Untuk menyusun elemen vertikal)
            // ----------------------------------------------------
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: <Widget>[
              // Teks 'Hello World' sebagai implementasi bab 1
              const Center(
                child: Text(
                  'Hello World - STI202202744',
                  style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold),
                ),
              ),
              const SizedBox(height: 20),

              // ----------------------------------------------------
              // 6. Pemisahan Widget Kedalam fungsi-fungsi
              // Implementasi: Memanggil fungsi terpisah untuk Form Fields dan Widget Row
              // ----------------------------------------------------
              _buildFormFields(),
              const SizedBox(height: 20),

              ElevatedButton(
                onPressed: _submitForm,
                child: const Text('Submit Data Form'),
              ),
              const SizedBox(height: 30),

              const Text(
                'Hasil Submit:',
                style: TextStyle(fontWeight: FontWeight.bold),
              ),
              Text(_hasilSubmit),
            ],
          ),
        ),
      ),
    );
  }

  // ----------------------------------------------------
  // 6. Pemisahan Widget Kedalam fungsi-fungsi
  // Fungsi untuk membuat inputan form dan menerapkan Widget Row (Bab 3)
  // ----------------------------------------------------
  Widget _buildFormFields() {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        // Input Nama
        TextFormField(
          decoration: const InputDecoration(
            labelText: 'Nama Lengkap',
            border: OutlineInputBorder(),
          ),
          validator: (value) {
            if (value == null || value.isEmpty) {
              return 'Nama tidak boleh kosong';
            }
            return null;
          },
          onSaved: (value) {
            _nama = value!;
          },
        ),
        const SizedBox(height: 10),

        // Input NIM
        TextFormField(
          decoration: const InputDecoration(
            labelText: 'NIM (STI202202744)',
            border: OutlineInputBorder(),
          ),
          keyboardType: TextInputType.number,
          validator: (value) {
            if (value == null || value.isEmpty) {
              return 'NIM tidak boleh kosong';
            }
            return null;
          },
          onSaved: (value) {
            _nim = value!;
          },
        ),
        const SizedBox(height: 20),

        // ----------------------------------------------------
        // 3. Membuat Widget Row (Untuk menyusun elemen horizontal)
        // ----------------------------------------------------
        const Text(
          'Contoh Widget Row (Tiga Elemen Horizontal):',
          style: TextStyle(fontWeight: FontWeight.w600),
        ),
        const SizedBox(height: 5),
        Row(
          mainAxisAlignment: MainAxisAlignment.spaceAround,
          children: <Widget>[
            const Icon(Icons.star, color: Colors.amber),
            Container(
              padding: const EdgeInsets.all(8),
              color: Colors.blue.shade100,
              child: const Text('Element 1'),
            ),
            const Text('Element 2'),
          ],
        ),
      ],
    );
  }
}