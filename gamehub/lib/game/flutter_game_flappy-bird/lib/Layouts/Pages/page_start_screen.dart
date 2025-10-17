// ignore_for_file: prefer_const_constructors, prefer_const_literals_to_create_immutables, prefer_const_constructors_in_immutables
import 'package:flutter_game_flappy_bird/Layouts/Widgets/widget_bird.dart';
import 'package:flutter_game_flappy_bird/Resources/strings.dart';
import 'package:flutter_game_flappy_bird/clickable_widget.dart';
import 'package:flutter/material.dart';
import 'package:hive/hive.dart';
import '../../Global/constant.dart';
import '../../Global/functions.dart';

class StartScreen extends StatefulWidget {
  const StartScreen({Key? key}) : super(key: key);
  @override
  State<StartScreen> createState() => _StartScreenState();
}

class _StartScreenState extends State<StartScreen> {
  Box? myBox;

  @override
  void initState() {
    super.initState();
    _initializeBox();
  }

  void _initializeBox() async {
    try {
      myBox = Hive.box('user');
      // 确保 Hive 初始化完成后再调用 init()
      await Future.delayed(Duration(milliseconds: 100));
      init();
    } catch (e) {
      // 如果 box 还没打开，等待一下再试
      await Future.delayed(Duration(milliseconds: 200));
      if (mounted) {
        try {
          myBox = Hive.box('user');
          init();
        } catch (e2) {
          print('Failed to initialize Hive box: $e2');
        }
      }
    }
  }

  @override
  Widget build(BuildContext context) {
    Size size = MediaQuery.of(context).size;
    return Scaffold(
      body: Container(
        width: size.width,
        height: size.height,
        decoration: background(Str.image),
        child: SafeArea(
          child: Stack(
            children: [
              Column(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  const SizedBox(
                    height: 71,
                  ),
                  Text(
                    "FlappyBird",
                    style: TextStyle(
                        fontSize: 36,
                        fontFamily: "Trim",
                        color: Colors.white,
                        fontWeight: FontWeight.w700),
                  ),
                  Bird(yAxis, birdWidth, birdHeight),
                  _buttons(context),
                  const SizedBox(height: 52)
                ],
              ),
            ],
          ),
        ),
      ),
    );
  }
}

// three buttons
Row _buttons(BuildContext context) {
  //   Button(buttonType: "text",height: 60,width: 278,icon: Icon(Icons.play_arrow_rounded,size: 60,color: Colors.green,),page: Str.gamePage,),
  // Row(
  //   mainAxisAlignment: MainAxisAlignment.spaceEvenly,
  //   children: [
  //     Button(buttonType: "icon",height: 60,width: 110,icon: Icon(Icons.settings,size: 40,color: Colors.grey.shade900,),page: Str.settings,),
  //     // Button(buttonType: "icon",height: 60,width: 110,icon: Icon(Icons.star,size: 40,color: Colors.deepOrange,),page: Str.rateUs,),
  //   ],

  return Row(
    mainAxisAlignment: MainAxisAlignment.center,
    children: [
      GestureDetector(
        onTap: () => navigate(context, Str.settings),
        child: Container(
          width: 52,
          height: 52,
          alignment: Alignment.center,
          decoration: BoxDecoration(
              color: Colors.white.withOpacity(.95),
              borderRadius: BorderRadius.all(Radius.circular(8))),
          child: Image.asset(
            "assets/pics/setting.webp",
            width: 24,
            height: 24,
            package: 'flutter_game_flappy_bird',
          ),
        ),
      ),
      const SizedBox(width: 12),
      GestureDetector(
        onTap: () => navigate(context, Str.gamePage),
        child: Container(
          height: 52,
          padding: const EdgeInsets.symmetric(horizontal: 100),
          alignment: Alignment.center,
          decoration: BoxDecoration(
              color: Colors.white.withOpacity(.95),
              borderRadius: BorderRadius.all(Radius.circular(8))),
          child: Text(
            "Play",
            style: TextStyle(
                color: Color(0xff00BF60),
                fontSize: 20,
                fontWeight: FontWeight.w700),
          ),
        ),
      )
    ],
  );
}

// void showOoPsDialog(BuildContext context) {
//   showDialog(
//     context: context,
//     builder: (context) {
//       return Container(
//         width: 280,
//         height: 237,
//         decoration: BoxDecoration(
//             color: Colors.white.withOpacity(.95),
//             borderRadius: BorderRadius.all(Radius.circular(8))),
//         child: Column(
//           children: [
//             Container(
//               padding: EdgeInsets.all(20),
//               child: Column(
//                 children: [
//                   Text(
//                     "Oops...",
//                     style: TextStyle(
//                         color: Colors.black.withOpacity(.95),
//                         fontSize: 16,
//                         fontWeight: FontWeight.w600),
//                   ),
//                   const SizedBox(height: 8),
//                   Image.asset(
//                     "assets/pics/setting.webp",
//                     package: 'flappy_bird',
//                     width: 174,
//                     height: 120,
//                     matchTextDirection: true,
//                   ),
//                 ],
//               ),
//             ),
//             Divider(
//                 indent: 0,
//                 endIndent: 0,
//                 height: 1,
//                 color: Colors.black.withOpacity(0.03)),
//             Row(
//               children: [
//                 Expanded(
//                     child: Text(
//                   "Exit",
//                   textAlign: TextAlign.center,
//                   style: TextStyle(fontSize: 16, fontWeight: FontWeight.w400),
//                 )),
//                 Divider(height: 48, color: Colors.black.withOpacity(0.03)),
//                 Expanded(
//                     child: Text(
//                   "Try again",
//                   textAlign: TextAlign.center,
//                   style: TextStyle(fontSize: 16, fontWeight: FontWeight.w600),
//                 )),
//               ],
//             ),
//           ],
//         ),
//       );
//     },
//   );
// }

// class AboutUs extends StatelessWidget {
//   final Size size;
//   AboutUs({required this.size,Key? key}) : super(key: key);

//   @override
//   Widget build(BuildContext context) {
//     return  Container(
//       margin: EdgeInsets.only(top: size.height * 0.2),
//       child: GestureDetector(onTap: (){
//         showDialog(context: context, builder: (context) {
//           return dialog(context);
//         },);
//       },child: myText("About Us",Colors.white,20)),
//     );
//   }
// }
