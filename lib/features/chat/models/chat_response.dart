import 'place.dart';

class ChatResponse {
  final String query;
  final String answer;
  final List<Place> places;

  const ChatResponse({
    required this.query,
    required this.answer,
    required this.places,
  });

  factory ChatResponse.fromJson(Map<String, dynamic> json) {
    return ChatResponse(
      query: json['query'] as String? ?? '',
      answer: json['answer'] as String? ?? '',
      places: (json['places'] as List<dynamic>?)
              ?.map((e) => Place.fromJson(e as Map<String, dynamic>))
              .toList() ??
          [],
    );
  }
}
