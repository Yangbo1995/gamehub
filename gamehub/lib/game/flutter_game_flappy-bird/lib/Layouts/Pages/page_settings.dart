// ignore_for_file: prefer_const_constructors, sized_box_for_whitespace
// ignore_for_file: prefer_const_literals_to_create_immutables, avoid_unnecessary_containers
import 'package:flutter_game_flappy_bird/Global/constant.dart';
import 'package:flutter_game_flappy_bird/Layouts/Pages/page_start_screen.dart';
import 'package:flutter_game_flappy_bird/Layouts/Widgets/widget_bird_settings.dart';
import 'package:flutter_game_flappy_bird/Layouts/Widgets/widget_difficulty_settings.dart';
import 'package:flutter_game_flappy_bird/Layouts/Widgets/widget_music_settings.dart';
import 'package:flutter_game_flappy_bird/Layouts/Widgets/widget_themes_settings.dart';
import 'package:flutter_game_flappy_bird/Resources/strings.dart';
import 'package:flutter_game_flappy_bird/clickable_widget.dart';
import 'package:flutter/material.dart';
import '../../Global/functions.dart';

class Settings extends StatefulWidget {
  const Settings({Key? key}) : super(key: key);

  @override
  State<Settings> createState() => _SettingsState();
}

class _SettingsState extends State<Settings> {
  @override
  Widget build(BuildContext context) {
    // Size size = MediaQuery.of(context).size;
    return Scaffold(
      body: Stack(
        children: [
          Container(
            // width: size.width,
            // height: size.height,
            decoration: background(Str.image),
            child: Column(
              children: [
                SafeArea(
                  child: Container(
                    margin: EdgeInsets.only(top: 10, left: 8, bottom: 10),
                    alignment: AlignmentDirectional.bottomStart,
                    child: Container(
                      width: 50,
                      height: 50,
                      child: IconButton(
                          onPressed: () {
                            Navigator.pop(context);
                          },
                          icon: Icon(
                            Icons.arrow_back,
                            size: 50,
                            color: Colors.white,
                          )),
                    ),
                  ),
                ),
                Container(
                  // width: size.width * 0.8,
                  // height: size.height * 0.8,

                  margin: EdgeInsets.symmetric(horizontal: 10),
                  padding: EdgeInsets.all(10),
                  decoration: frame(),
                  child: Column(
                    children: [
                      myText("Setting", Colors.pinkAccent, 35),
                      BirdSettings(),
                      ThemesSettings(),
                      MusicSettings(),
                      DifficultySettings(),
                      ElevatedButton(
                          style: ElevatedButton.styleFrom(
                            backgroundColor: Colors.cyan.shade300,
                          ),
                          onPressed: () {
                            // Navigator.push(context, MaterialPageRoute(builder: (context) => StartScreen(),),);
                            final nav = gameNavKey.currentState!;
                            nav.popUntil((r) => r.isFirst);
                            nav.pushReplacementNamed(Str.home);
                          },
                          child: myText("Apply", Colors.white, 35)),
                    ],
                  ),
                ),
              ],
            ),
          ),
          Positioned(
            top: MediaQuery.of(context).padding.top + 28,
            right: 20,
            child: ClickableWidget(
              onTap: () {
                Navigator.of(context, rootNavigator: true).pop();
              },
              child: Padding(
                padding: EdgeInsets.all(10),
                child: Image.asset(
                  'assets/pics/game_op_close_ic.webp',
                  width: 30,
                  height: 30,
                  package: 'flutter_game_flappy_bird',
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }
}
