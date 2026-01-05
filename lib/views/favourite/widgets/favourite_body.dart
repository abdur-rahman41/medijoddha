import 'package:flutter/material.dart';
import 'package:medijoddha/data/status/ui_status.dart';
import 'package:medijoddha/resources/color/app_color.dart';
import 'package:medijoddha/resources/responsive/screen.dart';
import 'package:medijoddha/views/exam/widgets/mode/live/exam_details_card.dart';
import 'package:medijoddha/reusable/text/custom_text.dart';
import 'package:medijoddha/view_models/favourite/favourite_view_model.dart';
import 'package:medijoddha/views/favourite/widgets/favourite_loading.dart';
import 'package:provider/provider.dart';

class FavouriteBody extends StatelessWidget {
  const FavouriteBody({super.key});

  @override
  Widget build(BuildContext context) {
    double height = Screen.screenHeight(context);
    double width = Screen.screenWidth(context);
    return Expanded(
      child: Consumer<FavouriteViewModel>(
        builder: (context, favouriteViewModel, child) {
          return favouriteViewModel.uiStatus == UiStatus.success && favouriteViewModel.favourites.first.favorites!.isNotEmpty ?
          Column(
            children: [
              Expanded(
                child: ListView.builder(
                  shrinkWrap: true,
                  padding: EdgeInsets.zero,
                  controller: favouriteViewModel.scrollController,
                  itemCount: favouriteViewModel.favourites.first.favorites!.length,
                  itemBuilder: (context, index) {
                    var favourites = favouriteViewModel.favourites.first.favorites![index];
                    return ExamDetailsCard(
                      id: favourites.questionId!, 
                      subjectId: favourites.subjectId!,
                      date: DateTime.now().toString(), 
                      question: favourites.question!.question ?? '', 
                      questionImage: favourites.question!.questionImage ?? '', 
                      options: [favourites.question!.option1 ?? '', favourites.question!.option2 ?? '', favourites.question!.option3 ?? '', favourites.question!.option4 ?? '', favourites.question!.option5 ?? ''], 
                      optionImages: [favourites.question!.option1Image ?? '', favourites.question!.option2Image ?? '', favourites.question!.option3Image ?? '', favourites.question!.option4Image ?? '', favourites.question!.option5Image ?? ''], 
                      description: favourites.question!.des ?? '', 
                      correctAnswer: favourites.question!.answer ?? '',
                      descriptionImage: favourites.question!.desImage ?? '',
                    );
                  },
                ),
              ),
              favouriteViewModel.moreStatus == UiStatus.loading ?
              Column(
                children: [
                  SizedBox(height: height * 0.005),
                  SizedBox(
                    height: width * 0.07,
                    width: width * 0.07,
                    child: CircularProgressIndicator(color: AppColor.primaryColor),
                  ),
                ],
              ) : const SizedBox(),
            ],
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