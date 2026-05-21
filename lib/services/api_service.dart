import 'dart:convert';
import 'package:http/http.dart' as http;
import '../models/book_model.dart';
import '../models/spell_model.dart';

class ApiService {
  Future<List<BookModel>> fetchBooks() async {
    final response = await http.get(
      Uri.parse("https://potterapi-fedeperin.vercel.app/en/books"),
    );
    if (response.statusCode == 200) {
      List data = json.decode(response.body);
      return data.map((e) => BookModel.fromJson(e)).toList();
    }
    throw Exception("Gagal ambil data Buku");
  }

  Future<List<SpellModel>> fetchSpells() async {
    final response = await http.get(
      Uri.parse("https://potterapi-fedeperin.vercel.app/en/spells"),
    );
    if (response.statusCode == 200) {
      List data = json.decode(response.body);
      return data.map((e) => SpellModel.fromJson(e)).toList();
    }
    throw Exception("Gagal ambil data Sihir");
  }
}
