import 'package:flutter/material.dart';
import 'package:medijoddha/resources/data/social_media_data.dart';
import 'package:medijoddha/views/suggetion_group/widgets/suggetion_group_card.dart';

class SuggetionGroupBody extends StatelessWidget {
  const SuggetionGroupBody({super.key});

  @override
  Widget build(BuildContext context) {
    return Expanded(
      child: ListView.builder(
        shrinkWrap: true,
        itemCount: SocialMediaData.data.length,
        padding: EdgeInsets.zero,
        itemBuilder: (context, index) {
          return SuggetionGroupCard(
            imageUrl: SocialMediaData.data.keys.elementAt(index),
            title: SocialMediaData.data.values.elementAt(index),
            color: SocialMediaData.colors[index],
          );
        },
      ),
    );
  }
}