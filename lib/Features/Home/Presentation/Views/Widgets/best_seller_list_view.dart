import 'package:bookly_app/Core/Widgets/custom_error_widget.dart';
import 'package:bookly_app/Core/Widgets/custom_loading_indicator.dart';
import 'package:bookly_app/Features/Home/Presentation/Manager/newest_books_cubit/newest_books_cubit.dart';
import 'package:bookly_app/Features/Home/Presentation/Views/Widgets/books_list_view_item.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

class BestSellerListView extends StatelessWidget {
  const BestSellerListView({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocBuilder<NewestBooksCubit, NewestBooksState>(
      builder: (context, state) {
        if (state is NewestBooksSuccess) {
          return Padding(
            padding: const EdgeInsets.symmetric(horizontal: 30.0),
            child: ListView.builder(
              itemCount: state.books.length,
              shrinkWrap: true,
              physics: const NeverScrollableScrollPhysics(),
              padding: EdgeInsets.zero,
              itemBuilder: (context, index) {
                return BooksListViewItem(bookModel: state.books[index]);
              },
            ),
          );
        } else if (state is NewestBooksFailure) {
          return SizedBox(
            height: 50,
            child: Center(
                child: CustomErrorWidget(errorMessage: state.errMessage)),
          );
        } else {
          return const Center(child: CustomLoadingIndicator());
        }
      },
    );
  }
}
