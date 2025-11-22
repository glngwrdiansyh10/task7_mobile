import 'package:flutter/material.dart';
import 'package:task7/models/keranjang.dart';
import 'package:task7/screens/halamanbarang.dart';
import 'package:provider/provider.dart';

void main() {
  runApp(
    ChangeNotifierProvider(
      create: (context) => Keranjang(),
      child: const MyApp(),
    
    )
  );
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Demo Provider_Gilang',
      home: HalamanBarang(),
      debugShowCheckedModeBanner: false,
    );
  }
}