import 'package:flutter/material.dart';
import 'model/post_model.dart';
import 'service/post_service.dart';

void main(){
  runApp(MaterialApp(home: MyApp(),title: "Pertemuan 8 - 2306007",));
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text("Post Content",
        style: TextStyle(
          color: Colors.white,
          fontWeight: FontWeight.bold,
          fontSize: 20,
        ),
        ),backgroundColor: Colors.blue,
      ),
      body: PostPage(),
    );
  }
}

class PostPage extends StatefulWidget {
  @override
  State<PostPage> createState() => _PostPageState();
}

class _PostPageState extends State<PostPage>{
  late Future<List<PostModel>> futurePosts;

@override
  void initState() {
    super.initState();
    futurePosts = PostService.getPosts();
  }

@override
Widget build(BuildContext context) {
  return FutureBuilder<List<PostModel>>(
    future: futurePosts,
    builder: (context, snapshot) {

      // jika data sudah ada maka tampilkan dalam bentuk ListView
      if (snapshot.hasData) {

        // ambil data dari snapshot
        final posts = snapshot.data!;

        // tampilkan data dalam bentuk ListView
        return ListView.builder(
          itemCount: posts.length,
          itemBuilder: (context, index) {
            final post = posts[index];
            return Card(
              child: Padding(
                padding: EdgeInsets.all(10),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      post.title,
                      style: TextStyle(
                        fontSize: 20,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                    SizedBox(height: 10),
                    Text(post.body),
                  ],
                ),
              ),
            );
          },
        );
      }

      // jika error
      else if (snapshot.hasError) {
        return Center(
          child: Text('Error: ${snapshot.error}'),
        );
      }

      // loading
      else {
        return Center(
          child: CircularProgressIndicator(),
        );
      }
    },
  );
}


}