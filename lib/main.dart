import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'providers/album_provider.dart';
import 'vues/home.dart';

void main() {
  runApp(
    MultiProvider(
      providers: [
        ChangeNotifierProvider(create: (_) => AlbumProvider()),
      ],
      child: const MyApp(),
    ),
  );
}

class MyApp extends StatelessWidget {
  const MyApp({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Titan Tunes',
      theme: ThemeData.dark(),
      home: const HomePage(),
    );
  }
}
