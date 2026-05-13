//model data post
class PostModel {
  int id;
  String title; 
  String body;

  //constructor
  PostModel({
    required this.id,
    required this.title,
    required this.body,
  });

  //factory method untuk membuat objek dari json
  factory PostModel.fromJson(Map<String, dynamic> json) {
    return PostModel(
      //mengambil data dari json dan mengisi atribut model
      id: json['id'],
      title: json['title'],
      body: json['body'],
    );
  }
}
