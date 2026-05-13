import 'dart:convert';
import 'package:http/http.dart' as http;
import '../model/post_model.dart';

//class service untuk mengambil data post dari API
class PostService{
  //method static untuk mengambil data post dari API
  static Future<List<PostModel>> getPosts() async {
    //inisialisasi variable response untuk menyimpan hasil response dari API
    final response = await http.get(
      //memanggil link api untuk mengambil data post
      Uri.parse('https://jsonplaceholder.typicode.com/posts'));

    //pengkondisian untuk mengecek status code dari response
    if (response.statusCode == 200) {
      //membuat variabel penampung untuk menyimpan data post yang sudah di decode dari json
      //decode response body dari json ke dalam bentuk list
      List data = jsonDecode(response.body);
      return data.map((json) => PostModel.fromJson(json)).toList();
    } else {
      //jika response gagal, lempar exception
      throw Exception('Failed to load posts');
    }
  }
}