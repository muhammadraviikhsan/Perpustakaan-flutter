import 'dart:io';
import 'package:dio/dio.dart';
import 'package:shared_preferences/shared_preferences.dart';

class ApiService {
  final Dio _dio = Dio();
  // Ganti URL ini dengan IP Address komputermu jika di-run di HP asli/emulator
  final String baseUrl = "http://localhost:8000/api";

  ApiService() {
    _dio.options.baseUrl = baseUrl;
    _dio.options.headers['Accept'] = 'application/json';
    
    _dio.interceptors.add(InterceptorsWrapper(
      // Di sini kita sebutkan tipe datanya secara jelas (RequestOptions & RequestInterceptorHandler)
      onRequest: (RequestOptions options, RequestInterceptorHandler handler) async {
        SharedPreferences prefs = await SharedPreferences.getInstance();
        String? token = prefs.getString('token');
        if (token != null) {
          options.headers['Authorization'] = 'Bearer $token';
        }
        // PERBAIKAN: Langsung panggil handler.next tanpa kata 'return'
        handler.next(options);
      },
    ));
  }

  Future<Response> addBook(Map<String, dynamic> data, File? imageFile) async {
    try {
      FormData formData = FormData.fromMap(data);

      if (imageFile != null) {
        String fileName = imageFile.path.split('/').last;
        formData.files.add(MapEntry(
          'foto',
          await MultipartFile.fromFile(imageFile.path, filename: fileName),
        ));
      }

      Response response = await _dio.post('/books', data: formData);
      return response;
    } catch (e) {
      rethrow;
    }
  }
}