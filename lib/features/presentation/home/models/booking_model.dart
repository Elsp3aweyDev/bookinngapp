class BookingModel {
  final String? image;
  final String title;
  final String? description;
  final Source? source;
  final num price;

  BookingModel({
    required this.price,
    required this.source,
    required this.image,
    required this.title,
    required this.description,
  });

  factory BookingModel.fromjson(json) {
    return BookingModel(
      price: _parsePrice(json["price"]),
      source: json["source"] != null
          ? Source(id: json["source"]["id"], name: json["source"]["name"])
          : null,
      image: json["urlToImage"],
      title: json["title"] ?? "",
      description: json["description"],
    );
  }

  // 🔥 دالة قوية لاستخراج الرقم من أي نص مثل "350 جنيه مصري"
  static num _parsePrice(dynamic value) {
    if (value == null) return 0;

    // لو القيمة رقم بالفعل
    if (value is num) return value;

    // لو القيمة نص → نستخرج أول رقم يظهر فيه
    final text = value.toString();

    final RegExp regExp = RegExp(r'\d+');
    final match = regExp.firstMatch(text);

    if (match != null) {
      return num.tryParse(match.group(0)!) ?? 0;
    }

    return 0; // لو مفيش رقم في النص
  }
}

class Source {
  final num id;
  final String name;

  Source({required this.id, required this.name});
}
