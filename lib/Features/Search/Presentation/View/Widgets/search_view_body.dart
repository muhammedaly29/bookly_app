import 'package:bookly_app/Core/Utils/styles.dart';
import 'package:bookly_app/Features/Home/Data/Models/book_model/book_model.dart';
import 'package:bookly_app/Features/Search/Presentation/View/Widgets/custom_search_text_field.dart';
import 'package:bookly_app/Features/Search/Presentation/View/Widgets/search_result_list_view.dart';
import 'package:bookly_app/Features/Search/Repo/search_repo.dart';
import 'package:flutter/material.dart';

class SearchViewBody extends StatefulWidget {
  const SearchViewBody({super.key});

  @override
  _SearchViewBodyState createState() => _SearchViewBodyState();
}

class _SearchViewBodyState extends State<SearchViewBody> {
  List<BookModel> searchResults = [];
  final SearchRepository searchRepo = SearchRepository();

  void searchBooks(String query) async {
    if (query.isNotEmpty) {
      List<BookModel> results = await searchRepo.fetchBooks(query);
      setState(
        () {
          searchResults = results;
        },
      );
    } else {
      setState(
        () {
          searchResults = [];
        },
      );
    }
  }

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 30.0),
      child: Column(
        children: [
          const SizedBox(height: 20),
          CustomTextfield(
            onChanged: searchBooks,
          ),
          const SizedBox(height: 20),
          const Align(
            alignment: Alignment.centerLeft,
            child: Text('Search Result', style: Styles.textStyle18),
          ),
          const SizedBox(height: 20),
          Expanded(
            child: searchResults.isNotEmpty
                ? Expanded(
                    child: SearchResultListview(books: searchResults),
                  )
                : const Center(child: Text("No results found")),
          ),
        ],
      ),
    );
  }
}
