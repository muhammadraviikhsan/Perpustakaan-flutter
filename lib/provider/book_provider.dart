import 'package:flutter_riverpod/flutter_riverpod.dart';

// Model Data Buku
class Book {
  final String id;
  final String title;
  final String author;
  final String category;
  final String year;
  final String description;
  final int stock; // KODE BARU: Properti Stok

  Book({
    required this.id,
    required this.title,
    required this.author,
    required this.category,
    required this.year,
    required this.description,
    required this.stock, // Wajib diisi
  });

  Book copyWith({
    String? id,
    String? title,
    String? author,
    String? category,
    String? year,
    String? description,
    int? stock,
  }) {
    return Book(
      id: id ?? this.id,
      title: title ?? this.title,
      author: author ?? this.author,
      category: category ?? this.category,
      year: year ?? this.year,
      description: description ?? this.description,
      stock: stock ?? this.stock,
    );
  }
}

// Data Dummy Awal
class BookNotifier extends StateNotifier<List<Book>> {
  BookNotifier()
      : super([
          Book(
            id: '1',
            title: 'Laskar Pelangi',
            author: 'Andrea Hirata',
            category: 'Fiksi',
            year: '2005',
            description: 'Kisah tentang perjuangan sepuluh anak di Belitung dalam menempuh pendidikan dengan keterbatasan yang ada.',
            stock: 5, // Stok awal
          ),
          Book(
            id: '2',
            title: 'Bumi',
            author: 'Tere Liye',
            category: 'Fantasi',
            year: '2014',
            description: 'Petualangan tiga remaja bersahabat di dunia paralel yang penuh dengan kekuatan magis dan teknologi tinggi.',
            stock: 2, // Stok awal
          ),
        ]);

  void addBook(Book book) {
    state = [...state, book];
  }

  void updateBook(Book updatedBook) {
    state = [
      for (final book in state)
        if (book.id == updatedBook.id) updatedBook else book
    ];
  }

  void deleteBook(String id) {
    state = state.where((book) => book.id != id).toList();
  }
}

// Provider Global
final bookProvider = StateNotifierProvider<BookNotifier, List<Book>>((ref) {
  return BookNotifier();
});

final userRoleProvider = StateProvider<String>((ref) => 'Siswa');