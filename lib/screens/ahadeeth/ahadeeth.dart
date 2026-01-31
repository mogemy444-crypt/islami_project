import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:isalmi_project/core/Appcolors.dart';

class Ahadeeth extends StatefulWidget {
  static String RouteName="Ahadeeth";
  const Ahadeeth({super.key});

  @override
  State<Ahadeeth> createState() => _AhadeethState();
}

class _AhadeethState extends State<Ahadeeth> {
  late String title="";
  late String content="";
  @override
  void initState() {
    super.initState(
    );
    loadfile();
  }
  @override
  Widget build(BuildContext context) {
    return Container(
        color: AppColor.gray,
        child: Padding(
          padding: const EdgeInsets.all(30),
          child: Column(
            children: [
              Text(title,style: TextStyle(fontSize: 16,fontWeight:FontWeight.w700,color: Colors.white)),
              SizedBox(height: 18,),
              Text(content,style: TextStyle(fontSize: 16,fontWeight:FontWeight.w700,color: Colors.white),)
            ],
          ),
        ),
      );

  }

  void loadfile()async{
    String  hadeeth= await rootBundle.loadString("assets/files/h1.txt");
    List<String> hadeethlines= hadeeth.split("\n");
    title = hadeethlines[0];
    hadeethlines.removeAt(0);
    content=hadeethlines.join();
    setState(() {

    });
  }
}
