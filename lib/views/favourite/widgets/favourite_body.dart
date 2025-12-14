import 'package:flutter/material.dart';
import 'package:medijoddha/data/status/ui_status.dart';
import 'package:medijoddha/resources/responsive/screen.dart';
import 'package:medijoddha/reusable/exam/live/exam_details_card.dart';
import 'package:medijoddha/reusable/text/custom_text.dart';
import 'package:medijoddha/view_models/favourite/favourite_view_model.dart';
import 'package:medijoddha/views/favourite/widgets/favourite_loading.dart';
import 'package:provider/provider.dart';

class FavouriteBody extends StatelessWidget {
  const FavouriteBody({super.key});

  @override
  Widget build(BuildContext context) {
    double width = Screen.screenWidth(context);
    return Expanded(
      child: Consumer<FavouriteViewModel>(
        builder: (context, favouriteViewModel, child) {
          return favouriteViewModel.uiStatus == UiStatus.success && favouriteViewModel.favourites.first.favorites!.isNotEmpty ?
          ListView.builder(
            shrinkWrap: true,
            padding: EdgeInsets.zero,
            itemCount: favouriteViewModel.favourites.first.favorites!.length,
            itemBuilder: (context, index) {
              var favourites = favouriteViewModel.favourites.first.favorites![index];
              return ExamDetailsCard(
                id: favourites.questionId!, 
                subjectId: favourites.subjectId!, 
                date: favourites.createdAt.toString(), 
                question: 'ass', 
                questionImage: '', 
                options: const ['Option A', 'Option B', 'Option C', 'Option D'], 
                optionImages: const ['', '', '', ''], 
                description: '', 
                correctAnswer: 'A', 
                descriptionImage: '',
              );
            },
          ): favouriteViewModel.uiStatus == UiStatus.success && favouriteViewModel.favourites.first.favorites!.isEmpty ?
          Center(
            child: Padding(
              padding: EdgeInsets.symmetric(horizontal: width * 0.05),
              child: const CustomText(text: 'Opps!\nYou have not added any questions\ninto your favourite', color: Colors.red, fontSize: 16, fontWeight: FontWeight.w600, textAlign: TextAlign.center),
            ),
          ) : favouriteViewModel.uiStatus == UiStatus.loading ?
          const FavouriteLoading() :
          const SizedBox();
        },
      ),
    );
  }
}