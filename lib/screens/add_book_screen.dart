import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../provider/book_provider.dart';

class AddBookScreen extends ConsumerStatefulWidget {
  final Book? book;

  const AddBookScreen({Key? key, this.book}) : super(key: key);

  @override
  ConsumerState<AddBookScreen> createState() => _AddBookScreenState();
}

class _AddBookScreenState extends ConsumerState<AddBookScreen> {
  final _formKey = GlobalKey<FormState>();
  late TextEditingController _titleController;
  late TextEditingController _authorController;
  late TextEditingController _categoryController;
  late TextEditingController _yearController;
  late TextEditingController _descController;
  late TextEditingController _stockController; // KODE BARU

  @override
  void initState() {
    super.initState();
    _titleController = TextEditingController(text: widget.book?.title ?? '');
    _authorController = TextEditingController(text: widget.book?.author ?? '');
    _categoryController = TextEditingController(text: widget.book?.category ?? '');
    _yearController = TextEditingController(text: widget.book?.year ?? '');
    _descController = TextEditingController(text: widget.book?.description ?? '');
    _stockController = TextEditingController(text: widget.book?.stock.toString() ?? '0'); // KODE BARU
  }

  @override
  void dispose() {
    _titleController.dispose();
    _authorController.dispose();
    _categoryController.dispose();
    _yearController.dispose();
    _descController.dispose();
    _stockController.dispose(); // KODE BARU
    super.dispose();
  }

  void _saveForm() {
    if (_formKey.currentState!.validate()) {
      final int inputStock = int.tryParse(_stockController.text.trim()) ?? 0;

      if (widget.book == null) {
        final newBook = Book(
          id: DateTime.now().millisecondsSinceEpoch.toString(),
          title: _titleController.text.trim(),
          author: _authorController.text.trim(),
          category: _categoryController.text.trim(),
          year: _yearController.text.trim(),
          description: _descController.text.trim(),
          stock: inputStock,
        );
        ref.read(bookProvider.notifier).addBook(newBook);
      } else {
        final updatedBook = widget.book!.copyWith(
          title: _titleController.text.trim(),
          author: _authorController.text.trim(),
          category: _categoryController.text.trim(),
          year: _yearController.text.trim(),
          description: _descController.text.trim(),
          stock: inputStock,
        );
        ref.read(bookProvider.notifier).updateBook(updatedBook);
      }

      Navigator.pop(context);
    }
  }

  @override
  Widget build(BuildContext context) {
    final isEdit = widget.book != null;

    return Scaffold(
      backgroundColor: const Color(0xFFF8FAFC),
      appBar: AppBar(
        title: Text(isEdit ? 'Edit Informasi Buku' : 'Tambah Buku Baru', 
          style: const TextStyle(fontWeight: FontWeight.bold, color: Colors.white)),
        backgroundColor: const Color(0xFF4F46E5),
        iconTheme: const IconThemeData(color: Colors.white),
        elevation: 0,
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(24.0),
        child: Form(
          key: _formKey,
          child: Column(
            children: [
              _buildTextField(controller: _titleController, label: 'Judul Buku', icon: Icons.book_outlined),
              const SizedBox(height: 16),
              _buildTextField(controller: _authorController, label: 'Nama Penulis', icon: Icons.person_outline),
              const SizedBox(height: 16),
              _buildTextField(controller: _categoryController, label: 'Kategori', icon: Icons.category_outlined),
              const SizedBox(height: 16),
              _buildTextField(controller: _yearController, label: 'Tahun Terbit', icon: Icons.calendar_today_outlined, keyboardType: TextInputType.number),
              const SizedBox(height: 16),
              _buildTextField(controller: _stockController, label: 'Jumlah Stok Buku', icon: Icons.inventory_2_outlined, keyboardType: TextInputType.number), // KODE BARU
              const SizedBox(height: 16),
              _buildTextField(controller: _descController, label: 'Sinopsis / Deskripsi', icon: Icons.description_outlined, maxLines: 4),
              const SizedBox(height: 32),
              SizedBox(
                width: double.infinity,
                height: 50,
                child: ElevatedButton(
                  onPressed: _saveForm,
                  style: ElevatedButton.styleFrom(
                    backgroundColor: const Color(0xFF4F46E5),
                    shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
                  ),
                  child: Text(isEdit ? 'Simpan Perubahan' : 'Tambah Buku', 
                    style: const TextStyle(color: Colors.white, fontWeight: FontWeight.bold, fontSize: 16)),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildTextField({
    required TextEditingController controller,
    required String label,
    required IconData icon,
    int maxLines = 1,
    TextInputType keyboardType = TextInputType.text,
  }) {
    return TextFormField(
      controller: controller,
      maxLines: maxLines,
      keyboardType: keyboardType,
      decoration: InputDecoration(
        labelText: label,
        prefixIcon: Icon(icon, color: const Color(0xFF4F46E5)),
        filled: true,
        fillColor: Colors.white,
        border: OutlineInputBorder(borderRadius: BorderRadius.circular(12), borderSide: const BorderSide(color: Color(0xFFE2E8F0))),
        enabledBorder: OutlineInputBorder(borderRadius: BorderRadius.circular(12), borderSide: const BorderSide(color: Color(0xFFE2E8F0))),
      ),
      validator: (val) => val == null || val.isEmpty ? '$label wajib diisi' : null,
    );
  }
}