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