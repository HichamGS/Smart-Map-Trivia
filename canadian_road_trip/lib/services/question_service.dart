import 'package:canadian_road_trip/models/trivia_question.dart';

class QuestionService {
  // Sample Canadian road trip trivia questions
  static List<TriviaQuestion> getSampleQuestions() {
    return [
      TriviaQuestion(
        id: 'q1',
        locationName: 'CN Tower, Toronto',
        latitude: 43.6426,
        longitude: -79.3871,
        triggerRadius: 5000,
        question: 'How tall is the CN Tower?',
        options: ['351 meters', '553 meters', '753 meters', '951 meters'],
        correctAnswerIndex: 1,
        gasMilesReward: 100,
        funFact: 'The CN Tower was the world\'s tallest free-standing structure for over 30 years!',
      ),
      TriviaQuestion(
        id: 'q2',
        locationName: 'Niagara Falls',
        latitude: 43.0896,
        longitude: -79.0849,
        triggerRadius: 10000,
        question: 'What type of boat takes tourists close to Niagara Falls?',
        options: ['Sea-Doo', 'Maid of the Mist', 'Water Explorer', 'Fall Cruiser'],
        correctAnswerIndex: 1,
        gasMilesReward: 150,
        funFact: 'Niagara Falls moves backward about 1 foot per year due to erosion!',
      ),
      TriviaQuestion(
        id: 'q3',
        locationName: 'Algonquin Park',
        latitude: 45.8560,
        longitude: -78.5000,
        triggerRadius: 15000,
        question: 'What animal is Algonquin Park famous for?',
        options: ['Polar Bears', 'Moose', 'Buffalo', 'Mountain Goats'],
        correctAnswerIndex: 1,
        gasMilesReward: 120,
        funFact: 'Algonquin Park has over 2,400 lakes and 1,200 kilometers of streams!',
      ),
      TriviaQuestion(
        id: 'q4',
        locationName: 'Ottawa - Parliament Hill',
        latitude: 45.4236,
        longitude: -75.7009,
        triggerRadius: 5000,
        question: 'What is Canada\'s capital city?',
        options: ['Toronto', 'Montreal', 'Ottawa', 'Vancouver'],
        correctAnswerIndex: 2,
        gasMilesReward: 80,
        funFact: 'Ottawa was chosen as Canada\'s capital by Queen Victoria in 1857!',
      ),
      TriviaQuestion(
        id: 'q5',
        locationName: 'Quebec City',
        latitude: 46.8139,
        longitude: -71.2080,
        triggerRadius: 8000,
        question: 'What is special about Old Quebec?',
        options: [
          'It has no streets',
          'It\'s a walled city',
          'It\'s underwater',
          'It floats on water'
        ],
        correctAnswerIndex: 1,
        gasMilesReward: 130,
        funFact: 'Quebec City is the only fortified city north of Mexico with walls still standing!',
      ),
      TriviaQuestion(
        id: 'q6',
        locationName: 'Rocky Mountains, Alberta',
        latitude: 51.4968,
        longitude: -115.9281,
        triggerRadius: 20000,
        question: 'What makes Lake Louise famous?',
        options: [
          'It\'s saltwater',
          'Its turquoise color',
          'It\'s hot',
          'It has no fish'
        ],
        correctAnswerIndex: 1,
        gasMilesReward: 140,
        funFact: 'Lake Louise gets its turquoise color from rock flour carried by meltwater!',
      ),
      TriviaQuestion(
        id: 'q7',
        locationName: 'Banff National Park',
        latitude: 51.4968,
        longitude: -115.9281,
        triggerRadius: 18000,
        question: 'When was Banff established?',
        options: ['1885', '1905', '1925', '1945'],
        correctAnswerIndex: 0,
        gasMilesReward: 110,
        funFact: 'Banff was Canada\'s first national park and the world\'s third!',
      ),
      TriviaQuestion(
        id: 'q8',
        locationName: 'Vancouver',
        latitude: 49.2827,
        longitude: -123.1207,
        triggerRadius: 10000,
        question: 'What famous park is in Vancouver?',
        options: ['Central Park', 'Stanley Park', 'Hyde Park', 'Golden Gate Park'],
        correctAnswerIndex: 1,
        gasMilesReward: 125,
        funFact: 'Stanley Park is bigger than New York\'s Central Park!',
      ),
    ];
  }

  static List<TriviaQuestion> getQuestionsNearLocation(
      double latitude, double longitude, List<TriviaQuestion> allQuestions) {
    return allQuestions.where((question) {
      final distance = _calculateDistance(
        latitude,
        longitude,
        question.latitude,
        question.longitude,
      );
      return distance <= question.triggerRadius;
    }).toList();
  }

  // Haversine formula to calculate distance between two coordinates
  static double _calculateDistance(
    double lat1,
    double lon1,
    double lat2,
    double lon2,
  ) {
    const double earthRadius = 6371000; // meters
    final dLat = _toRadians(lat2 - lat1);
    final dLon = _toRadians(lon2 - lon1);

    final a = (dLat / 2).sin() * (dLat / 2).sin() +
        _toRadians(lat1).cos() *
            _toRadians(lat2).cos() *
            (dLon / 2).sin() *
            (dLon / 2).sin();

    final c = 2 * a.sqrt().asin();
    return earthRadius * c;
  }

  static double _toRadians(double degrees) {
    return degrees * (3.141592653589793 / 180.0);
  }
}
