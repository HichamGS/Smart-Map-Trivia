import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:canadian_road_trip/services/game_provider.dart';
import 'package:canadian_road_trip/widgets/trivia_popup.dart';
import 'package:canadian_road_trip/widgets/destination_map.dart';
import 'package:canadian_road_trip/widgets/gas_miles_display.dart';

class HomeScreen extends StatelessWidget {
  const HomeScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('🍁 Canadian Road Trip'),
        backgroundColor: Colors.blue[700],
        foregroundColor: Colors.white,
        actions: [
          IconButton(
            icon: const Icon(Icons.refresh),
            onPressed: () => _showResetDialog(context),
          ),
        ],
      ),
      body: Consumer<GameProvider>(
        builder: (context, gameProvider, child) {
          if (gameProvider.isLoading) {
            return const Center(
              child: Column(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  CircularProgressIndicator(),
                  SizedBox(height: 16),
                  Text('Loading your road trip...'),
                ],
              ),
            );
          }

          if (!gameProvider.isLocationPermissionGranted) {
            return Center(
              child: Padding(
                padding: const EdgeInsets.all(24.0),
                child: Column(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    const Icon(
                      Icons.location_off,
                      size: 80,
                      color: Colors.grey,
                    ),
                    const SizedBox(height: 24),
                    const Text(
                      'Location access is required to play!',
                      style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
                      textAlign: TextAlign.center,
                    ),
                    const SizedBox(height: 16),
                    const Text(
                      'We need your location to trigger trivia questions at Canadian landmarks.',
                      textAlign: TextAlign.center,
                    ),
                    const SizedBox(height: 24),
                    ElevatedButton.icon(
                      onPressed: () => gameProvider._requestLocationPermission(),
                      icon: const Icon(Icons.location_on),
                      label: const Text('Enable Location'),
                      style: ElevatedButton.styleFrom(
                        backgroundColor: Colors.blue[700],
                        foregroundColor: Colors.white,
                        padding: const EdgeInsets.symmetric(horizontal: 32, vertical: 16),
                      ),
                    ),
                  ],
                ),
              ),
            );
          }

          return Stack(
            children: [
              // Main map view
              DestinationMap(destinations: gameProvider.destinations),
              
              // Gas miles display overlay
              Positioned(
                top: 16,
                right: 16,
                left: 16,
                child: GasMilesDisplay(gasMiles: gameProvider.gasMiles),
              ),
              
              // Trivia popup overlay
              if (gameProvider.activeQuestion != null)
                TriviaPopup(question: gameProvider.activeQuestion!),
            ],
          );
        },
      ),
    );
  }

  void _showResetDialog(BuildContext context) {
    showDialog(
      context: context,
      builder: (context) => AlertDialog(
        title: const Text('Reset Progress?'),
        content: const Text('This will reset all your gas miles and unlocked destinations.'),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(context),
            child: const Text('Cancel'),
          ),
          ElevatedButton(
            onPressed: () {
              context.read<GameProvider>().resetProgress();
              Navigator.pop(context);
            },
            style: ElevatedButton.styleFrom(
              backgroundColor: Colors.red,
              foregroundColor: Colors.white,
            ),
            child: const Text('Reset'),
          ),
        ],
      ),
    );
  }
}
