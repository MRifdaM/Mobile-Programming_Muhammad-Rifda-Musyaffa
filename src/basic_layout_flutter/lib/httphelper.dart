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
}