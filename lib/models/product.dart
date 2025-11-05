import 'package:equatable/equatable.dart';

class Product extends Equatable {
  final int id;
  final String title;
  final double price;
  final String description;
  final String? image;

  const Product({
    required this.id,
    required this.title,
    required this.price,
    required this.description,
    this.image,
  });

  factory Product.fromJson(Map<String, dynamic> json) {
    return Product(
      id: json['id'] as int,
      title: json['title'] as String,
      price: (json['price'] as num).toDouble(),
      description: json['description'] as String,
      image: json['thumbnail'] as String? ?? 
             (json['images'] != null && (json['images'] as List).isNotEmpty 
                ? (json['images'] as List)[0] as String? 
                : null),
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'title': title,
      'price': price,
      'description': description,
      'thumbnail': image,
    };
  }

  Product copyWith({
    int? id,
    String? title,
    double? price,
    String? description,
    String? image,
  }) {
    return Product(
      id: id ?? this.id,
      title: title ?? this.title,
      price: price ?? this.price,
      description: description ?? this.description,
      image: image ?? this.image,
    );
  }

  @override
  List<Object?> get props => [id, title, price, description, image];

  @override
  String toString() {
    return 'Product(id: $id, title: $title, price: $price, description: $description)';
  }
}