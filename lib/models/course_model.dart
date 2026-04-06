class Course {
  final int id;
  final String title;
  final String description;
  final String imageUrl;
  final String category;
  final double price;
  final double rating;
  final int duration;
  final int enrollments;

  Course({
    required this.id,
    required this.title,
    required this.description,
    required this.imageUrl,
    required this.category,
    required this.price,
    required this.rating,
    required this.duration,
    required this.enrollments,
  });

  factory Course.fromJson(Map<String, dynamic> json) {
    return Course(
      id: json['id'],
      title: json['title'],
      description: json['description'],
      imageUrl: json['image_url'],
      category: json['category'] ?? 'General',
      price: double.parse(json['price'].toString()),
      rating: double.parse(json['rating'].toString()),
      duration: json['duration'],
      enrollments: json['enrollments'],
    );
  }
}