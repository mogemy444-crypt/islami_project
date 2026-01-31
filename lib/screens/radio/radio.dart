import 'package:flutter/material.dart';
import 'package:isalmi_project/core/Appassets.dart';
import 'package:isalmi_project/core/Appcolors.dart';

class RadioScreen extends StatelessWidget {
  static String routeName="Radio";
  const RadioScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return DefaultTabController(
        length: 2,
        child: Container(
          decoration: BoxDecoration(
            image: DecorationImage(image: AssetImage(AppAssets.radioBackground),fit: BoxFit.cover)
          ),
          child: Scaffold(
            backgroundColor: Colors.transparent,

            body: Container(
              decoration: BoxDecoration(
                color: Color(0xb3202020),
                borderRadius: BorderRadius.circular(12)
              ),
              child: TabBar(
                tabs: [
                  Text("Radio",style: TextStyle(fontSize: 16,fontWeight: FontWeight.w700)),
                  Text("Reciters",style: TextStyle(fontSize: 16,fontWeight: FontWeight.w400)),
                ],
                dividerColor: Colors.transparent,
                indicatorColor: AppColor.gray,
                unselectedLabelColor: AppColor.white,
                labelColor: AppColor.black,
                indicator: BoxDecoration(
                  color: AppColor.gold,
                  borderRadius: BorderRadius.circular(12),
                ),

              ),
            ),
          ),
        )
    );
  }
}
