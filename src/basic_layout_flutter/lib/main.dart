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
        colorScheme: ColorScheme.fromSeed(seedColor: Colors.orange),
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
        title: const Text('JSON - Rifda'),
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