import 'package:flutter/material.dart';
import 'package:flutter_game_hangman/clickable_widget.dart';
import 'package:flutter_game_hangman/components/action_button.dart';
import 'package:flutter_game_hangman/utilities/constants.dart';
import 'package:flutter_game_hangman/utilities/hangman_words.dart';

import 'game_screen.dart';
import 'loading_screen.dart';

class HomeScreen extends StatefulWidget {
  final HangmanWords hangmanWords = HangmanWords();

  HomeScreen({super.key});

  @override
  HomeScreenState createState() => HomeScreenState();
}

class HomeScreenState extends State<HomeScreen> {
  @override
  Widget build(BuildContext context) {
    double height = MediaQuery.of(context).size.height;
    widget.hangmanWords.readWords();
    return Scaffold(
      body: SafeArea(
          child: Stack(
        children: [
          Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: <Widget>[
              Center(
                child: Container(
                  margin: const EdgeInsets.only(bottom: 32.0),
                  child: const Text(
                    'HANGMAN',
                    style: TextStyle(
                      color: Colors.white,
                      fontSize: 36,
                      fontFamily: 'Trim',
                      fontWeight: FontWeight.w700,
                      height: 1.17,
                    ),
                  ),
                ),
              ),
              Center(
                child: Image.asset(
                  'images/gallow.png',
                  width: 288,
                  height: 288,
                  package: 'flutter_game_hangman',
                ),
              ),
              const SizedBox(
                height: 86.0,
              ),
              Center(
                child: IntrinsicWidth(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.stretch,
                    children: <Widget>[
                      ActionButton(
                        buttonTitle: 'Start',
                        bgRes: 'images/ludo_btn_blue.webp',
                        onPress: () {
                          gameNavKey.currentState?.push(
                            MaterialPageRoute(
                              builder: (context) => GameScreen(
                                hangmanObject: widget.hangmanWords,
                              ),
                            ),
                          );
                          // Navigator.push(
                          //   context,
                          //   MaterialPageRoute(
                          //     builder: (context) => GameScreen(
                          //       hangmanObject: widget.hangmanWords,
                          //     ),
                          //   ),
                          // );
                        },
                      ),
                      const SizedBox(
                        height: 20.0,
                      ),
                      ActionButton(
                        buttonTitle: 'High Scores',
                        bgRes: 'images/ludo_btn_red.webp',
                        onPress: () {
                          gameNavKey.currentState?.push(
                            MaterialPageRoute(
                              builder: (context) => const LoadingScreen(),
                            ),
                          );
                          // Navigator.push(
                          //   context,
                          //   MaterialPageRoute(
                          //     builder: (context) => const LoadingScreen(),
                          //   ),
                          // );
                        },
                      ),
                    ],
                  ),
                ),
              ),
            ],
          ),
          Positioned(
            top: 28,
            right: 20,
            child: ClickableWidget(
              onTap: () {
                Navigator.of(context, rootNavigator: true).pop();
              },
              child: Padding(
                padding: const EdgeInsets.all(10),
                child: Image.asset(
                  'assets/images/game_op_close_ic.webp',
                  width: 30,
                  height: 30,
                ),
              ),
            ),
          ),
        ],
      )),
    );
  }
}
