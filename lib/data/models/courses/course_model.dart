class CourseModel {
  final int id;
  final String user;
  final String category;
  final String title;
  final String image; // URL string
  final int price;
  final double rating;
  final String status;

  CourseModel({
    required this.id,
    required this.user,
    required this.category,
    required this.title,
    required this.image,
    required this.price,
    required this.rating,
    required this.status,
  });

  factory CourseModel.fromJson(Map<String, dynamic> json) {
    return CourseModel(
      id: json['id'] as int,
      user: json['user'] as String? ?? '',
      category: json['category'] as String? ?? '',
      title: json['title'] as String? ?? '',
      image: json['image'] as String? ?? '',
      price: json['price'] as int? ?? 0,
      rating: (json['rating'] is int)
          ? (json['rating'] as int).toDouble()
          : (json['rating'] as double? ?? 0.0),
      status: json['status'] as String? ?? '',
    );
  }
}
