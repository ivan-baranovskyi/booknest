import 'dart:io';
import 'package:flutter/material.dart';
import 'package:image_picker/image_picker.dart';
import 'package:uuid/uuid.dart';

import '../models/book.dart';

class AddBookScreen extends StatefulWidget {
  const AddBookScreen({super.key});

  @override
  State<AddBookScreen> createState() => _AddBookScreenState();
}

class _AddBookScreenState extends State<AddBookScreen> {
  final titleCtrl = TextEditingController();
  final descCtrl = TextEditingController();
  double rating = 3;
  File? image;

  Future<void> pickImage() async {
    final picker = ImagePicker();
    final picked = await picker.pickImage(source: ImageSource.camera);
    if (picked != null) {
      setState(() => image = File(picked.path));
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('➕ Dodaj książkę')),
      body: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          children: [
            TextField(
              controller: titleCtrl,
              decoration: const InputDecoration(labelText: 'Tytuł'),
            ),
            TextField(
              controller: descCtrl,
              decoration: const InputDecoration(labelText: 'Opis'),
            ),
            Slider(
              value: rating,
              min: 1,
              max: 5,
              divisions: 4,
              label: rating.toString(),
              onChanged: (v) => setState(() => rating = v),
            ),
            ElevatedButton.icon(
              icon: const Icon(Icons.camera),
              label: const Text('Zdjęcie okładki'),
              onPressed: pickImage,
            ),
            const Spacer(),
            ElevatedButton(
              onPressed: () {
                final book = Book(
                  id: const Uuid().v4(),
                  title: titleCtrl.text,
                  description: descCtrl.text,
                  rating: rating,
                  image: image,
                );
                Navigator.pop(context, book);
              },
              child: const Text('Zapisz'),
            ),
          ],
        ),
      ),
    );
  }
}
