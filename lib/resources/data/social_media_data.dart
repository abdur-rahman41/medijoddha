import 'package:flutter/material.dart';
import 'package:medijoddha/resources/images/app_images.dart';

class SocialMediaData {

  static Map<String,String> data = {
    AppImages.facebook : 'Facebook',
    AppImages.telegram : 'Telegram',
    AppImages.whatsapp : 'WhatsApp',
    AppImages.youtube : 'Youtube',
  };

  static List<Color> colors = [
    const Color.fromRGBO(24, 115, 235, 1),
    const Color.fromRGBO(39, 163, 226, 1),
    const Color.fromRGBO(0, 185, 80, 1),
    const Color.fromRGBO(247, 0, 0, 1),
  ];

}