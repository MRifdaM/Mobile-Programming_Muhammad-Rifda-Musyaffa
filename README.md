﻿﻿﻿﻿﻿﻿﻿<p align="center">
  <img src="https://3.bp.blogspot.com/-whSxEvHuEds/VOBUC7I5NNI/AAAAAAAAAUY/qfk23ch5o_c/s1600/logo_polinema_by_adminkerapolinema-d3b0ojd.jpg" alt="Logo Polinema" width="150">
</p>

<h1 align="center">LAPORAN PRAKTIKUM</h1>
<h2 align="center">JOBSHEET 13</h2>
<h3 align="center">Pemrograman Persistensi Data</h3>

---

<div align="center">

### **Dosen Pembimbing**
**Habibie Ed Dien, S.Kom., M.T.**

---

### **Disusun oleh**
**Nama**  : Muhammad Rifda Musyaffa' 

**NIM**   : 2341720028 

**Kelas** : TI-3G  

**Program Studi** : D-4 Teknik Informatika  

---

### **Alamat Kampus**
Politeknik Negeri Malang  
Jl. Soekarno Hatta No.9, Jatimulyo, Kec. Lowokwaru, Kota Malang, Jawa Timur 65141
**Phone** : (0341) 404424, 404425
**Email** : [Polinema.ac.id](https://www.polinema.ac.id)

</div>

---

### Praktikum 1: Mengunduh Data dari Web Service (API)

## Langkah 1: Buat Project Baru
Buatlah sebuah project flutter baru dengan nama store_data_nama (beri nama panggilan Anda) di folder week-13/src/ repository GitHub Anda.

## Langkah 2: Buka file main.dart
ketik kode:

```dart
import 'package:flutter/material.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Flutter JSON Demo - Afifah',
      theme: ThemeData(
        colorScheme: ColorScheme.fromSeed(seedColor: Colors.deepPurple),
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
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Flutter JSON Demo - Afifah'),
      ),
      body: Container(),
    );
  }
}
```

1. Tambahkan nama panggilan Anda pada title app sebagai identitas hasil pekerjaan Anda.
```dart
@override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Flutter JSON Demo - Rifda',
      theme: ThemeData(
        colorScheme: ColorScheme.fromSeed(seedColor: Colors.deepPurple),
      ),
      home: const MyHomePage(),
    );
  }
```

Gantilah warna tema aplikasi sesuai kesukaan Anda.
```dart
@override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Flutter JSON Demo - Afifah',
      theme: ThemeData(
        scaffoldBackgroundColor: Colors.white, // background putih
        appBarTheme: const AppBarTheme(
          backgroundColor: Colors.green, // AppBar hijau
          elevation: 0,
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
```

# Kode Parktikum 1 sampai dengan 2
main.dart
```dart
import 'package:flutter/material.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
    Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Flutter JSON Demo - Rifda',
      theme: ThemeData(
        scaffoldBackgroundColor: Colors.white, // background putih
        appBarTheme: const AppBarTheme(
          backgroundColor: Colors.green, // AppBar hijau
          elevation: 0,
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
  String pizzaString = ' ';

  @override
  void initState() {
    super.initState();
    readJsonFile();
  }

  Future readJsonFile() async {
    String myString =
        await DefaultAssetBundle.of(context).loadString('assets/pizzalist.json');
    setState(() {
      pizzaString = myString;
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Flutter JSON Demo - Rifda')),
      body: Text(pizzaString),
    );
  }
}
```

**Hasil**
![Kode Program](img/prak1_2.png)


## Praktikum 3
model/pizza.dart


```dart
const String keyId = 'id';
const String keyName = 'pizzaName';
const String keyDescription = 'description';
const String keyPrice = 'price';
const String keyImage = 'imageUrl';

class Pizza {
  final int id;
  final String pizzaName;
  final String description;
  final double price;
  final String imageUrl;

  Pizza({
    required this.id,
    required this.pizzaName,
    required this.description,
    required this.price,
    required this.imageUrl,
  });

  factory Pizza.fromJson(Map<String, dynamic> json) {
    return Pizza(
      // Menggunakan konstanta keyId sebagai ganti string literal 'id'
      id: int.tryParse(json[keyId].toString()) ?? 0,

      // Menggunakan konstanta keyName
      pizzaName: json[keyName]?.toString() ?? '',

      // Menggunakan konstanta keyDescription
      description: json[keyDescription]?.toString() ?? '',

      // Menggunakan konstanta keyPrice
      price: double.tryParse(json[keyPrice].toString()) ?? 0.0,

      // Menggunakan konstanta keyImage
      imageUrl: json[keyImage]?.toString() ?? '',
    );
  }

  Map<String, dynamic> toJson() {
    return {
      keyId: id,
      keyName: pizzaName,
      keyDescription: description,
      keyPrice: price,
      keyImage: imageUrl,
    };
  }
}

```

**Hasil**
![Kode Program](img/prak1_2.png)

Tampilan aplikasi akan terlihat sama persis dengan Praktikum 2 (tidak ada perubahan visual). Namun, di balik layar, kode sudah berubah.

1. Jelaskan maksud kode lebih safe dan maintainable!

> 1. Lebih Safe (Aman):

> * Menghindari Typo (Kesalahan Ketik): Jika kita mengetik manual 'pizzaName' di banyak tempat, sangat mungkin terjadi salah ketik (misal: 'pizaName'). Kesalahan ini tidak akan terdeteksi oleh editor (error runtime) dan bisa menyebabkan data gagal dimuat. Dengan menggunakan konstanta keyName, jika kita salah ketik nama variabelnya, editor akan langsung memberi garis merah (error compile-time) sebelum aplikasi dijalankan.

> * Konsistensi: Memastikan kunci yang digunakan saat membaca (decode) dan menyimpan (encode) adalah identik.

> 2. Lebih Maintainable (Mudah Dipelihara):

> * Single Source of Truth: Jika suatu saat API dari server berubah (misalnya kunci 'pizzaName' diganti menjadi 'name'), kita hanya perlu mengganti kode di satu tempat saja (di baris deklarasi konstanta). Tanpa konstanta, kita harus mencari dan mengganti satu per satu di seluruh file, yang memakan waktu dan berisiko terlewat.

> * Autocomplete: IDE (seperti VS Code) akan membantu menuliskan nama variabel konstanta secara otomatis, sehingga mempercepat proses coding.

# Praktikum 4: SharedPreferences
1. Mengakses link:
Praktikum ini membahas menyimpan data sederhana dengan SharedPreferences. Kita akan menggunakan shared_preferences untuk menyimpan hitungan sederhana.

Setelah Anda menyelesaikan praktikum 3, Anda dapat melanjutkan praktikum 4 ini. Selesaikan langkah-langkah praktikum berikut ini menggunakan editor Visual Studio Code (VS Code) atau Android Studio atau code editor lain kesukaan Anda. Jawablah di laporan praktikum Anda pada setiap soal yang ada di beberapa langkah praktikum ini.

Download dependensi dulu yoks
```powershell
flutter pub add shared_preferences
```

lanjut modifikasi main.dart
```dart
import 'package:flutter/material.dart';
// Langkah 3: Import shared_preferences
import 'package:shared_preferences/shared_preferences.dart';
// import './model/pizza.dart'; 

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Flutter JSON Demo - Rifda',
      theme: ThemeData(
        primarySwatch: Colors.blue,
        scaffoldBackgroundColor: Colors.white,
        appBarTheme: const AppBarTheme(
          backgroundColor: Colors.green,
          elevation: 0,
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
  // Langkah 4: Deklarasi variabel appCounter
  int appCounter = 0;

  @override
  void initState() {
    super.initState();
    // Langkah 10: Panggil method saat aplikasi pertama dibuka
    readAndWritePreference();
  }

  // Langkah 5: Buat Method readAndWritePreference
  Future<void> readAndWritePreference() async {
    // Langkah 6: Dapatkan Instance SharedPreferences
    final prefs = await SharedPreferences.getInstance();

    // Langkah 7: Baca, Cek Null (?? 0), dan Increment
    // Jika 'appCounter' belum ada (null), gunakan 0.
    int temp = prefs.getInt('appCounter') ?? 0;
    temp++; // Increment (tambah 1)

    // Langkah 8: Simpan Nilai Baru ke Storage
    await prefs.setInt('appCounter', temp);

    // Langkah 9: Perbarui State agar UI berubah
    setState(() {
      appCounter = temp;
    });
  }

  // Langkah 13: Buat Method deletePreference
  Future<void> deletePreference() async {
    final prefs = await SharedPreferences.getInstance();
    
    // Menghapus semua data di SharedPreferences
    await prefs.clear(); 
    
    // Reset state lokal ke 0
    setState(() {
      appCounter = 0;
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Flutter JSON Demo - Rifda')),
      // Langkah 11: Perbarui Tampilan (body) dengan Counter dan Tombol Reset
      body: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Text(
              'You have opened the app $appCounter times',
              style: const TextStyle(fontSize: 18),
            ),
            const SizedBox(height: 20),
            ElevatedButton(
              // Langkah 14: Hubungkan tombol dengan deletePreference
              onPressed: () {
                deletePreference();
              },
              child: const Text('Reset counter'),
            ),
          ],
        ),
      ),
    );
  }
}
```

**Hasil**
![Kode Program](img/prak4.gif)

# Praktikum 5: Akses filesystem dengan path_provider
Tambah dependensi yah brok
```powershell
flutter pub add path_provider
``` 

main.dart
```dart
import 'package:flutter/material.dart';
// Langkah 2: Import path_provider
import 'package:path_provider/path_provider.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Flutter Path Demo - Rifda',
      theme: ThemeData(
        primarySwatch: Colors.blue,
        scaffoldBackgroundColor: Colors.white,
        appBarTheme: const AppBarTheme(
          backgroundColor: Colors.green,
          elevation: 0,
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
  // Langkah 3: Tambahkan Variabel Path State
  String documentsPath = '';
  String tempPath = '';

  @override
  void initState() {
    super.initState();
    // Langkah 5: Panggil getPaths() di initState()
    getPaths();
  }

  // Langkah 4: Buat Method getPaths()
  Future<void> getPaths() async {
    // Mendapatkan direktori Documents (untuk penyimpanan permanen)
    final docDir = await getApplicationDocumentsDirectory();
    // Mendapatkan direktori Temporary (untuk cache/sementara)
    final tempDir = await getTemporaryDirectory();

    // Update state agar UI berubah menampilkan path
    setState(() {
      documentsPath = docDir.path;
      tempPath = tempDir.path;
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Flutter Path Demo - Rifda')),
      // Langkah 6: Perbarui Tampilan (body)
      body: Padding(
        padding: const EdgeInsets.all(16.0),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          crossAxisAlignment: CrossAxisAlignment.start, // Rata kiri agar rapi
          children: [
            const Text(
              'Doc Path:', 
              style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold)
            ),
            Text(documentsPath), // Menampilkan path dokumen
            
            const SizedBox(height: 20), // Jarak antar teks
            
            const Text(
              'Temp Path:', 
              style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold)
            ),
            Text(tempPath), // Menampilkan path temporary
          ],
        ),
      ),
    );
  }
}
```

**Hasil**
![Kode Program](img/prak5.png)

---

# Praktikum 6: Akses filesystem dengan direktori
main.dart
```dart
import 'package:flutter/material.dart';
import 'package:path_provider/path_provider.dart';
import 'dart:io'; // Langkah 1: Import dart:io

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Flutter File Storage - Rifda',
      theme: ThemeData(
        primarySwatch: Colors.blue,
        scaffoldBackgroundColor: Colors.white,
        appBarTheme: const AppBarTheme(
          backgroundColor: Colors.green,
          elevation: 0,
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
  String documentsPath = '';
  String tempPath = '';

  // Langkah 2: Tambahkan Variabel File dan Text
  late File myFile;
  String fileText = 'Belum ada data yang dibaca';

  @override
  void initState() {
    super.initState();
    // Langkah 4: Inisialisasi File dan Panggil writeFile() setelah getPaths
    getPaths().then((_) {
      // Mendefinisikan lokasi file bernama 'myData.txt' di dalam folder Documents
      myFile = File('$documentsPath/myData.txt');
      // Menulis data awal (Nama & NIM) ke file tersebut
      writeFile(); 
    });
  }

  Future<void> getPaths() async {
    final docDir = await getApplicationDocumentsDirectory();
    final tempDir = await getTemporaryDirectory();

    setState(() {
      documentsPath = docDir.path;
      tempPath = tempDir.path;
    });
  }

  // Langkah 3: Buat Method writeFile()
  // Ganti 'Rifda - 12345678' dengan NAMA dan NIM Anda!
  Future<bool> writeFile() async {
    try {
      // Menulis data String ke dalam file
      await myFile.writeAsString('Rifda - 12345678'); 
      return true;
    } catch (e) {
      return false;
    }
  }

  // Langkah 5: Buat Method readFile()
  Future<void> readFile() async {
    try {
      // Membaca isi file menjadi String
      String content = await myFile.readAsString();
      // Memperbarui UI dengan isi file
      setState(() {
        fileText = content;
      });
    } catch (e) {
      setState(() {
        fileText = 'Gagal membaca file / File tidak ditemukan';
      });
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Flutter File Storage - Rifda')),
      body: Padding(
        padding: const EdgeInsets.all(16.0),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            const Text('Doc Path:', style: TextStyle(fontWeight: FontWeight.bold)),
            Text(documentsPath),
            const SizedBox(height: 20),
            
            // Langkah 6: Tambahkan Tombol Baca dan Tampilan Text
            Center(
              child: Column(
                children: [
                  ElevatedButton(
                    onPressed: () {
                      // Memanggil fungsi baca saat tombol ditekan
                      readFile(); 
                    },
                    child: const Text('Read File'),
                  ),
                  const SizedBox(height: 10),
                  const Text(
                    'Isi File:',
                    style: TextStyle(fontWeight: FontWeight.bold, fontSize: 18),
                  ),
                  Text(
                    fileText,
                    style: const TextStyle(fontSize: 20, color: Colors.blueAccent),
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}
```


**Hasil**
![Kode Program](img/pra6.png)

# Praktikum 7: Menyimpan data dengan enkripsi/dekripsi
download dependensi lagi
```powershell
flutter pub add flutter_secure_storage
```
rubah versi minsdk ke 21

main.dart

```dart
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
```

**Hasil**
![Kode Program](img/prak7.gif)
