import 'package:flutter/material.dart';

import 'ekrani/ekran_popisa.dart';

void main() {
  runApp(const MojeKnjigeApp());
}

class MojeKnjigeApp extends StatelessWidget {
  const MojeKnjigeApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Moje knjige',
      debugShowCheckedModeBanner: false,
      theme: ThemeData(
        colorScheme: ColorScheme.fromSeed(seedColor: Colors.indigo),
      ),
      home: const EkranPopisa(),
    );
  }
}
