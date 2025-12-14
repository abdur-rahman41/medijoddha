import 'package:flutter/material.dart';
import 'package:medijoddha/resources/responsive/screen.dart';
import 'package:medijoddha/view_models/favourite/favourite_view_model.dart';
import 'package:medijoddha/view_models/favourite/toggle_favourite_view_model.dart';
import 'package:provider/provider.dart';

class FavouriteIcon extends StatelessWidget {
  final int subjectId;
  final int questionId;
  const FavouriteIcon({super.key, required this.subjectId, required this.questionId});

  @override
  Widget build(BuildContext context) {
    double width = Screen.screenWidth(context);
    double scaleFactor = width/Screen.designWidth;
    final toggleFavouriteViewModel = Provider.of<ToggleFavouriteViewModel>(context,listen: false);
    return Consumer<FavouriteViewModel>(
      builder: (context, favouriteViewModel, child) {
        return GestureDetector(
          onTap: () {
            toggleFavouriteViewModel.toogleFavouriteOnPressed(context, subjectId, questionId);
          },
          child: favouriteViewModel.favouritesMap.containsKey(questionId) ?
          Icon(Icons.favorite, color: Colors.pink, size: scaleFactor * 25) : Icon(Icons.favorite_border, color: Colors.pink, size: scaleFactor * 25),
        );
      },
    );
  }
}