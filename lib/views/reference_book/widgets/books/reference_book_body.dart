import 'package:flutter/material.dart';
import 'package:medijoddha/data/status/ui_status.dart';
import 'package:medijoddha/resources/responsive/screen.dart';
import 'package:medijoddha/reusable/text/custom_text.dart';
import 'package:medijoddha/view_models/reference_book/reference_book_view_model.dart';
import 'package:medijoddha/views/reference_book/widgets/books/book_card.dart';
import 'package:medijoddha/views/reference_book/widgets/books/book_loading.dart';
import 'package:provider/provider.dart';

class ReferenceBookBody extends StatelessWidget {
  const ReferenceBookBody({super.key});

  @override
  Widget build(BuildContext context) {
    double width = Screen.screenWidth(context);
    return Expanded(
      child: Consumer<ReferenceBookViewModel>(
        builder: (context, referenceBookViewModel, child) {
          return referenceBookViewModel.uiStatus == UiStatus.success && referenceBookViewModel.referenceBook.isNotEmpty && referenceBookViewModel.referenceBook.first.books!.isNotEmpty ?
          ListView.builder(
            shrinkWrap: true,
            padding: EdgeInsets.zero,
            itemCount: referenceBookViewModel.referenceBook.first.books!.length,
            itemBuilder: (context, index) {
              return BookCard(
                index: index,
                bookId: referenceBookViewModel.referenceBook.first.books![index].id!,
                bookName: referenceBookViewModel.referenceBook.first.books![index].name.toString(), 
                bookImage: referenceBookViewModel.referenceBook.first.books![index].image ?? '',
              );
            },
          ): referenceBookViewModel.uiStatus == UiStatus.success && (referenceBookViewModel.referenceBook.isEmpty || referenceBookViewModel.referenceBook.first.books!.isEmpty) ?
          Center(
            child: Padding(
              padding: EdgeInsetsGeometry.symmetric(horizontal: width * 0.05),
              child: const CustomText(text: 'No Reference Book Found', color: Colors.red, fontSize: 14, fontWeight: FontWeight.w600),
            ),
          ): const BookLoading();
        },
      ),
    );
  }
}