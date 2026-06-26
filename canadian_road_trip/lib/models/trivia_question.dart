class TriviaQuestion {
  final String id;
  final String locationName;
  final double latitude;
  final double longitude;
  final double triggerRadius; // in meters
  final String question;
  final List<String> options;
  final int correctAnswerIndex;
  final int gasMilesReward;
  final String funFact;

  TriviaQuestion({
    required this.id,
    required this.locationName,
    required this.latitude,
    required this.longitude,
    required this.triggerRadius,
    required this.question,
    required this.options,
    required this.correctAnswerIndex,
    required this.gasMilesReward,
    required this.funFact,
  });

  factory TriviaQuestion.fromJson(Map<String, dynamic> json) {
    return TriviaQuestion(
      id: json['id'],
      locationName: json['locationName'],
      latitude: json['latitude'],
      longitude: json['longitude'],
      triggerRadius: json['triggerRadius'],
      question: json['question'],
      options: List<String>.from(json['options']),
      correctAnswerIndex: json['correctAnswerIndex'],
      gasMilesReward: json['gasMilesReward'],
      funFact: json['funFact'],
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'locationName': locationName,
      'latitude': latitude,
      'longitude': longitude,
      'triggerRadius': triggerRadius,
      'question': question,
      'options': options,
      'correctAnswerIndex': correctAnswerIndex,
      'gasMilesReward': gasMilesReward,
      'funFact': funFact,
    };
  }
}
