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
      // // Mengamankan konversi ID (meskipun JSON mengirim "1" string, tetap jadi int)
      // id: int.tryParse(json['id'].toString()) ?? 0,

      // // Mengamankan String dan Null
      // pizzaName: json['pizzaName']?.toString() ?? '',
      // description: json['description']?.toString() ?? '',

      // // Mengamankan konversi Price (meskipun JSON mengirim "8.5" string)
      // price: double.tryParse(json['price'].toString()) ?? 0.0,

      // imageUrl: json['imageUrl']?.toString() ?? '',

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
      // 'id': id,
      // 'pizzaName': pizzaName,
      // 'description': description,
      // 'price': price,
      // 'imageUrl': imageUrl,
      keyId: id,
      keyName: pizzaName,
      keyDescription: description,
      keyPrice: price,
      keyImage: imageUrl,
    };
  }
}
