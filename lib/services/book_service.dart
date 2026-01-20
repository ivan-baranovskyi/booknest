import 'dart:convert';
import 'package:http/http.dart' as http;

class BookService {
  static Future<List<Map<String, dynamic>>> fetchBooks() async {
    final response = await http.get(
      Uri.parse('https://jsonplaceholder.typicode.com/posts?_limit=5'),
    );

    return List<Map<String, dynamic>>.from(
      json.decode(response.body),
    );
  }
}
