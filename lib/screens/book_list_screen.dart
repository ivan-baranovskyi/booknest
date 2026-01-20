import 'package:flutter/material.dart';

import '../models/book.dart';
import '../widgets/book_card.dart';
import '../services/book_service.dart';
import 'add_book_screen.dart';
import 'review_screen.dart';

class BookListScreen extends StatefulWidget {
  const BookListScreen({super.key});

  @override
  State<BookListScreen> createState() => _BookListScreenState();
}

class _BookListScreenState extends State<BookListScreen> {
  final List<Book> books = [];

  @override
  void initState() {
    super.initState();
    loadBooksFromApi();
  }

  Future<void> loadBooksFromApi() async {
    final apiBooks = await BookService.fetchBooks();

    setState(() {
      books.addAll(
        apiBooks.map(
          (b) => Book(
            id: b['id'].toString(),
            title: b['title'],
            description: b['body'],
            rating: 3,
          ),
        ),
      );
    });
  }

  void addBook(Book book) {
    setState(() => books.add(book));
  }

  void deleteBook(String id) {
    setState(() => books.removeWhere((b) => b.id == id));
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('📚 BookNest')),
      floatingActionButton: FloatingActionButton(
        child: const Icon(Icons.add),
        onPressed: () async {
          final book = await Navigator.push<Book>(
            context,
            MaterialPageRoute(builder: (_) => const AddBookScreen()),
          );
          if (book != null) addBook(book);
        },
      ),
      body: ListView(
        children: books.map((book) {
          return BookCard(
            book: book,
            onDelete: () => deleteBook(book.id),
            onTap: () {
              Navigator.push(
                context,
                MaterialPageRoute(
                  builder: (_) => ReviewScreen(bookTitle: book.title),
                ),
              );
            },
          );
        }).toList(),
      ),
    );
  }
}
