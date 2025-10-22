import 'dart:convert';

/// Helper functions for top-level conversion
IcecreamData icecreamDataFromJson(String str) =>
    IcecreamData.fromJson(json.decode(str) as Map<String, dynamic>);

String icecreamDataToJson(IcecreamData data) => json.encode(data.toJson());

class IcecreamData {
  final List<Icecreams>? icecreams;

  const IcecreamData({this.icecreams});

  IcecreamData copyWith({List<Icecreams>? icecreams}) {
    return IcecreamData(icecreams: icecreams ?? this.icecreams);
  }

  Map<String, dynamic> toJson() {
    return {'icecreams': icecreams?.map((e) => e.toJson()).toList()};
  }

  static IcecreamData fromJson(Map<String, dynamic> json) {
    return IcecreamData(
      icecreams: json['icecreams'] == null
          ? null
          : (json['icecreams'] as List)
                .map((e) => Icecreams.fromJson(e as Map<String, dynamic>))
                .toList(),
    );
  }

  @override
  String toString() {
    return 'IcecreamData(icecreams: $icecreams)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other is IcecreamData &&
            runtimeType == other.runtimeType &&
            other.icecreams == icecreams);
  }

  @override
  int get hashCode => Object.hash(runtimeType, icecreams);
}

class Icecreams {
  final String? flavor;
  final String? description;
  final List<String>? toppings;
  final List<Ingredients>? ingredients;
  final int? price;
  final String? image;

  const Icecreams({
    this.flavor,
    this.description,
    this.toppings,
    this.ingredients,
    this.price,
    this.image,
  });

  Icecreams copyWith({
    String? flavor,
    String? description,
    List<String>? toppings,
    List<Ingredients>? ingredients,
    int? price,
    String? image,
  }) {
    return Icecreams(
      flavor: flavor ?? this.flavor,
      description: description ?? this.description,
      toppings: toppings ?? this.toppings,
      ingredients: ingredients ?? this.ingredients,
      price: price ?? this.price,
      image: image ?? this.image,
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'flavor': flavor,
      'description': description,
      'toppings': toppings,
      'ingredients': ingredients?.map((e) => e.toJson()).toList(),
      'price': price,
      'image': image,
    };
  }

  static Icecreams fromJson(Map<String, dynamic> json) {
    return Icecreams(
      flavor: json['flavor'] == null ? null : json['flavor'] as String,
      description: json['description'] == null
          ? null
          : json['description'] as String,
      toppings: json['toppings'] == null
          ? null
          : List<String>.from(json['toppings'] as List),
      ingredients: json['ingredients'] == null
          ? null
          : (json['ingredients'] as List)
                .map((e) => Ingredients.fromJson(e as Map<String, dynamic>))
                .toList(),
      price: json['price'] == null ? null : json['price'] as int,
      image: json['image'] == null ? null : json['image'] as String,
    );
  }

  @override
  String toString() {
    return 'Icecreams(flavor: $flavor, price: $price)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other is Icecreams &&
            runtimeType == other.runtimeType &&
            other.flavor == flavor &&
            other.description == description &&
            other.toppings == toppings &&
            other.ingredients == ingredients &&
            other.price == price &&
            other.image == image);
  }

  @override
  int get hashCode => Object.hash(
    runtimeType,
    flavor,
    description,
    toppings,
    ingredients,
    price,
    image,
  );
}

class Ingredients {
  final String? name;
  final String? quantity;

  const Ingredients({this.name, this.quantity});

  Ingredients copyWith({String? name, String? quantity}) {
    return Ingredients(
      name: name ?? this.name,
      quantity: quantity ?? this.quantity,
    );
  }

  Map<String, dynamic> toJson() {
    return {'name': name, 'quantity': quantity};
  }

  static Ingredients fromJson(Map<String, dynamic> json) {
    return Ingredients(
      name: json['name'] == null ? null : json['name'] as String,
      quantity: json['quantity'] == null ? null : json['quantity'] as String,
    );
  }

  @override
  String toString() => 'Ingredients(name: $name, quantity: $quantity)';

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other is Ingredients &&
            runtimeType == other.runtimeType &&
            other.name == name &&
            other.quantity == quantity);
  }

  @override
  int get hashCode => Object.hash(runtimeType, name, quantity);
}
