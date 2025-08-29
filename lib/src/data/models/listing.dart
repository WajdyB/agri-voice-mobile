import 'package:equatable/equatable.dart';

class Listing extends Equatable {
  final String id;
  final String produceType;
  final double quantity;
  final String quantityUnit;
  final double price;
  final String priceUnit;
  final String userName;
  final String cooperativeName;
  final String description;
  final String imageUrl;
  final DateTime createdAt;
  final DateTime expiryDate;
  final bool isAvailable;
  final String location;

  const Listing({
    required this.id,
    required this.produceType,
    required this.quantity,
    required this.quantityUnit,
    required this.price,
    required this.priceUnit,
    required this.userName,
    required this.cooperativeName,
    required this.description,
    required this.imageUrl,
    required this.createdAt,
    required this.expiryDate,
    this.isAvailable = true,
    required this.location,
  });

  factory Listing.fromJson(Map<String, dynamic> json) {
    return Listing(
      id: json['id'] as String,
      produceType: json['produceType'] as String,
      quantity: (json['quantity'] as num).toDouble(),
      quantityUnit: json['quantityUnit'] as String,
      price: (json['price'] as num).toDouble(),
      priceUnit: json['priceUnit'] as String,
      userName: json['userName'] as String,
      cooperativeName: json['cooperativeName'] as String,
      description: json['description'] as String,
      imageUrl: json['imageUrl'] as String,
      createdAt: DateTime.parse(json['createdAt'] as String),
      expiryDate: DateTime.parse(json['expiryDate'] as String),
      isAvailable: json['isAvailable'] as bool? ?? true,
      location: json['location'] as String,
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'produceType': produceType,
      'quantity': quantity,
      'quantityUnit': quantityUnit,
      'price': price,
      'priceUnit': priceUnit,
      'userName': userName,
      'cooperativeName': cooperativeName,
      'description': description,
      'imageUrl': imageUrl,
      'createdAt': createdAt.toIso8601String(),
      'expiryDate': expiryDate.toIso8601String(),
      'isAvailable': isAvailable,
      'location': location,
    };
  }

  Listing copyWith({
    String? id,
    String? produceType,
    double? quantity,
    String? quantityUnit,
    double? price,
    String? priceUnit,
    String? userName,
    String? cooperativeName,
    String? description,
    String? imageUrl,
    DateTime? createdAt,
    DateTime? expiryDate,
    bool? isAvailable,
    String? location,
  }) {
    return Listing(
      id: id ?? this.id,
      produceType: produceType ?? this.produceType,
      quantity: quantity ?? this.quantity,
      quantityUnit: quantityUnit ?? this.quantityUnit,
      price: price ?? this.price,
      priceUnit: priceUnit ?? this.priceUnit,
      userName: userName ?? this.userName,
      cooperativeName: cooperativeName ?? this.cooperativeName,
      description: description ?? this.description,
      imageUrl: imageUrl ?? this.imageUrl,
      createdAt: createdAt ?? this.createdAt,
      expiryDate: expiryDate ?? this.expiryDate,
      isAvailable: isAvailable ?? this.isAvailable,
      location: location ?? this.location,
    );
  }

  @override
  List<Object?> get props => [
        id,
        produceType,
        quantity,
        quantityUnit,
        price,
        priceUnit,
        userName,
        cooperativeName,
        description,
        imageUrl,
        createdAt,
        expiryDate,
        isAvailable,
        location,
      ];
}
