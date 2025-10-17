// ignore_for_file: prefer_const_constructors, unnecessary_import, unused_local_variable

import 'package:flutter_game_flappy_bird/Global/constant.dart';
import 'package:flutter_game_flappy_bird/Routes/app_routes.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:hive_flutter/hive_flutter.dart';
import 'Layouts/Pages/page_start_screen.dart';
import 'Resources/strings.dart';

void main() async {
  await Hive.initFlutter();
  var box = await Hive.openBox('user');
  runApp(const FlappyBirdGame());
}

// Future<Box> ensureUserBox() async {
//   try {
//     if (Hive.isBoxOpen('user')) return Hive.box('user');
//     return await Hive.openBox('user'); // 主工程已初始化时，这里就能成功
//   } on HiveError {
//     await Hive.initFlutter();          // 未初始化则在子游戏里初始化
//     return await Hive.openBox('user');
//   }
// }
class FlappyBirdGame extends StatefulWidget {
  const FlappyBirdGame({super.key});

  @override
  State<FlappyBirdGame> createState() => _FlappyBirdGameState();
}

class _FlappyBirdGameState extends State<FlappyBirdGame> {
  @override
  void initState() {
    super.initState();
    _initializeHive();
    WidgetsBinding.instance.addPostFrameCallback((_) {
      SystemChrome.setPreferredOrientations([
        DeviceOrientation.portraitUp,
        DeviceOrientation.portraitDown,
      ]);
    });
  }

  Future<void> _initializeHive() async {
    try {
      if (!Hive.isBoxOpen('user')) {
        await Hive.initFlutter();
        await Hive.openBox('user');
      }
    } catch (e) {
      // 如果已经初始化过，忽略错误
      print('Hive already initialized or error: $e');
    }
  }

  @override
  void dispose() {
    //停止声音
    player.stop();
    SystemChrome.setPreferredOrientations(DeviceOrientation.values); // 恢复
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      navigatorKey: gameNavKey,
      home: StartScreen(),
      debugShowCheckedModeBanner: false,
      initialRoute: Str.home,
      onGenerateRoute: AppRoute().generateRoute,
    );
  }
}
