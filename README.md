﻿﻿﻿﻿﻿﻿﻿<p align="center">
  <img src="https://3.bp.blogspot.com/-whSxEvHuEds/VOBUC7I5NNI/AAAAAAAAAUY/qfk23ch5o_c/s1600/logo_polinema_by_adminkerapolinema-d3b0ojd.jpg" alt="Logo Polinema" width="150">
</p>

<h1 align="center">LAPORAN PRAKTIKUM</h1>
<h2 align="center">JOBSHEET 14</h2>
<h3 align="center">REST API</h3>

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

### Praktikum 1: Membuat layanan Mock API

## Langkah 1: Persiapan Layanan Mock API (WireMock)
BTentu, saya akan membantu Anda menyelesaikan **Praktikum 1: Membuat layanan Mock API** beserta **Soal 1** dengan langkah-langkah yang detail, terstruktur, dan kode yang sudah dirapikan sesuai standar Flutter terbaru.

Berikut adalah panduan lengkapnya.

-----

### Langkah 1: Persiapan Layanan Mock API (WireMock)

Sebelum masuk ke koding, kita perlu menyiapkan "server bohong-bohongan" (Mock API) agar aplikasi memiliki sumber data.

1.  Buka [WireMock Cloud](https://app.wiremock.cloud/) (sebelumnya MockLab).
2.  Daftar (Sign Up) dan Login.
3.  Buat **New Mock API**. Pilih nama bebas (misal: `PizzaAPI`).
4.  Setelah masuk dashboard, catat **Base URL** Anda (biasanya terlihat di atas, misal: `https://xyz123.wiremock.cloud`). **Ini sangat penting.**
5.  Klik menu **Stubs** \> **Create new stub**.
6.  Isi konfigurasi berikut:
      * **Method:** `GET`
      * **URL Path:** `/pizzalist`
      * **Response Status:** `200`
      * **Response Body (Type):** `JSON`
7.  Copy-paste JSON berikut ke dalam Body (ini simulasi dari `bit.ly/pizzalist` agar sesuai dengan model data kita nanti):

<!-- end list -->

```json
[
    {
        "id": 1,
        "pizzaName": "Margherita",
        "description": "Pizza klasik dengan tomat dan kemangi",
        "price": 85000,
        "imageUrl": "img/margherita.png"
    },
    {
        "id": 2,
        "pizzaName": "Pepperoni",
        "description": "Pizza dengan irisan pepperoni pedas",
        "price": 95000,
        "imageUrl": "img/pepperoni.png"
    },
    {
        "id": 3,
        "pizzaName": "Veggie Supreme",
        "description": "Pizza penuh sayuran segar",
        "price": 80000,
        "imageUrl": "img/veggie.png"
    }
]
```

8.  Klik **Save**.

-----

### Langkah 2: Struktur Proyek & Dependensi

Pastikan sudah membuat project Flutter baru.

**Struktur Direktori:**

```text
basic_layout_flutter/
├── lib/
│   ├── httphelper.dart   <-- Untuk koneksi API
│   ├── main.dart         <-- UI Utama
│   └── pizza.dart        <-- Model Data (Perlu dibuat)
├── pubspec.yaml
└── README.md
```

**Instalasi Dependensi:**
Buka terminal di root project Anda dan jalankan:

```bash
flutter pub add http
```

-----

### Langkah 3: Implementasi Kode

#### 1\. File `lib/pizza.dart`

File ini tidak ada di teks soal asli secara eksplisit, namun **wajib ada** karena dipanggil di `httphelper.dart` (metode `Pizza.fromJson`).

```dart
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
      id: json['id'] ?? 0,
      pizzaName: json['pizzaName'] ?? '',
      description: json['description'] ?? '',
      // Menangani kemungkinan harga dalam int atau double
      price: (json['price'] as num?)?.toDouble() ?? 0.0,
      imageUrl: json['imageUrl'] ?? '',
    );
  }
}
```

#### 2\. File `lib/httphelper.dart`

**PENTING:** Ganti nilai variabel `authority` dengan domain WireMock Anda sendiri (tanpa `https://` dan tanpa `/pizzalist`).

```dart
import 'dart:io';
import 'package:http/http.dart' as http;
import 'dart:convert';
import 'pizza.dart';

class HttpHelper {
  // Pola Singleton (Soal bagian akhir)
  static final HttpHelper _httpHelper = HttpHelper._internal();
  
  HttpHelper._internal();

  factory HttpHelper() {
    return _httpHelper;
  }

  // GANTI INI dengan domain WireMock Anda!
  // Contoh: 'xyz123.wiremock.cloud'
  final String authority = 'ganti_dengan_id_anda.wiremock.cloud'; 
  
  final String path = 'pizzalist';

  Future<List<Pizza>> getPizzaList() async {
    final Uri url = Uri.https(authority, path);
    
    // Debugging: print URL untuk memastikan benar
    print("Connecting to: $url"); 

    final http.Response result = await http.get(url);

    if (result.statusCode == HttpStatus.ok) {
      final jsonResponse = json.decode(result.body);
      
      List<Pizza> pizzas = jsonResponse.map<Pizza>((i) => 
        Pizza.fromJson(i)).toList();
      
      return pizzas;
    } else {
      print("Failed to load data: ${result.statusCode}");
      return [];
    }
  }
}
```

#### 3\. File `lib/main.dart`

1.  Ganti Title App dengan Nama Anda.
2.  Ganti Warna Tema.

<!-- end list -->

```dart
import 'package:flutter/material.dart';
import 'httphelper.dart';
import 'pizza.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Flutter Demo',
      // SOAL 1: Ganti warna tema sesuai kesukaan
      theme: ThemeData(
        colorScheme: ColorScheme.fromSeed(seedColor: Colors.deepOrange),
        useMaterial3: true,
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
  // Panggil Singleton helper
  Future<List<Pizza>> callPizzas() async {
    HttpHelper helper = HttpHelper();
    List<Pizza> pizzas = await helper.getPizzaList();
    return pizzas;
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        // SOAL 1: Tambahkan nama panggilan Anda pada title
        title: const Text('JSON - Rifda'),
        backgroundColor: Theme.of(context).colorScheme.inversePrimary,
      ),
      body: FutureBuilder(
        future: callPizzas(),
        builder: (BuildContext context, AsyncSnapshot<List<Pizza>> snapshot) {
          if (snapshot.hasError) {
            return const Center(
              child: Text('Something went wrong'),
            );
          }
          if (!snapshot.hasData) {
            return const Center(
              child: CircularProgressIndicator(),
            );
          }
          return ListView.builder(
            itemCount: (snapshot.data == null) ? 0 : snapshot.data!.length,
            itemBuilder: (BuildContext context, int position) {
              return ListTile(
                leading: CircleAvatar(
                   backgroundColor: Colors.orangeAccent,
                   child: Text(snapshot.data![position].pizzaName[0]),
                ),
                title: Text(snapshot.data![position].pizzaName),
                subtitle: Text(
                  '${snapshot.data![position].description} - Rp ${snapshot.data![position].price}',
                ),
              );
            },
          );
        },
      ),
    );
  }
}
```

-----

### Langkah 4: Menjalankan Aplikasi & Soal 1 (Laporan)

1.  **Jalankan Aplikasi:**
    Pastikan emulator menyala atau HP terhubung, lalu tekan F5 atau jalankan `flutter run`.
    *Jika terjadi error koneksi, pastikan URL di `authority` pada `httphelper.dart` sudah benar tanpa `https://`.*

2.  **Capture Hasil:**
    Ambil screenshot aplikasi yang menampilkan list pizza dengan Title bar bertuliskan nama Anda dan warna tema yang sudah diubah.

3.  **Update README.md:**

    ![Screenshot Aplikasi](img/prak1.png)

-----

# Praktikum 2: Mengirim Data ke Web Service (POST)

### Langkah 1: Konfigurasi WireMock (POST Stub)

Kita perlu memberi tahu server mock agar menerima kiriman data.

1.  Buka [WireMock Cloud](https://app.wiremock.cloud/).
2.  Masuk ke menu **Stubs** \> **Create new stub**.
3.  Isi konfigurasi berikut:
      * **Name:** `Post Pizza`
      * **Method:** `POST`
      * **URL Path:** `/pizza`
      * **Response Status:** `201` (Created)
      * **Response Body Type:** `JSON`
      * **Response Body:**
        ```json
        {
          "message": "Pizza berhasil ditambahkan!",
          "status": 201
        }
        ```
4.  Klik **Save**.

-----

### Langkah 2: Update Model Data (`pizza.dart`)

 kita perlu mengubah model `Pizza` agar propertinya tidak `final` (bisa diubah) dan menambahkan method `toJson` untuk pengiriman data.

**Perubahan untuk Soal 2:** Saya menambahkan field `category`.

```dart
class Pizza {
  int? id;
  String? pizzaName;
  String? description;
  double? price;
  String? imageUrl;
  // SOAL 2: Tambahkan field baru 'category'
  String? category; 

  Pizza({
    this.id,
    this.pizzaName,
    this.description,
    this.price,
    this.imageUrl,
    this.category,
  });

  factory Pizza.fromJson(Map<String, dynamic> json) {
    return Pizza(
      id: json['id'],
      pizzaName: json['pizzaName'],
      description: json['description'],
      price: (json['price'] as num?)?.toDouble(),
      imageUrl: json['imageUrl'],
      // Mapping field category (opsional jika data lama tidak punya field ini)
      category: json['category'], 
    );
  }

  // Method untuk mengubah object menjadi JSON saat dikirim (POST)
  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'pizzaName': pizzaName,
      'description': description,
      'price': price,
      'imageUrl': imageUrl,
      // SOAL 2: Sertakan category dalam pengiriman data
      'category': category, 
    };
  }
}
```

-----

### Langkah 3: Update `httphelper.dart`

Tambahkan method `postPizza` untuk mengirim data ke WireMock.

```dart
import 'dart:io';
import 'package:http/http.dart' as http;
import 'dart:convert';
import 'pizza.dart';

class HttpHelper {
  static final HttpHelper _httpHelper = HttpHelper._internal();
  HttpHelper._internal();

  factory HttpHelper() {
    return _httpHelper;
  }

  // URL API Anda
  final String authority = 'k3w65.wiremockapi.cloud'; 
  final String path = 'pizzalist';

  Future<List<Pizza>> getPizzaList() async {
    final Uri url = Uri.https(authority, path);
    final http.Response result = await http.get(url);

    if (result.statusCode == HttpStatus.ok) {
      final jsonResponse = json.decode(result.body);
      List<Pizza> pizzas = jsonResponse.map<Pizza>((i) => Pizza.fromJson(i)).toList();
      return pizzas;
    } else {
      return [];
    }
  }

  // PRAKTIKUM 2: Method POST
  Future<String> postPizza(Pizza pizza) async {
    const postPath = '/pizza';
    // Mengubah objek pizza menjadi JSON string
    String post = json.encode(pizza.toJson());
    
    // Menyiapkan URL
    Uri url = Uri.https(authority, postPath);
    
    // Melakukan POST Request
    http.Response r = await http.post(
      url,
      body: post,
      // Penting: Header ini memberi tahu server bahwa kita mengirim JSON
      headers: {
        "Content-Type": "application/json", 
      }
    );

    return r.body;
  }
}
```

-----

### Langkah 4: Membuat UI Input (`pizza_detail.dart`)

Buat file baru bernama `lib/pizza_detail.dart`. Di sini kita akan membuat form input, termasuk input untuk **Category** (Soal 2).

```dart
import 'package:flutter/material.dart';
import 'pizza.dart';
import 'httphelper.dart';

class PizzaDetailScreen extends StatefulWidget {
  const PizzaDetailScreen({super.key});

  @override
  State<PizzaDetailScreen> createState() => _PizzaDetailScreenState();
}

class _PizzaDetailScreenState extends State<PizzaDetailScreen> {
  // Controller untuk TextFields
  final TextEditingController txtId = TextEditingController();
  final TextEditingController txtName = TextEditingController();
  final TextEditingController txtDescription = TextEditingController();
  final TextEditingController txtPrice = TextEditingController();
  final TextEditingController txtImageUrl = TextEditingController();
  
  // SOAL 2: Controller untuk field baru
  final TextEditingController txtCategory = TextEditingController();

  String operationResult = '';

  @override
  void dispose() {
    txtId.dispose();
    txtName.dispose();
    txtDescription.dispose();
    txtPrice.dispose();
    txtImageUrl.dispose();
    txtCategory.dispose(); // Jangan lupa dispose controller baru
    super.dispose();
  }

  // Method untuk mengirim data
  Future postPizza() async {
    HttpHelper helper = HttpHelper();
    Pizza pizza = Pizza();
    
    // Mengisi object pizza dari input user
    pizza.id = int.tryParse(txtId.text);
    pizza.pizzaName = txtName.text;
    pizza.description = txtDescription.text;
    pizza.price = double.tryParse(txtPrice.text);
    pizza.imageUrl = txtImageUrl.text;
    // SOAL 2: Isi field category
    pizza.category = txtCategory.text;

    String result = await helper.postPizza(pizza);
    
    setState(() {
      operationResult = result;
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Pizza Detail'),
      ),
      body: Padding(
        padding: const EdgeInsets.all(12),
        child: SingleChildScrollView(
          child: Column(
            children: [
              Text(
                operationResult,
                style: TextStyle(
                  backgroundColor: Colors.green[200],
                  color: Colors.black,
                ),
              ),
              const SizedBox(height: 24),
              TextField(
                controller: txtId,
                decoration: const InputDecoration(hintText: 'Insert ID'),
                keyboardType: TextInputType.number,
              ),
              const SizedBox(height: 24),
              TextField(
                controller: txtName,
                decoration: const InputDecoration(hintText: 'Insert Pizza Name'),
              ),
              const SizedBox(height: 24),
              TextField(
                controller: txtDescription,
                decoration: const InputDecoration(hintText: 'Insert Description'),
              ),
              const SizedBox(height: 24),
              TextField(
                controller: txtPrice,
                decoration: const InputDecoration(hintText: 'Insert Price'),
                keyboardType: TextInputType.number,
              ),
              const SizedBox(height: 24),
              TextField(
                controller: txtImageUrl,
                decoration: const InputDecoration(hintText: 'Insert Image Url'),
              ),
              const SizedBox(height: 24),
              // SOAL 2: Input Field untuk Category
              TextField(
                controller: txtCategory,
                decoration: const InputDecoration(hintText: 'Insert Category (Soal 2)'),
              ),
              const SizedBox(height: 48),
              ElevatedButton(
                child: const Text('Send Post'),
                onPressed: () {
                  postPizza();
                },
              ),
            ],
          ),
        ),
      ),
    );
  }
}
```

-----

### Langkah 5: Update `main.dart`

Tambahkan tombol (`FloatingActionButton`) untuk pindah ke halaman detail.

```dart
import 'package:flutter/material.dart';
import 'httphelper.dart';
import 'pizza.dart';
import 'pizza_detail.dart'; // Import halaman detail

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Flutter Demo',
      theme: ThemeData(
        colorScheme: ColorScheme.fromSeed(seedColor: Colors.indigo),
        useMaterial3: true,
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
  Future<List<Pizza>> callPizzas() async {
    HttpHelper helper = HttpHelper();
    List<Pizza> pizzas = await helper.getPizzaList();
    return pizzas;
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('JSON - Nama Panggilan Anda'),
        backgroundColor: Theme.of(context).colorScheme.inversePrimary,
      ),
      body: FutureBuilder(
        future: callPizzas(),
        builder: (BuildContext context, AsyncSnapshot<List<Pizza>> snapshot) {
          if (snapshot.hasError) {
            return const Center(child: Text('Error loading data'));
          }
          if (!snapshot.hasData) {
            return const Center(child: CircularProgressIndicator());
          }
          return ListView.builder(
            itemCount: (snapshot.data == null) ? 0 : snapshot.data!.length,
            itemBuilder: (BuildContext context, int position) {
              return ListTile(
                title: Text(snapshot.data![position].pizzaName ?? ''),
                subtitle: Text(
                  '${snapshot.data![position].description} - € ${snapshot.data![position].price}',
                ),
              );
            },
          );
        },
      ),
      // Tombol Tambah (Menuju halaman PizzaDetailScreen)
      floatingActionButton: FloatingActionButton(
        child: const Icon(Icons.add),
        onPressed: () {
          Navigator.push(
            context,
            MaterialPageRoute(builder: (context) => const PizzaDetailScreen()),
          );
        },
      ),
    );
  }
}
```

![Screenshot Aplikasi](img/prak2.gif)

-----

# Praktikum 3: Memperbarui Data di Web Service (PUT)

### Langkah 1: Konfigurasi WireMock (PUT Stub)

Kita perlu menyiapkan endpoint agar server menerima request update.

1.  Buka [WireMock Cloud](https://app.wiremock.cloud/).
2.  Buat **New Stub** baru.
3.  Isi konfigurasi berikut:
      * **Name:** `Put Pizza`
      * **Method:** `PUT`
      * **URL Path:** `/pizza`
      * **Response Status:** `200`
      * **Response Body Type:** `JSON`
      * **Response Body:** `{"message": "Pizza was updated"}`
4.  Klik **Save**.

-----

### Langkah 2: Update `lib/httphelper.dart`

Tambahkan method `putPizza` untuk menangani request update.

```dart
// ... imports dan kode sebelumnya ...

  // PRAKTIKUM 3: Method PUT (Update)
  Future<String> putPizza(Pizza pizza) async {
    const putPath = '/pizza';
    String put = json.encode(pizza.toJson());
    
    Uri url = Uri.https(authority, putPath);
    
    http.Response r = await http.put(
      url,
      body: put,
      headers: {
        "Content-Type": "application/json",
      },
    );

    return r.body;
  }
}
```

-----

### Langkah 3: Update Total `lib/pizza_detail.dart`

File ini mengalami perubahan besar. Kita perlu:

1.  Mengubah **Constructor** untuk menerima data Pizza (jika edit) dan status `isNew`.
2.  Menambahkan **`initState`** untuk mengisi form otomatis jika sedang mode Edit.
3.  Mengubah logika tombol simpan (`savePizza`) untuk memilih antara POST atau PUT.

Copy-paste kode lengkap berikut untuk menggantikan isi `lib/pizza_detail.dart`:

```dart
import 'package:flutter/material.dart';
import 'pizza.dart';
import 'httphelper.dart';

class PizzaDetailScreen extends StatefulWidget {
  final Pizza pizza;
  final bool isNew;

  const PizzaDetailScreen({
    super.key,
    required this.pizza,
    required this.isNew,
  });

  @override
  State<PizzaDetailScreen> createState() => _PizzaDetailScreenState();
}

class _PizzaDetailScreenState extends State<PizzaDetailScreen> {
  final TextEditingController txtId = TextEditingController();
  final TextEditingController txtName = TextEditingController();
  final TextEditingController txtDescription = TextEditingController();
  final TextEditingController txtPrice = TextEditingController();
  final TextEditingController txtImageUrl = TextEditingController();
  final TextEditingController txtCategory = TextEditingController();

  String operationResult = '';

  @override
  void initState() {
    super.initState();
    // PRAKTIKUM 3: Jika bukan baru (Edit Mode), isi form dengan data lama
    if (!widget.isNew) {
      txtId.text = widget.pizza.id.toString();
      txtName.text = widget.pizza.pizzaName ?? '';
      txtDescription.text = widget.pizza.description ?? '';
      txtPrice.text = widget.pizza.price.toString();
      txtImageUrl.text = widget.pizza.imageUrl ?? '';
      txtCategory.text = widget.pizza.category ?? '';
    }
  }

  @override
  void dispose() {
    txtId.dispose();
    txtName.dispose();
    txtDescription.dispose();
    txtPrice.dispose();
    txtImageUrl.dispose();
    txtCategory.dispose();
    super.dispose();
  }

  // PRAKTIKUM 3: Logika Simpan (Bisa POST atau PUT)
  Future savePizza() async {
    HttpHelper helper = HttpHelper();
    
    // Update object pizza dengan data dari form
    widget.pizza.id = int.tryParse(txtId.text);
    widget.pizza.pizzaName = txtName.text;
    widget.pizza.description = txtDescription.text;
    widget.pizza.price = double.tryParse(txtPrice.text);
    widget.pizza.imageUrl = txtImageUrl.text;
    widget.pizza.category = txtCategory.text;

    String result;
    if (widget.isNew) {
      // Jika baru, pakai POST
      result = await helper.postPizza(widget.pizza);
    } else {
      // Jika lama, pakai PUT
      result = await helper.putPizza(widget.pizza);
    }

    setState(() {
      operationResult = result;
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text(widget.isNew ? 'Add New Pizza' : 'Edit Pizza'),
      ),
      body: Padding(
        padding: const EdgeInsets.all(12),
        child: SingleChildScrollView(
          child: Column(
            children: [
              Text(
                operationResult,
                style: TextStyle(
                  backgroundColor: Colors.green[200],
                  color: Colors.black,
                ),
              ),
              const SizedBox(height: 24),
              TextField(
                controller: txtId,
                decoration: const InputDecoration(hintText: 'Insert ID'),
                keyboardType: TextInputType.number,
              ),
              const SizedBox(height: 24),
              TextField(
                controller: txtName,
                decoration: const InputDecoration(hintText: 'Insert Pizza Name'),
              ),
              const SizedBox(height: 24),
              TextField(
                controller: txtDescription,
                decoration: const InputDecoration(hintText: 'Insert Description'),
              ),
              const SizedBox(height: 24),
              TextField(
                controller: txtPrice,
                decoration: const InputDecoration(hintText: 'Insert Price'),
                keyboardType: TextInputType.number,
              ),
              const SizedBox(height: 24),
              TextField(
                controller: txtImageUrl,
                decoration: const InputDecoration(hintText: 'Insert Image Url'),
              ),
              const SizedBox(height: 24),
              TextField(
                controller: txtCategory,
                decoration: const InputDecoration(hintText: 'Insert Category'),
              ),
              const SizedBox(height: 48),
              ElevatedButton(
                child: const Text('Save Pizza'),
                onPressed: () {
                  savePizza();
                },
              ),
            ],
          ),
        ),
      ),
    );
  }
}
```

-----

### Langkah 4: Update `lib/main.dart`

Kita perlu memperbaiki cara navigasi.

1.  Saat klik tombol **Tambah (`+`)**: Kirim object Pizza kosong & `isNew: true`.
2.  Saat klik **ListTile (item list)**: Kirim object Pizza yang dipilih & `isNew: false`.

<!-- end list -->

```dart
import 'package:flutter/material.dart';
import 'httphelper.dart';
import 'pizza.dart';
import 'pizza_detail.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Flutter Demo',
      theme: ThemeData(
        colorScheme: ColorScheme.fromSeed(seedColor: Colors.indigo),
        useMaterial3: true,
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
  Future<List<Pizza>> callPizzas() async {
    HttpHelper helper = HttpHelper();
    List<Pizza> pizzas = await helper.getPizzaList();
    return pizzas;
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        // Pastikan Nama Anda ada di sini (Soal 1)
        title: const Text('JSON - Nama Panggilan Anda'),
        backgroundColor: Theme.of(context).colorScheme.inversePrimary,
      ),
      body: FutureBuilder(
        future: callPizzas(),
        builder: (BuildContext context, AsyncSnapshot<List<Pizza>> snapshot) {
          if (snapshot.hasError) {
            return const Center(child: Text('Error loading data'));
          }
          if (!snapshot.hasData) {
            return const Center(child: CircularProgressIndicator());
          }
          return ListView.builder(
            itemCount: (snapshot.data == null) ? 0 : snapshot.data!.length,
            itemBuilder: (BuildContext context, int position) {
              return ListTile(
                title: Text(snapshot.data![position].pizzaName ?? ''),
                subtitle: Text(
                  '${snapshot.data![position].description} - € ${snapshot.data![position].price}',
                ),
                // PRAKTIKUM 3: Navigasi Edit (PUT)
                onTap: () {
                  Navigator.push(
                    context,
                    MaterialPageRoute(
                      builder: (context) => PizzaDetailScreen(
                        pizza: snapshot.data![position],
                        isNew: false, // Mode Edit
                      ),
                    ),
                  );
                },
              );
            },
          );
        },
      ),
      // PRAKTIKUM 3: Navigasi Tambah Baru (POST)
      floatingActionButton: FloatingActionButton(
        child: const Icon(Icons.add),
        onPressed: () {
          Navigator.push(
            context,
            MaterialPageRoute(
              builder: (context) => PizzaDetailScreen(
                pizza: Pizza(), // Object Pizza Baru (Kosong)
                isNew: true,    // Mode Baru
              ),
            ),
          );
        },
      ),
    );
  }
}
```
![Screenshot Aplikasi](img/prak3.gif)

-----

# Praktikum 4: Menghapus Data dari Web Service (DELETE)

Berikut adalah panduan langkah demi langkah untuk menyelesaikan **Praktikum 4** (Menghapus Data / DELETE) dan **Soal 4**.

Pada tahap ini, kita akan menambahkan fitur "Swipe to Delete" menggunakan widget `Dismissible` dan menghubungkannya dengan API.

-----

### Langkah 1: Konfigurasi WireMock (DELETE Stub)

Kita perlu menyiapkan server agar bisa menerima permintaan penghapusan.

1.  Buka [WireMock Cloud](https://app.wiremock.cloud/).
2.  Buat **New Stub** baru.
3.  Isi konfigurasi berikut:
      * **Name:** `Delete Pizza`
      * **Method:** `DELETE`
      * **URL Path:** `/pizza`
      * **Response Status:** `200`
      * **Response Body Type:** `JSON`
      * **Response Body:** `{"message": "Pizza was deleted"}`
4.  Klik **Save**.

-----

### Langkah 2: Update `lib/httphelper.dart`

Tambahkan method `deletePizza` di dalam class `HttpHelper`.

```dart
  // ... kode sebelumnya (postPizza, putPizza, dll) ...

  // PRAKTIKUM 4: Method DELETE
  Future<String> deletePizza(int id) async {
    const deletePath = '/pizza';
    Uri url = Uri.https(authority, deletePath);
    
    // Melakukan DELETE Request
    // Catatan: Di Real API biasanya URL-nya '/pizza/$id', 
    // tapi kita ikuti instruksi modul yang menggunakan path '/pizza' saja.
    http.Response r = await http.delete(url);
    
    return r.body;
  }
} // Tutup kurung kurawal class HttpHelper
```

-----

### Langkah 3: Update `lib/main.dart`

Kita akan membungkus `ListTile` dengan widget `Dismissible`. Widget ini memungkinkan efek geser (swipe) untuk menghapus item.

Ubah bagian `itemBuilder` di dalam `FutureBuilder` menjadi seperti ini:

```dart
// ... di dalam method build ...
body: FutureBuilder(
  future: callPizzas(),
  builder: (BuildContext context, AsyncSnapshot<List<Pizza>> snapshot) {
    if (snapshot.hasError) {
      return const Center(child: Text('Error loading data'));
    }
    if (!snapshot.hasData) {
      return const Center(child: CircularProgressIndicator());
    }
    
    return ListView.builder(
      itemCount: (snapshot.data == null) ? 0 : snapshot.data!.length,
      itemBuilder: (BuildContext context, int position) {
        // PRAKTIKUM 4: Bungkus ListTile dengan Dismissible
        return Dismissible(
          // Key harus unik. Menggunakan ID lebih aman daripada index/position
          key: Key(snapshot.data![position].id.toString()),
          
          // Tambahkan background warna merah agar terlihat saat di-swipe (Opsional UX)
          background: Container(color: Colors.red),
          
          onDismissed: (direction) {
            HttpHelper helper = HttpHelper();
            
            // 1. Simpan ID pizza yang akan dihapus
            int idToRemove = snapshot.data![position].id!;
            
            // 2. Panggil API DELETE
            helper.deletePizza(idToRemove);
            
            // 3. Hapus item dari list lokal agar tidak error saat scroll
            // (Kita hapus dari snapshot.data karena UI belum refresh total)
            snapshot.data!.removeAt(position);
            
            // Tampilkan notifikasi (Snackbar)
            ScaffoldMessenger.of(context).showSnackBar(
              SnackBar(content: Text("Pizza with ID $idToRemove deleted"))
            );
          },
          
          child: ListTile(
            title: Text(snapshot.data![position].pizzaName ?? ''),
            subtitle: Text(
              '${snapshot.data![position].description} - € ${snapshot.data![position].price}',
            ),
            onTap: () {
              Navigator.push(
                context,
                MaterialPageRoute(
                  builder: (context) => PizzaDetailScreen(
                    pizza: snapshot.data![position],
                    isNew: false,
                  ),
                ),
              );
            },
          ),
        );
      },
    );
  },
),
// ...
```

-----

**Penjelasan Singkat:**
`Dismissible` bekerja dengan memantau gestur geser pengguna. Ketika geseran selesai (`onDismissed`), kita memanggil fungsi `helper.deletePizza()` untuk memberitahu server (Mock) agar menghapus data, dan kita juga menghapus data dari list tampilan lokal (`snapshot.data!.removeAt`) agar UI sinkron tanpa perlu reload seluruh halaman.

Berikut adalah panduan langkah demi langkah untuk menyelesaikan **Praktikum 4** (Menghapus Data / DELETE) dan **Soal 4**.

Pada tahap ini, kita akan menambahkan fitur "Swipe to Delete" menggunakan widget `Dismissible` dan menghubungkannya dengan API.

-----

### Langkah 1: Konfigurasi WireMock (DELETE Stub)

Kita perlu menyiapkan server agar bisa menerima permintaan penghapusan.

1.  Buka [WireMock Cloud](https://app.wiremock.cloud/).
2.  Buat **New Stub** baru.
3.  Isi konfigurasi berikut:
      * **Name:** `Delete Pizza`
      * **Method:** `DELETE`
      * **URL Path:** `/pizza`
      * **Response Status:** `200`
      * **Response Body Type:** `JSON`
      * **Response Body:** `{"message": "Pizza was deleted"}`
4.  Klik **Save**.

-----

### Langkah 2: Update `lib/httphelper.dart`

Tambahkan method `deletePizza` di dalam class `HttpHelper`.

```dart
  // ... kode sebelumnya (postPizza, putPizza, dll) ...

  // PRAKTIKUM 4: Method DELETE
  Future<String> deletePizza(int id) async {
    const deletePath = '/pizza';
    Uri url = Uri.https(authority, deletePath);
    
    // Melakukan DELETE Request
    // Catatan: Di Real API biasanya URL-nya '/pizza/$id', 
    // tapi kita ikuti instruksi modul yang menggunakan path '/pizza' saja.
    http.Response r = await http.delete(url);
    
    return r.body;
  }
} // Tutup kurung kurawal class HttpHelper
```

-----

### Langkah 3: Update `lib/main.dart`

Kita akan membungkus `ListTile` dengan widget `Dismissible`. Widget ini memungkinkan efek geser (swipe) untuk menghapus item.

Ubah bagian `itemBuilder` di dalam `FutureBuilder` menjadi seperti ini:

```dart
// ... di dalam method build ...
body: FutureBuilder(
  future: callPizzas(),
  builder: (BuildContext context, AsyncSnapshot<List<Pizza>> snapshot) {
    if (snapshot.hasError) {
      return const Center(child: Text('Error loading data'));
    }
    if (!snapshot.hasData) {
      return const Center(child: CircularProgressIndicator());
    }
    
    return ListView.builder(
      itemCount: (snapshot.data == null) ? 0 : snapshot.data!.length,
      itemBuilder: (BuildContext context, int position) {
        // PRAKTIKUM 4: Bungkus ListTile dengan Dismissible
        return Dismissible(
          // Key harus unik. Menggunakan ID lebih aman daripada index/position
          key: Key(snapshot.data![position].id.toString()),
          
          // Tambahkan background warna merah agar terlihat saat di-swipe (Opsional UX)
          background: Container(color: Colors.red),
          
          onDismissed: (direction) {
            HttpHelper helper = HttpHelper();
            
            // 1. Simpan ID pizza yang akan dihapus
            int idToRemove = snapshot.data![position].id!;
            
            // 2. Panggil API DELETE
            helper.deletePizza(idToRemove);
            
            // 3. Hapus item dari list lokal agar tidak error saat scroll
            // (Kita hapus dari snapshot.data karena UI belum refresh total)
            snapshot.data!.removeAt(position);
            
            // Tampilkan notifikasi (Snackbar)
            ScaffoldMessenger.of(context).showSnackBar(
              SnackBar(content: Text("Pizza with ID $idToRemove deleted"))
            );
          },
          
          child: ListTile(
            title: Text(snapshot.data![position].pizzaName ?? ''),
            subtitle: Text(
              '${snapshot.data![position].description} - € ${snapshot.data![position].price}',
            ),
            onTap: () {
              Navigator.push(
                context,
                MaterialPageRoute(
                  builder: (context) => PizzaDetailScreen(
                    pizza: snapshot.data![position],
                    isNew: false,
                  ),
                ),
              );
            },
          ),
        );
      },
    );
  },
),
// ...
```

![Screenshot Aplikasi](img/prak4.gif)


**Penjelasan Singkat:**
`Dismissible` bekerja dengan memantau gestur geser pengguna. Ketika geseran selesai (`onDismissed`), kita memanggil fungsi `helper.deletePizza()` untuk memberitahu server (Mock) agar menghapus data, dan kita juga menghapus data dari list tampilan lokal (`snapshot.data!.removeAt`) agar UI sinkron tanpa perlu reload seluruh halaman.