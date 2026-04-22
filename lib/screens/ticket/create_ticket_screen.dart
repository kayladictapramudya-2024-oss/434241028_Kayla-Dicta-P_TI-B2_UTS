import 'package:flutter/material.dart';
import 'package:image_picker/image_picker.dart';
import 'dart:io';
import '../../core/constants/app_colors.dart';

class CreateTicketScreen extends StatefulWidget {
  const CreateTicketScreen({super.key});

  @override
  State<CreateTicketScreen> createState() => _CreateTicketScreenState();
}

class _CreateTicketScreenState extends State<CreateTicketScreen> {
  final _formKey = GlobalKey<FormState>();
  File? _image; // Untuk menampung file gambar (FR-005 point 2)
  String _selectedCategory = 'Hardware';
  final List<String> _categories = ['Hardware', 'Software', 'Network', 'Other'];

  // Fungsi mengambil gambar dari kamera atau galeri
  Future<void> _pickImage(ImageSource source) async {
    final picker = ImagePicker();
    final pickedFile = await picker.pickImage(source: source);

    if (pickedFile != null) {
      setState(() {
        _image = File(pickedFile.path);
      });
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.background,
      appBar: AppBar(
        title: const Text("Buat Tiket Baru", style: TextStyle(color: Colors.white)),
        backgroundColor: AppColors.corporateBlue,
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(20),
        child: Form(
          key: _formKey,
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              const Text("Kategori Kendala", style: TextStyle(fontWeight: FontWeight.bold)),
              DropdownButtonFormField(
                value: _selectedCategory,
                items: _categories.map((c) => DropdownMenuItem(value: c, child: Text(c))).toList(),
                onChanged: (val) => setState(() => _selectedCategory = val as String),
              ),
              const SizedBox(height: 20),

              TextFormField(
                decoration: const InputDecoration(labelText: "Judul Masalah", hintText: "Contoh: Laptop mati total"),
                validator: (val) => val!.isEmpty ? "Judul tidak boleh kosong" : null,
              ),
              const SizedBox(height: 20),

              TextFormField(
                maxLines: 4,
                decoration: const InputDecoration(labelText: "Deskripsi Lengkap", alignLabelWithHint: true),
                validator: (val) => val!.isEmpty ? "Deskripsi tidak boleh kosong" : null,
              ),
              const SizedBox(height: 20),

              const Text("Lampiran Gambar (FR-005)", style: TextStyle(fontWeight: FontWeight.bold)), //
              const SizedBox(height: 10),

              // Preview Gambar
              _image != null
                  ? Container(
                height: 200,
                width: double.infinity,
                decoration: BoxDecoration(border: Border.all(color: Colors.grey), borderRadius: BorderRadius.circular(8)),
                child: Image.file(_image!, fit: BoxFit.cover),
              )
                  : const Text("Belum ada gambar yang diupload"),

              Row(
                children: [
                  TextButton.icon(
                      onPressed: () => _pickImage(ImageSource.camera),
                      icon: const Icon(Icons.camera_alt), label: const Text("Kamera")
                  ),
                  TextButton.icon(
                      onPressed: () => _pickImage(ImageSource.gallery),
                      icon: const Icon(Icons.photo_library), label: const Text("Galeri")
                  ),
                ],
              ),

              const SizedBox(height: 40),
              SizedBox(
                width: double.infinity,
                height: 50,
                child: ElevatedButton(
                  style: ElevatedButton.styleFrom(backgroundColor: AppColors.corporateBlue),
                  onPressed: () {
                    if (_formKey.currentState!.validate()) {
                      // Logic simpan tiket [cite: 63]
                      ScaffoldMessenger.of(context).showSnackBar(const SnackBar(content: Text("Tiket Berhasil Dibuat!")));
                      Navigator.pop(context);
                    }
                  },
                  child: const Text("KIRIM TIKET", style: TextStyle(color: Colors.white, fontWeight: FontWeight.bold)),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}