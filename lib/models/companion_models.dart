/// Enum for companion relationship types
enum RelationshipType {
  bestFriend,
  boyfriend,
  girlfriend;

  /// Convert enum to API string
  String toApiString() {
    return name; // 'bestFriend', 'boyfriend', 'girlfriend'
  }

  /// Convert enum to display string
  String toDisplayString() {
    switch (this) {
      case RelationshipType.bestFriend:
        return 'Best Friend';
      case RelationshipType.boyfriend:
        return 'Boyfriend';
      case RelationshipType.girlfriend:
        return 'Girlfriend';
    }
  }

  /// Parse string to enum
  static RelationshipType? fromString(String value) {
    try {
      return RelationshipType.values.firstWhere((e) => e.name == value);
    } catch (e) {
      return null;
    }
  }
}

/// Model for a message in the chat
class Message {
  final String id;
  final String content;
  final bool isUser; // true if user message, false if companion message
  final DateTime timestamp;
  final RelationshipType relationshipType;
  String? mood; // Detected mood (shown with user messages only) - mutable
  double? moodConfidence; // Confidence of mood detection - mutable

  Message({
    required this.id,
    required this.content,
    required this.isUser,
    required this.timestamp,
    required this.relationshipType,
    this.mood,
    this.moodConfidence,
  });

  @override
  String toString() =>
      'Message(id: $id, isUser: $isUser, mood: $mood, content: $content, timestamp: $timestamp)';
}

/// Request model for API call
class CompanionRequestDto {
  final String userMessage;
  final String relationshipType; // 'bestFriend', 'boyfriend', 'girlfriend'
  final List<Map<String, dynamic>> conversationHistory;

  CompanionRequestDto({
    required this.userMessage,
    required this.relationshipType,
    this.conversationHistory = const [],
  });

  /// Convert to JSON for API request
  Map<String, dynamic> toJson() {
    return {
      'userMessage': userMessage,
      'relationshipType': relationshipType,
      'conversationHistory': conversationHistory,
    };
  }
}

/// Response model from API
class CompanionResponseDto {
  final String companionMessage;
  final bool success;
  final String? error;
  final String? mood; // User's detected mood (happy, sad, stressed, neutral)
  final double? moodConfidence; // Confidence level of mood detection (0.0-1.0)

  CompanionResponseDto({
    required this.companionMessage,
    required this.success,
    this.error,
    this.mood,
    this.moodConfidence,
  });

  /// Create from JSON response
  factory CompanionResponseDto.fromJson(Map<String, dynamic> json) {
    return CompanionResponseDto(
      companionMessage: json['companionMessage'] ?? '',
      success: json['success'] ?? false,
      error: json['error'],
      mood: json['mood'],
      moodConfidence: json['moodConfidence'] != null
          ? (json['moodConfidence'] as num).toDouble()
          : null,
    );
  }

  @override
  String toString() =>
      'CompanionResponse(success: $success, message: $companionMessage, mood: $mood, error: $error)';
}
