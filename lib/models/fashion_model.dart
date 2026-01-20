

// ignore_for_file: public_member_api_docs, sort_constructors_first
class ProductModel {
  String title;
  String thumbnail;
  String description;
  String category;
  double price;
  double discountPercentage;
  String brand;
  String availabilityStatus;
  List<String> tags;
  String sku;
  ProductModel({
    required this.title,
    required this.thumbnail,
    required this.description,
    required this.category,
    required this.price,
    required this.discountPercentage,
    required this.brand,
    required this.availabilityStatus,
    required this.tags,
    required this.sku,
  });

  factory ProductModel.fromMap(Map<String, dynamic> data) {
    return ProductModel(
      title: data['title'] ?? "",
      thumbnail: data['thumbnail'] ?? "No Data",
      description: data['description'] ?? "",
      category: data['category'] ?? "",
      price: data['price'] ?? "",
      discountPercentage: data['discountPercentage'] ?? "",
      brand: data['brand'] ?? "No Data",
      availabilityStatus: data['availabilityStatus']  ?? "No Data",
      tags: data['tags'] ?? "No Data",
      sku: data['sku'] ?? "No Data",
    );
  }

  
}
