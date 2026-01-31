import 'package:flutter/material.dart';
import 'package:isalmi_project/core/Appassets.dart';
import 'package:isalmi_project/core/Appcolors.dart';

import 'items.dart';

class ScreenIntro extends StatelessWidget {
  static int index=0;
  static String RouteName="ScreenIntro";
  const ScreenIntro({super.key});

  @override
  Widget build(BuildContext context) {
    Size size = MediaQuery.of(context).size;
    return Container(
      decoration: BoxDecoration(
        color: AppColor.black
      ),
      child: Scaffold(
        backgroundColor: Colors.transparent,
        body: Column(
          children: [
            Center(
                child: Container(
                    width: size.width*0.67,
                    height: size.height*0.18,
                    child: Image.asset(AppAssets.islamiImage,fit: BoxFit.cover,))
            ),
            Items()
          ],
        ),
      ),
    );
  }
}
