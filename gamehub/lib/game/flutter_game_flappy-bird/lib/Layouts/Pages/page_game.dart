// ignore_for_file: prefer_const_constructors, prefer_const_constructors_in_immutables, avoid_unnecessary_containers, avoid_print
import 'dart:async';
import 'package:flutter_game_flappy_bird/Layouts/Pages/page_start_screen.dart';
import 'package:flutter_game_flappy_bird/Layouts/Widgets/widget_bird.dart';
import 'package:flutter_game_flappy_bird/Layouts/Widgets/widget_barrier.dart';
import 'package:flutter_game_flappy_bird/Layouts/Widgets/widget_cover.dart';
import 'package:flutter_game_flappy_bird/clickable_widget.dart';
import 'package:flutter/material.dart';
import 'package:lottie/lottie.dart';
import '../../Database/database.dart';
import '../../Global/constant.dart';
import '../../Global/functions.dart';
import '../../Resources/strings.dart';

class GamePage extends StatefulWidget {
  GamePage({Key? key}) : super(key: key);
  @override
  State<GamePage> createState() => _GamePageState();
}

class _GamePageState extends State<GamePage> {
  Timer? _timer;
  Timer? _scoreTimer;

  bool _isClickedExite = false;

  @override
  void initState() {
    super.initState();
  }

