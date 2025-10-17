import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_game_hangman/screens/game_screen.dart';
import 'package:flutter_game_hangman/screens/home_screen.dart';
import 'package:flutter_game_hangman/screens/score_screen.dart';
import 'package:flutter_game_hangman/utilities/constants.dart';
import 'package:flutter_game_hangman/utilities/hangman_words.dart';

// void main() {
//   runApp(const HangManGameWidget());
// }

class HangManGameWidget extends StatefulWidget {
  const HangManGameWidget({super.key});

  @override
  State<HangManGameWidget> createState() => _HangManGameWidgetState();
}

class _HangManGameWidgetState extends State<HangManGameWidget> {
  @override
  void initState() {
    super.initState();
    WidgetsBinding.instance.addPostFrameCallback((_) {
      SystemChrome.setPreferredOrientations([
        DeviceOrientation.portraitUp,
        DeviceOrientation.portraitDown,
      ]);
    });
  }

  @override
  void dispose() {
    SystemChrome.setPreferredOrientations(DeviceOrientation.values); // 恢复
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      navigatorKey: gameNavKey,
      theme: ThemeData.dark().copyWith(
        iconTheme: const IconThemeData(color: Colors.white),
        iconButtonTheme: const IconButtonThemeData(
          style: ButtonStyle(
            foregroundColor: WidgetStatePropertyAll(Colors.white),
          ),
        ),
        tooltipTheme: TooltipThemeData(
          decoration: BoxDecoration(
            color: kTooltipColor,
            borderRadius: BorderRadius.circular(5.0),
          ),
          textStyle: const TextStyle(
            fontWeight: FontWeight.w900,
            fontSize: 20.0,
            letterSpacing: 1.0,
            color: Colors.white,
          ),
        ),
        scaffoldBackgroundColor: const Color(0xFF421b9b),
        textTheme: ThemeData.dark().textTheme.apply(fontFamily: 'PatrickHand'),
      ),
      initialRoute: 'hang_man_homePage',
      debugShowCheckedModeBanner: false,
      routes: {
        'hang_man_homePage': (context) => HomeScreen(),
        'hang_man_scorePage': (context) => const ScoreScreen(),
      },
    );
  }
}
