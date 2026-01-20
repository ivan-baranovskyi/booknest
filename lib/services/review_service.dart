import 'dart:convert';
import 'package:http/http.dart' as http;

class ReviewService {
  static Future<List<String>> fetchReviews() async {
    final response = await http.get(
      Uri.parse('https://jsonplaceholder.typicode.com/comments?_limit=5'),
    );

    final data = json.decode(response.body) as List;
    return data.map((e) => e['body'].toString()).toList();
  }
}
