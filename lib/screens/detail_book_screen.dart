import 'package:flutter/material.dart';
import 'package:get/get.dart';
import '../models/book_model.dart';

class DetailBookScreen extends StatelessWidget {
  const DetailBookScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final BookModel book = Get.arguments as BookModel;

    return Scaffold(
      backgroundColor: Colors.white,
      appBar: AppBar(
        title: Text(
          book.title,
          style: const TextStyle(fontSize: 15),
          overflow: TextOverflow.ellipsis,
        ),
        backgroundColor: Colors.white,
        elevation: 1,
        foregroundColor: Colors.black,
      ),
      body: SingleChildScrollView(
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // Cover Image
            Image.network(
              book.cover,
              width: double.infinity,
              height: 280,
              fit: BoxFit.contain,
              errorBuilder: (context, error, stack) => Container(
                height: 280,
                color: Colors.grey[100],
                child: const Icon(Icons.book, color: Colors.grey, size: 60),
              ),
            ),
            const Divider(height: 1),
            Padding(
              padding: const EdgeInsets.all(16.0),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  // Judul
                  Text(
                    book.title,
                    style: const TextStyle(
                      fontSize: 20,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                  const SizedBox(height: 8),

                  // Detail baris
                  _infoRow("Original title", book.originalTitle),
                  const SizedBox(height: 4),
                  _infoRow("Release date", book.releaseDate),
                  const SizedBox(height: 4),
                  _infoRow("Total pages", book.pages.toString()),
                  const SizedBox(height: 20),

                  // Deskripsi
                  Text(
                    book.description.isNotEmpty
                        ? book.description
                        : "No description available.",
                    style: const TextStyle(
                      fontSize: 14,
                      height: 1.6,
                      color: Colors.black87,
                    ),
                  ),
                  const SizedBox(height: 24),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _infoRow(String label, String value) {
    return RichText(
      text: TextSpan(
        style: const TextStyle(fontSize: 13, color: Colors.black87),
        children: [
          TextSpan(
            text: "$label : ",
            style: const TextStyle(fontWeight: FontWeight.bold),
          ),
          TextSpan(text: value),
        ],
      ),
    );
  }
}
