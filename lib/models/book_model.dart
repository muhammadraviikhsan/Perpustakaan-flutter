class Book {
  final int? id;
  final String kodeBuku;
  final String judulBuku;
  final String pengarang;
  final String penerbit;
  final int jumlahStok;
  final String? foto;

  Book({
    this.id,
    required this.kodeBuku,
    required this.judulBuku,
    required this.pengarang,
    required this.penerbit,
    required this.jumlahStok,
    this.foto,
  });

  factory Book.fromJson(Map<String, dynamic> json) {
    return Book(
      id: json['id'],
      kodeBuku: json['kode_buku'],
      judulBuku: json['judul_buku'],
      pengarang: json['pengarang'],
      penerbit: json['penerbit'],
      jumlahStok: json['jumlah_stok'],
      foto: json['foto'],
    );
  }
}