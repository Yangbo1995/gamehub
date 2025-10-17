import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:hive_flutter/hive_flutter.dart';

import 'models/board_adapter.dart';

import 'game.dart';

// void main() async {
//   //Allow only portrait mode on Android & iOS
//   WidgetsFlutterBinding.ensureInitialized();
//   await SystemChrome.setPreferredOrientations(
//     [DeviceOrientation.portraitUp],
//   );
//   //Make sure Hive is initialized first and only after register the adapter.
//   await Hive.initFlutter();
//   Hive.registerAdapter(BoardAdapter());
//   runApp(const ProviderScope(
//     child: MaterialApp(
//       title: '2048',
//       home: Game(),
//     ),
//   ));
// }

final hiveAdapter = BoardAdapter();
Future<bool> ensureInitHive() async {
  try {
    if (Hive.isAdapterRegistered(hiveAdapter.typeId)) {
      return true;
    }
    Hive.registerAdapter(hiveAdapter);
    return true; // 主工程已初始化时，这里就能成功
  } on HiveError {
    // 如果 Hive 没有初始化，等待一下再试
    await Future.delayed(Duration(milliseconds: 100));
    try {
      await Hive.initFlutter();
      Hive.registerAdapter(hiveAdapter);
      return true;
    } catch (e) {
      print('Failed to initialize Hive: $e');
      return false;
    }
  }
}

class Game2048Widget extends StatefulWidget {
  const Game2048Widget({super.key});

  @override
  State<Game2048Widget> createState() => _Game2048WidgetState();
}

class _Game2048WidgetState extends State<Game2048Widget> {
  @override
  void initState() {
    super.initState();
    WidgetsBinding.instance.addPostFrameCallback((_) {
      SystemChrome.setPreferredOrientations(
        [DeviceOrientation.portraitUp],
      );
    });
  }

  @override
  void dispose() {
    SystemChrome.setPreferredOrientations(DeviceOrientation.values); // 恢复
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return const ProviderScope(child: Game());
  }
}
