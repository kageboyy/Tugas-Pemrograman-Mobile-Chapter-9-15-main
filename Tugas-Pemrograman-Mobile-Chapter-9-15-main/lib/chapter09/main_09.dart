import 'package:flutter/material.dart';

// --- BAGIAN 1: Entry Point Chapter 9 ---
// File ini dipanggil dari main.dart utama
// Tidak memakai MaterialApp agar tombol BACK otomatis

class BooksApp extends StatelessWidget {
  const BooksApp({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text("Chapter 9: Books Listing (Dummy)"),
        backgroundColor: Colors.blueAccent,
      ),
      body: const BooksListing(),
    );
  }
}

// --- BAGIAN 2: Dummy Data ---
List<Map<String, dynamic>> bookData() {
  return [
    {
      'title': 'Core Python Programming',
      'authors': ['Wesley J. Chun'],
      'image': 'assets/book_cover.png'
    },
    {
      'title': 'Java: The Complete Reference',
      'authors': ['Herbert Schildt'],
      'image': 'assets/book_cover.png'
    },
    {
      'title': 'Flutter in Action',
      'authors': ['Eric Windmill'],
      'image': 'assets/book_cover.png'
    },
    {
      'title': 'Clean Architecture',
      'authors': ['Robert C. Martin'],
      'image': 'assets/book_cover.png'
    }
  ];
}

// --- BAGIAN 3: Tampilan List ---
class BooksListing extends StatelessWidget {
  final List<Map<String, dynamic>> booksListing = bookData();

  BooksListing({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return ListView.builder(
      itemCount: booksListing.length,
      itemBuilder: (context, index) {
        final book = booksListing[index];
        final String title = book['title'] as String;
        final List<dynamic> authors = book['authors'] as List<dynamic>;
        final String imagePath = book['image'] as String;

        return Card(
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(10.0),
          ),
          elevation: 5,
          margin: const EdgeInsets.all(10),
          child: Padding(
            padding: const EdgeInsets.all(8.0),
            child: Row(
              children: [
                // Text
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        title,
                        style: const TextStyle(
                          fontSize: 16,
                          fontWeight: FontWeight.bold,
                        ),
                        maxLines: 2,
                        overflow: TextOverflow.ellipsis,
                      ),
                      const SizedBox(height: 8),
                      Text(
                        'Author(s): ${authors.join(", ")}',
                        style: const TextStyle(
                          fontSize: 14,
                          color: Colors.grey,
                        ),
                      ),
                    ],
                  ),
                ),

                const SizedBox(width: 10),

                // Image
                ClipRRect(
                  borderRadius: BorderRadius.circular(5),
                  child: Image.asset(
                    imagePath,
                    height: 80,
                    width: 60,
                    fit: BoxFit.cover,
                    errorBuilder: (context, error, stackTrace) {
                      return Container(
                        height: 80,
                        width: 60,
                        color: Colors.grey[300],
                        child: const Icon(
                          Icons.broken_image,
                          color: Colors.red,
                        ),
                      );
                    },
                  ),
                ),
              ],
            ),
          ),
        );
      },
    );
  }
}
