import 'package:flutter/material.dart';
import 'package:isalmi_project/core/Appassets.dart';
import 'package:isalmi_project/core/textstyle.dart';

class Sebha extends StatefulWidget {
  int count = 0;
  int index = 0;
  double angle=0;
  static String routeName = "Sebha";
   Sebha({super.key});

  @override
  State<Sebha> createState() => _SebhaState();
}

class _SebhaState extends State<Sebha> {
  @override
  Widget build(BuildContext context) {
    Size size = MediaQuery.of(context).size;
    return Scaffold(
      body: Stack(
        children: [
          SizedBox(
            height: double.infinity,
            child: Image.asset(AppAssets.sebha, fit: BoxFit.cover),
          ),
          Container(
            decoration: BoxDecoration(
              gradient: LinearGradient(
                begin: Alignment.topCenter,
                end: Alignment.bottomCenter,
                colors: [Color(0x70202020), Color(0xff202020)],
              ),
            ),
          ),
          buildsebha(size),
        ],
      ),
    );
  }

  Widget buildsebha(Size size) {
   final List<String> zekr = ["سبحان الله", "الحمد لله", "الله اكبر"];
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 26, vertical: 30),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          SizedBox(
            height: size.height * 0.20,
            child: Image.asset(AppAssets.islamiImage),
          ),
          Text(
            "سَبِّحِ اسْمَ رَبِّكَ الأعلى",
            style: TexttStyle.white36700,
            textAlign: TextAlign.center,
          ),
          SizedBox(height: 16,),
          SizedBox(
            height: size.height*0.09,
            child: Image.asset(AppAssets.SebhaHeader),
          ),
          Expanded(
            child: Stack(
              children: [
                Transform.rotate(
                  angle: widget.angle/2,
                  child: Image.asset(AppAssets.SebhaBody),
                ),
                InkWell(
                  onTap: () {
                    widget.angle++;
                    widget.count++;
                    if (widget.count == 33) {
                      widget.count = 0;
                      if (widget.index != 2) {
                        widget.index++;
                      } else {
                        widget.index = 0;
                      }
                    }
                    setState(() {});
                  },
                  child: SizedBox(
                    height: size.height * 0.40,
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.stretch,
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        Text(
                          zekr[widget.index],
                          style: TexttStyle.white36700,
                          textAlign: TextAlign.center,
                        ),
                        Text(
                          "${widget.count}",
                          style: TexttStyle.white36700,
                          textAlign: TextAlign.center,
                        ),
                      ],
                    ),
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}

