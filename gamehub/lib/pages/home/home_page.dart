import 'package:flutter/material.dart';
import 'package:gamehub/game/flutter_game_2048/lib/game_2048_util.dart';
import 'package:gamehub/game/flutter_game_flappy-bird/lib/main.dart';
import 'package:gamehub/game/flutter_game_hangman/lib/hangman_widget.dart';
import 'package:gamehub/game/flutter_game_pacman/lib/homepage.dart';

import 'package:get/get.dart';

class HomePage extends GetView<HomeController> {
  const HomePage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('GameHUb'),
      ),
      body: GridView.builder(
        padding: const EdgeInsets.all(10),
        itemCount: controller.gameList.length,
        gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
          mainAxisSpacing: 10,
          crossAxisSpacing: 10,
          crossAxisCount: 3,
          childAspectRatio: 1,
        ),
        itemBuilder: (context, index) => GameItem(
          title: controller.gameList[index],
          image: 'assets/images/app_logo_icon.webp',
          onTap: () {
            if (index == 0) {
              Get.to(() => PacManHomePage());
            }
            if (index == 1) {
              Get.to(() => HangManGameWidget());
            }
            if (index == 2) {
              Get.to(() => FlappyBirdGame());
            }
            if (index == 3) {
              Get.to(() => Game2048Widget());
            }
          },
        ),
      ),
    );
  }
}

class GameItem extends StatelessWidget {
  const GameItem(
      {super.key,
      required this.title,
      required this.image,
      required this.onTap});

  final String title;
  final String image;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onTap,
      child: Column(
        children: [
          Image.asset(image, width: 100, height: 100),
          const SizedBox(height: 10),
          Text(title),
        ],
      ),
    );
  }
}

class HomeController extends GetxController {
  final List<String> gameList = [
    'Pac-Man',
    'Hangman',
    'Stupid Bird',
    '2048',
  ];

  // final List<String> gameImages = [
  //   'assets/images/tetris.png',
  //   'assets/images/pacman.png',
  //   'assets/images/hangman.png',
  // ];
}
