import 'package:flutter/material.dart';
import 'package:medijoddha/view_models/social_media/social_media_view_model.dart';
import 'package:medijoddha/views/social_media/widgets/social_media_card.dart';
import 'package:provider/provider.dart';

class SocialMediaBody extends StatefulWidget {
  const SocialMediaBody({super.key});

  @override
  State<SocialMediaBody> createState() => _SocialMediaBodyState();
}

class _SocialMediaBodyState extends State<SocialMediaBody> {

  SocialMediaViewModel? socialMediaViewModel;

  @override
  void didChangeDependencies() {
    socialMediaViewModel = Provider.of<SocialMediaViewModel>(context, listen: false);
    super.didChangeDependencies();
  }

  @override
  void dispose() {
    socialMediaViewModel!.clear();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Expanded(
      child: Consumer<SocialMediaViewModel>(
        builder: (context, socialMediaViewModel, child) {
          return ListView.builder(
            shrinkWrap: true,
            itemCount: socialMediaViewModel.socialMedia.first.socials!.length,
            padding: EdgeInsets.zero,
            itemBuilder: (context, index) {
              return SocialMediaCard(
                imageUrl: socialMediaViewModel.socialMedia.first.socials![index].image ?? '', 
                title: socialMediaViewModel.socialMedia.first.socials![index].title ?? '', 
              );
            },
          );
        },
      ),
    );
  }
}