import 'package:bookly_app/Features/Home/Data/Models/book_model/book_model.dart';
import 'package:bookly_app/Features/Home/Presentation/Views/Widgets/books_list_view_item.dart';
import 'package:flutter/material.dart';

class SearchResultListview extends StatelessWidget {
  final List<BookModel> books;

  const SearchResultListview({super.key, required this.books});

  @override
  Widget build(BuildContext context) {
    return ListView.builder(
      padding: EdgeInsets.zero,
      itemCount: books.length,
      itemBuilder: (context, index) {
        return Padding(
          padding: const EdgeInsets.only(bottom: 20.0),
          child: BooksListViewItem(bookModel: books[index]),
        );
      },
    );
  }
}
