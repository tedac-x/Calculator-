import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'providers/calcprovider.dart';
import 'screens/calcview.dart';

void main() => runApp(const CalcApp());

class CalcApp extends StatelessWidget {
  const CalcApp({super.key});
  @override
  Widget build(BuildContext context) => ChangeNotifierProvider(
    create: (_) => CalcProvider(),
    child: MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'Calc',
      theme: ThemeData(
        colorScheme: ColorScheme.fromSeed(
          seedColor: const Color(0xFFFF3D00), brightness: Brightness.dark),
        useMaterial3: true,
      ),
      home: const CalcView(),
    ),
  );
}
