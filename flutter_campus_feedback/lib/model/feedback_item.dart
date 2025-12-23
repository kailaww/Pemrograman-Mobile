class FeedbackItem {
  String name;
  String nim;
  String faculty;
  List<String> facilities;
  double satisfaction;
  String feedbackType;
  String additionalMessage;
  bool agreedToTerms;

  FeedbackItem({
    required this.name,
    required this.nim,
    required this.faculty,
    required this.facilities,
    required this.satisfaction,
    required this.feedbackType,
    required this.additionalMessage,
    required this.agreedToTerms,
  });

  Map<String, dynamic> toMap() {
    return {
      'name': name,
      'nim': nim,
      'faculty': faculty,
      'facilities': facilities,
      'satisfaction': satisfaction,
      'feedbackType': feedbackType,
      'additionalMessage': additionalMessage,
      'agreedToTerms': agreedToTerms,
    };
  }

  static FeedbackItem fromMap(Map<String, dynamic> map) {
    return FeedbackItem(
      name: map['name'],
      nim: map['nim'],
      faculty: map['faculty'],
      facilities: List<String>.from(map['facilities']),
      satisfaction: map['satisfaction'],
      feedbackType: map['feedbackType'],
      additionalMessage: map['additionalMessage'],
      agreedToTerms: map['agreedToTerms'],
    );
  }
}