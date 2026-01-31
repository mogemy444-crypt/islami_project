import 'package:flutter/material.dart';
import 'package:isalmi_project/core/Appcolors.dart';
import 'package:isalmi_project/screens/screenIntro/models.dart';
import 'package:isalmi_project/screens/sebha/sebha.dart';

import '../../core/textstyle.dart';
int index=0;
class Items extends StatefulWidget {
   Items({super.key});

  @override
  State<Items> createState() => _ItemsState();
}

class _ItemsState extends State<Items> {
  @override
  Widget build(BuildContext context) {
    Models models=list[index];
    return Expanded(
      child: Padding(
        padding: const EdgeInsets.only(left: 16,right: 16,top: 50),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            Image.asset(models.pathImage,fit: BoxFit.cover,),
            Text(models.text1,style:TexttStyle.gold24700,),
            Text(models.text2,style:TexttStyle.gold20700,textAlign: TextAlign.center,),
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [

                  index>0?TextButton(
                    onPressed: () {
                      setState(() {
                        index--;
                      });
                    },
                    child: Text("Back", style: TexttStyle.gold16700),
                  )
                  : SizedBox(width: MediaQuery.of(context).size.width*0.16,),
                Row(
                  spacing: 10,
                  children: [
                    index==0?isgold():Icon(Icons.circle,color: AppColor.gray,size: 10,),
                    index==1?isgold():Icon(Icons.circle,color: AppColor.gray,size: 10,),
                    index==2?isgold():Icon(Icons.circle,color: AppColor.gray,size: 10,),
                    index==3?isgold():Icon(Icons.circle,color: AppColor.gray,size: 10,),
                    index==4?isgold():Icon(Icons.circle,color: AppColor.gray,size: 10,),
                  ],
                ),
                TextButton(
                  onPressed: () {
                    setState(() {
                      if (index < 4) {
                        index++;
                      } else {
                        Navigator.pushReplacementNamed(context, Sebha.routeName);
                      }
                    });
                  },
                  child: index == 4
                      ? Text("Finish", style: TexttStyle.gold16700)
                      : Text("Next", style: TexttStyle.gold16700),
                ),
              ],
            )
          ],
        ),
      ),
    );
  }
}

Widget isgold()=>Container(
  height: 7,
  width: 18,
  decoration: BoxDecoration(
      color: AppColor.gold,
      borderRadius: BorderRadius.circular(27
      )
  ),
);