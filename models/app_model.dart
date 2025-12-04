class AppModel {
  final String id;
  final String name;
  final String shortDescription;
  final String iconUrl;
  final String category;
  final double rating;
  final String downloads;
  final String playStoreUrl;
  final bool isFeatured;

  AppModel({
    required this.id,
    required this.name,
    required this.shortDescription,
    required this.iconUrl,
    required this.category,
    required this.rating,
    required this.downloads,
    required this.playStoreUrl,
    this.isFeatured = false,
  });
}

class AppCategories {
  static const String all = "All";
  static const String productivity = "Productivity";
  static const String lifestyle = "Lifestyle";
  static const String utilities = "Utilities";
  static const String entertainment = "Entertainment";
  static const String education = "Education";
  static const String health = "Health";
  static const String finance = "Finance";
  static const String business = "Business";
  static const String shopping = "Shopping";

  static List<String> getAllCategories() {
    return [
      all,
      productivity,
      lifestyle,
      utilities,
      business,
      shopping,
      entertainment,
      education,
      health,
      finance,
    ];
  }
}