  @override
  void dispose() {
    _timer?.cancel();
    _scoreTimer?.cancel();
    _resetGameData();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: gameHasStarted ? jump : startGame,
      child: Scaffold(
        body: Stack(
          children: [
            Column(children: [
              Expanded(
                flex: 3,
                child: Container(
                  decoration: background(Str.image),
                  child: Stack(
                    children: [
                      Bird(yAxis, birdWidth, birdHeight),
                      // Tap to play text
                      Container(
                        alignment: Alignment(0, -0.3),
                        child: myText(gameHasStarted ? '' : 'TAP TO START',
                            Colors.white, 25),
                      ),
                      Barrier(
                          barrierHeight[0][0], barrierWidth, barrierX[0], true),
                      Barrier(barrierHeight[0][1], barrierWidth, barrierX[0],
                          false),
                      Barrier(
                          barrierHeight[1][0], barrierWidth, barrierX[1], true),
                      Barrier(barrierHeight[1][1], barrierWidth, barrierX[1],
                          false),
                      Positioned(
                        bottom: 1 + MediaQuery.of(context).padding.bottom,
                        right: 1,
                        left: 1,
                        child: Container(
                          child: Row(
                            mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                            children: [
                              Text(
                                "Score : $score",
                                style: TextStyle(
                                    color: Colors.white,
                                    fontSize: 30,
                                    fontFamily: "Magic4"),
                              ), // Best TEXT
                              Text("Best : $topScore",
                                  style: TextStyle(
                                      color: Colors.white,
                                      fontSize: 30,
                                      fontFamily: "Magic4")),
                            ],
                          ),
                        ),
                      ),
                    ],
                  ),
                ),
              ),
              // Expanded(
              //   flex: 1,
              //   child: Cover(),
              // ),
            ]),
            Positioned(
              top: MediaQuery.of(context).padding.top + 28,
              right: 20,
              child: ClickableWidget(
                onTap: () async {
                  _isClickedExite = true;
                  Navigator.of(context, rootNavigator: true).pop();
                },
                child: Padding(
                  padding: EdgeInsets.all(10),
                  child: Image.asset(
                    'packages/flutter_game_flappy_bird/assets/pics/game_op_close_ic.webp',
                    width: 30,
                    height: 30,
                  ),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }

  // Jump Function:
  void jump() {
    if (!mounted) return;
    setState(() {
      time = 0;
      initialHeight = yAxis;
    });
  }

  //Start Game Function:
  void startGame() {
    gameHasStarted = true;
    _timer = Timer.periodic(Duration(milliseconds: 35), (timer) {
      height = gravity * time * time + velocity * time;
      if (!mounted) return;
      setState(() {
        yAxis = initialHeight - height;
      });
      /* <  Barriers Movements  > */
      setState(() {
        if (barrierX[0] < screenEnd) {
          barrierX[0] += screenStart;
        } else {
          barrierX[0] -= barrierMovement;
        }
      });
      setState(() {
        if (barrierX[1] < screenEnd) {
          barrierX[1] += screenStart;
        } else {
          barrierX[1] -= barrierMovement;
        }
      });
      if (birdIsDead()) {
        timer.cancel();
        _showDialog();
      }
      time += 0.032;
    });
    /* <  Calculate Score  > */
    _scoreTimer = Timer.periodic(Duration(seconds: 2), (timer) {
      if (birdIsDead()) {
        // Todo : save the top score in the database  <---
        write("score", topScore);
        timer.cancel();
        score = 0;
      } else {
        if (!mounted) return;
        setState(() {
          if (score == topScore) {
            topScore++;
          }
          score++;
        });
      }
    });
  }

  /// Make sure the [Bird] doesn't go out screen & hit the barrier
  bool birdIsDead() {
    // Screen
    if (yAxis > 1.26 || yAxis < -1.1) {
      return true;
    }

    /// Barrier hitBox
    for (int i = 0; i < barrierX.length; i++) {
      if (barrierX[i] <= birdWidth &&
          (barrierX[i] + (barrierWidth)) >= birdWidth &&
          (yAxis <= -1 + barrierHeight[i][0] ||
              yAxis + birdHeight >= 1 - barrierHeight[i][1])) {
        return true;
      }
    }
    return false;
  }

  void resetGame() {
    // Navigator.pop(context); // dismisses the alert dialog
    Navigator.of(context, rootNavigator: true).pop();
    if (!mounted) return;
    setState(() {
      _resetGameData();
    });
  }

  void _resetGameData() {
    yAxis = 0;
    gameHasStarted = false;
    time = 0;
    score = 0;
    initialHeight = yAxis;
    barrierX[0] = 2;
    barrierX[1] = 3.4;
  }

  // TODO: Alert Dialog with 2 options (try again, exit)
  void _showDialog() {
    if (!mounted) return;
    if (_isClickedExite) return;
    showDialog(
      context: context,
      barrierDismissible: true,
      builder: (context) {
        return AlertDialog(
          backgroundColor: Colors.white.withOpacity(.95),
          shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(8)),
          contentPadding: EdgeInsets.zero,
          content: Container(
            width: 280,
            decoration: BoxDecoration(
              color: Colors.white.withOpacity(.95),
              borderRadius: BorderRadius.all(Radius.circular(8)),
            ),
            child: Column(
              mainAxisSize: MainAxisSize.min,
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Container(
                  height: 188,
                  width: double.infinity,
                  padding: EdgeInsets.all(20),
                  child: Column(
                    mainAxisSize: MainAxisSize.min,
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      Container(
                        child: Text(
                          "Oops...",
                          style: TextStyle(
                              color: Colors.black.withOpacity(.95),
                              fontSize: 16,
                              fontWeight: FontWeight.w600,
                              fontFamily: "Figtree"),
                        ),
                      ),
                      Image.asset(
                        "assets/pics/error.webp",
                        // package: 'flappy_bird',
                        width: 174,
                        height: 120,
                        matchTextDirection: true,
                      ),
                    ],
                  ),
                ),
                Container(
                  height: 49,
                  width: double.infinity,
                  // color: Colors.amber,
                  child: Column(
                    children: [
                      Container(
                          width: double.infinity,
                          height: 0.5,
                          color: Colors.black.withOpacity(0.03)),
                      Row(
                        children: [
                          Expanded(
                              child: GestureDetector(
                            onTap: () {
                              resetGame();
                            },
                            child: Text(
                              "Exit",
                              textAlign: TextAlign.center,
                              style: TextStyle(
                                  fontSize: 16,
                                  fontWeight: FontWeight.w400,
                                  fontFamily: "Figtree"),
                            ),
                          )),
                          Container(
                              width: 0.5,
                              height: 48,
                              color: Colors.black.withOpacity(0.03)),
                          Expanded(
                              child: GestureDetector(
                            onTap: () {
                              resetGame();
                            },
                            child: Text(
                              "Try again",
                              textAlign: TextAlign.center,
                              style: TextStyle(
                                  fontFamily: "Figtree",
                                  fontSize: 16,
                                  fontWeight: FontWeight.w600),
                            ),
                          )),
                        ],
                      ),
                    ],
                  ),
                ),
              ],
            ),
          ),
        );
      },
    );
  }
}
