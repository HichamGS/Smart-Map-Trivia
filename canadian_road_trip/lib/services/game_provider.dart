import 'package:flutter/foundation.dart';
import 'package:geolocator/geolocator.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:canadian_road_trip/models/trivia_question.dart';
import 'package:canadian_road_trip/models/destination.dart';
import 'package:canadian_road_trip/services/question_service.dart';

class GameProvider with ChangeNotifier {
  Position? _currentPosition;
  int _gasMiles = 0;
  List<String> _answeredQuestionIds = [];
  List<Destination> _destinations = [];
  TriviaQuestion? _activeQuestion;
  bool _isLocationPermissionGranted = false;
  bool _isLoading = true;

  // Getters
  Position? get currentPosition => _currentPosition;
  int get gasMiles => _gasMiles;
  List<String> get answeredQuestionIds => _answeredQuestionIds;
  List<Destination> get destinations => _destinations;
  TriviaQuestion? get activeQuestion => _activeQuestion;
  bool get isLocationPermissionGranted => _isLocationPermissionGranted;
  bool get isLoading => _isLoading;

  GameProvider() {
    _initializeGame();
  }

  Future<void> _initializeGame() async {
    await _loadGameData();
    await _requestLocationPermission();
    _destinations = _createInitialDestinations();
    _isLoading = false;
    notifyListeners();
  }

  Future<void> _loadGameData() async {
    final prefs = await SharedPreferences.getInstance();
    _gasMiles = prefs.getInt('gasMiles') ?? 0;
    _answeredQuestionIds = prefs.getStringList('answeredQuestions') ?? [];
    
    // Unlock destinations based on gas miles
    _destinations = _createInitialDestinations().map((dest) {
      return dest.copyWith(
        isUnlocked: _gasMiles >= dest.gasMilesRequired,
      );
    }).toList();
  }

  Future<void> _saveGameData() async {
    final prefs = await SharedPreferences.getInstance();
    await prefs.setInt('gasMiles', _gasMiles);
    await prefs.setStringList('answeredQuestions', _answeredQuestionIds);
  }

  Future<void> _requestLocationPermission() async {
    LocationPermission permission = await Geolocator.checkPermission();
    
    if (permission == LocationPermission.denied) {
      permission = await Geolocator.requestPermission();
    }
    
    _isLocationPermissionGranted = permission == LocationPermission.whileInUse ||
        permission == LocationPermission.always;
    
    if (_isLocationPermissionGranted) {
      _startLocationUpdates();
    }
    
    notifyListeners();
  }

  void _startLocationUpdates() {
    const LocationSettings locationSettings = LocationSettings(
      accuracy: LocationAccuracy.high,
      distanceFilter: 100, // Update every 100 meters
    );

    Geolocator.getPositionStream(locationSettings: locationSettings)
        .listen((Position? position) {
      if (position != null) {
        _currentPosition = position;
        _checkForNearbyQuestions();
        notifyListeners();
      }
    });
  }

  void _checkForNearbyQuestions() {
    if (_currentPosition == null) return;

    final allQuestions = QuestionService.getSampleQuestions();
    final nearbyQuestions = QuestionService.getQuestionsNearLocation(
      _currentPosition!.latitude,
      _currentPosition!.longitude,
      allQuestions,
    );

    // Find first unasked question
    final unaskedQuestions = nearbyQuestions.where((q) => 
        !_answeredQuestionIds.contains(q.id)).toList();

    if (unaskedQuestions.isNotEmpty && _activeQuestion == null) {
      _activeQuestion = unaskedQuestions.first;
      notifyListeners();
    }
  }

  void answerQuestion(int selectedOptionIndex) {
    if (_activeQuestion == null) return;

    final isCorrect = selectedOptionIndex == _activeQuestion!.correctAnswerIndex;
    
    if (isCorrect) {
      _gasMiles += _activeQuestion!.gasMilesReward;
      _unlockDestinations();
    }

    _answeredQuestionIds.add(_activeQuestion!.id);
    _activeQuestion = null;
    _saveGameData();
    notifyListeners();
  }

  void _unlockDestinations() {
    _destinations = _destinations.map((dest) {
      return dest.copyWith(
        isUnlocked: _gasMiles >= dest.gasMilesRequired,
      );
    }).toList();
  }

  List<Destination> _createInitialDestinations() {
    return [
      Destination(
        id: 'd1',
        name: 'Toronto',
        latitude: 43.6532,
        longitude: -79.3832,
        gasMilesRequired: 0,
        isUnlocked: true,
      ),
      Destination(
        id: 'd2',
        name: 'Ottawa',
        latitude: 45.4215,
        longitude: -75.6972,
        gasMilesRequired: 100,
      ),
      Destination(
        id: 'd3',
        name: 'Quebec City',
        latitude: 46.8139,
        longitude: -71.2080,
        gasMilesRequired: 250,
      ),
      Destination(
        id: 'd4',
        name: 'Montreal',
        latitude: 45.5017,
        longitude: -73.5673,
        gasMilesRequired: 400,
      ),
      Destination(
        id: 'd5',
        name: 'Winnipeg',
        latitude: 49.8951,
        longitude: -97.1384,
        gasMilesRequired: 600,
      ),
      Destination(
        id: 'd6',
        name: 'Calgary',
        latitude: 51.0447,
        longitude: -114.0719,
        gasMilesRequired: 800,
      ),
      Destination(
        id: 'd7',
        name: 'Banff',
        latitude: 51.1784,
        longitude: -115.5708,
        gasMilesRequired: 950,
      ),
      Destination(
        id: 'd8',
        name: 'Vancouver',
        latitude: 49.2827,
        longitude: -123.1207,
        gasMilesRequired: 1200,
      ),
    ];
  }

  void dismissActiveQuestion() {
    _activeQuestion = null;
    notifyListeners();
  }

  void resetProgress() async {
    _gasMiles = 0;
    _answeredQuestionIds = [];
    _destinations = _createInitialDestinations();
    await _saveGameData();
    notifyListeners();
  }
}
