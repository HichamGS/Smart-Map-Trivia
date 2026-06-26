import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:canadian_road_trip/services/game_provider.dart';
import 'package:canadian_road_trip/screens/home_screen.dart';

void main() {
  runApp(const CanadianRoadTripApp());
}

class CanadianRoadTripApp extends StatelessWidget {
  const CanadianRoadTripApp({super.key});

  @override
  Widget build(BuildContext context) {
    return ChangeNotifierProvider(
      create: (context) => GameProvider(),
      child: MaterialApp(
        title: 'Canadian Road Trip',
        debugShowCheckedModeBanner: false,
        theme: ThemeData(
          colorScheme: ColorScheme.fromSeed(
            seedColor: Colors.blue[700]!,
            brightness: Brightness.light,
          ),
          useMaterial3: true,
          fontFamily: 'Roboto',
        ),
        home: const HomeScreen(),
      ),
    );
  }
}
