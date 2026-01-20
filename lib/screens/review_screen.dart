import 'package:flutter/material.dart';
import '../services/review_service.dart';

class ReviewScreen extends StatelessWidget {
  final String bookTitle;

  const ReviewScreen({super.key, required this.bookTitle});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text('💬 Recenzje')),
      body: FutureBuilder<List<String>>(
        future: ReviewService.fetchReviews(),
        builder: (context, snapshot) {
          if (!snapshot.hasData) {
            return const Center(child: CircularProgressIndicator());
          }

          return ListView(
            children: snapshot.data!
                .map((review) => ListTile(title: Text(review)))
                .toList(),
          );
        },
      ),
    );
  }
}
