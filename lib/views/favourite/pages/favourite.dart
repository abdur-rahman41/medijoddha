import 'package:flutter/material.dart';
import 'package:medijoddha/data/status/ui_status.dart';
import 'package:medijoddha/reusable/widgets/custom_top.dart';
import 'package:medijoddha/view_models/favourite/favourite_view_model.dart';
import 'package:medijoddha/views/favourite/widgets/favourite_body.dart';
import 'package:provider/provider.dart';

class Favourite extends StatefulWidget {
  const Favourite({super.key});

  @override
  State<Favourite> createState() => _FavouriteState();
}

class _FavouriteState extends State<Favourite> {

  FavouriteViewModel? favouriteViewModel;

  @override
  void didChangeDependencies() {
    favouriteViewModel = Provider.of<FavouriteViewModel>(context,listen: false);
    super.didChangeDependencies();
  }

  @override
  void initState() {
    WidgetsBinding.instance.addPostFrameCallback((_) {
      favouriteViewModel!.setUserId(context);
      if(favouriteViewModel!.uiStatus != UiStatus.success){
        favouriteViewModel!.fetchFavourites();
      }
      favouriteViewModel!.scrollController.addListener(favouriteViewModel!.onMaxScroll);
    });
    super.initState();
  }
  
  @override
  Widget build(BuildContext context) {
    return const Scaffold(
      body: Column(
        children: [
          CustomTop(title: 'Favourites'),
          FavouriteBody(),
        ],
      ),
    );
  }
}