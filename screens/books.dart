
import 'dart:convert';
import 'package:flutter/material.dart';
import 'package:fikra/data/book_model.dart';
import 'package:http/http.dart';

class Books extends StatefulWidget {
  const Books({super.key});

  @override
  State<Books> createState() => _BooksState();
}

class _BooksState extends State<Books> {
  List<BookModel> books = [];
  bool isLoading = true; // عشان نعرض لودينغ

  @override
  void initState() {
    super.initState();
    fetchBooks();
  }

  @override
  Widget build(BuildContext context) {
    if (isLoading) {
      return const Center(child: CircularProgressIndicator());
    }

    if (books.isEmpty) {
      return const Center(child: Text("ما في كتب متاحة"));
    }

    return ListView.builder(
      itemCount: books.length,
      itemBuilder: (context, index) {
        var book = books[index];
        return Card(
          margin: const EdgeInsets.all(8),
          child: ListTile(
            leading: Image.network(
              book.cover,
              width: 60,
              height: 80,
              fit: BoxFit.cover,
              errorBuilder: (context, error, stackTrace) =>
                  const Icon(Icons.book),
            ),
            title: Text(book.title),
            subtitle: Text(
              book.description,
              maxLines: 2,
              overflow: TextOverflow.ellipsis,
            ),
          ),
        );
      },
    );
  }

  Future<void> fetchBooks() async {
    try {
      var response = await get(
        Uri.parse('https://potterapi-fedeperin.vercel.app/en/books'),
      );

      if (response.statusCode == 200) {
        var data = jsonDecode(response.body);

        List<BookModel> loadedBooks = [];
        for (var item in data) {
          loadedBooks.add(BookModel.fromJson(item));
        }

        setState(() {
          books = loadedBooks;
          isLoading = false;
        });
      } else {
        setState(() {
          isLoading = false;
        });
      }
    } catch (e) {
      setState(() {
        isLoading = false;
      });
    }
  }
}

// import 'dart:convert';

// import 'package:flutter/material.dart';
// import 'package:fikra/data/book_model.dart';
// import 'package:http/http.dart';

// class Books extends StatefulWidget {
//   Books({super.key});

//   @override
//   State<Books> createState() => _BooksState();
// }

// class _BooksState extends State<Books> {
//   List<BookModel> books = [];
//   @override
//   void initState() {
//     super.initState();
//     fetchBooks();
//   }

//   @override
//   Widget build(BuildContext context) {
//     return ListView.builder(
//       itemBuilder: (context, index) {
//         var book = books[index];
//         return ListTile(
//           leading: Image.network(
//             book.cover,
//             width: 100,
//             height: 100,
//             fit: BoxFit.fill,
//           ),
//           title: Text(book.title),
//           subtitle: Text(book.description),
//         );
//       },
//       itemCount: books.length,
//     );
//   }

//   fetchBooks() async {
//     var response = await get(
//       Uri.parse('https://potterapi-fedeperin.vercel.app/en/books'),
//     );
//     var data = jsonDecode(response.body);
    
//   }
// }