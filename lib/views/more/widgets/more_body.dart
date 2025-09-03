import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:medijoddha/resources/data/more_data.dart';
import 'package:medijoddha/views/more/widgets/more_card.dart';

class MoreBody extends StatelessWidget {
  const MoreBody({super.key});

  @override
  Widget build(BuildContext context) {
    return Expanded(
      child: ListView.builder(
        shrinkWrap: true,
        itemCount: MoreData.moreData.length,
        padding: EdgeInsets.zero,
        itemBuilder: (context, index) {
          return MoreCard(
            index: index, 
            imageUrl:MoreData.moreData.keys.elementAt(index), 
            title: MoreData.moreData.values.elementAt(index),
            isNetworkImage: false,
          );
        },
      ),
    );
  }
}