import 'package:flutter/material.dart';
// Langkah 2: Import package
import 'package:flutter_secure_storage/flutter_secure_storage.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Secure Storage - Rifda', // Sesuaikan nama
      theme: ThemeData(
        primarySwatch: Colors.deepPurple,
        scaffoldBackgroundColor: Colors.white,
        appBarTheme: const AppBarTheme(
          backgroundColor: Colors.deepPurple,
          titleTextStyle: TextStyle(
            color: Colors.white,
            fontSize: 20,
            fontWeight: FontWeight.bold,
          ),
        ),
      ),
      home: const MyHomePage(),
    );
  }
}

class MyHomePage extends StatefulWidget {
  const MyHomePage({super.key});

  @override
  State<MyHomePage> createState() => _MyHomePageState();
}

class _MyHomePageState extends State<MyHomePage> {
  // Langkah 3: Tambahkan Controller dan Variabel
  final pwdController = TextEditingController();
  String myPass = '';

  // Langkah 4: Inisialisasi Secure Storage
  // 'storage' adalah objek yang kita gunakan untuk interaksi dengan penyimpanan aman
  final storage = const FlutterSecureStorage();
  
  // Kunci yang digunakan untuk menyimpan data
  final String _keyMyPass = 'myPass';

  // Langkah 5: Method writeToSecureStorage (Menyimpan)
  Future<void> writeToSecureStorage() async {
    await storage.write(key: _keyMyPass, value: pwdController.text);
  }

  // Langkah 6: Method readFromSecureStorage (Membaca)
  Future<void> readFromSecureStorage() async {
    String? value = await storage.read(key: _keyMyPass);
    
    setState(() {
      // Jika value null (belum ada data), tampilkan pesan default
      myPass = value ?? 'Belum ada data yang disimpan';
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Secure Storage - Rifda')),
      // Langkah 7: Edit UI (Body)
      body: Padding(
        padding: const EdgeInsets.all(20.0),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            const Text('Masukkan Password/Data Sensitif:'),
            const SizedBox(height: 10),
            
            // Input Field
            TextField(
              controller: pwdController,
              decoration: const InputDecoration(
                border: OutlineInputBorder(),
                labelText: 'Password',
              ),
              obscureText: true, // Menyembunyikan teks input (titik-titik)
            ),
            const SizedBox(height: 20),

            // Tombol Simpan
            ElevatedButton(
              onPressed: () {
                writeToSecureStorage();
                // Reset input setelah simpan (opsional)
                pwdController.clear();
                ScaffoldMessenger.of(context).showSnackBar(
                  const SnackBar(content: Text('Data berhasil disimpan aman!'))
                );
              },
              child: const Text('Save Value'),
            ),
            const SizedBox(height: 10),

            // Tombol Baca
            // Langkah 8: Hubungkan ke tombol Read
            ElevatedButton(
              onPressed: () {
                readFromSecureStorage();
              },
              style: ElevatedButton.styleFrom(backgroundColor: Colors.orange),
              child: const Text('Read Value'),
            ),
            
            const SizedBox(height: 30),
            const Text(
              'Data dari Secure Storage:',
              style: TextStyle(fontWeight: FontWeight.bold),
            ),
            
            // Menampilkan hasil
            Text(
              myPass,
              style: const TextStyle(fontSize: 18, color: Colors.deepPurple),
            ),
          ],
        ),
      ),
    );
  }
}