import 'package:isalmi_project/core/Appassets.dart';

class Models{
  String pathImage;
  String text1;
  String text2;

  Models({required this.pathImage,required this.text1,required this.text2});
}

List<Models> list=[
  Models(pathImage: AppAssets.tr7eeb, text1: "", text2: "Welcome To Islmi App"),
  Models(pathImage: AppAssets.gam3, text1: "Welcome To Islami", text2: "We Are Very Excited To Have You In Our Community"),
  Models(pathImage: AppAssets.kabba, text1: "Reading the Quran", text2: "Read, and your Lord is the Most Generous"),
  Models(pathImage: AppAssets.hands, text1: "Bearish", text2: "Praise the name of your Lord, the Most High"),
  Models(pathImage: AppAssets.radio, text1: "Holy Quran Radio", text2: "You can listen to the Holy Quran Radio through the application for free and easily"),
];