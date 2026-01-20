import 'dart:io';

class Book {
  final String id;
  final String title;
  final String description;
  final double rating;
  final File? image;

  Book({
    required this.id,
    required this.title,
    required this.description,
    required this.rating,
    this.image,
  });
}
