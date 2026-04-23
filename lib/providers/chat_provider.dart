import 'package:flutter/foundation.dart';
import 'package:my_first_app/models/companion_models.dart';
import 'package:my_first_app/services/companion_api_service.dart';
import 'package:uuid/uuid.dart';

/// Provider for managing chat state
class ChatProvider extends ChangeNotifier {
  /// List of messages in the current chat
  List<Message> _messages = [];

  /// Current selected relationship type
  RelationshipType? _relationshipType;

  /// Loading state (while waiting for API response)
  bool _isLoading = false;

  /// Error message (if any)
  String? _errorMessage;

  /// API service instance
  final CompanionApiService _apiService = CompanionApiService();

  /// UUID generator for message IDs
  static const uuid = Uuid();

  // Getters
  List<Message> get messages => _messages;
  RelationshipType? get relationshipType => _relationshipType;
  bool get isLoading => _isLoading;
  String? get errorMessage => _errorMessage;

  /// Initialize chat with selected relationship type
  void initializeChat(RelationshipType type) {
    _relationshipType = type;
    _messages = [];
    _errorMessage = null;
    _isLoading = false;
    notifyListeners();
  }

  /// Send a message and get response from companion
  Future<void> sendMessage(String userMessageText) async {
    if (_relationshipType == null || userMessageText.trim().isEmpty) {
      return;
    }

    // Clear previous error
    _errorMessage = null;

    // Add user message to list (optimistic update)
    final userMessage = Message(
      id: uuid.v4(),
      content: userMessageText.trim(),
      isUser: true,
      timestamp: DateTime.now(),
      relationshipType: _relationshipType!,
    );
    _messages.add(userMessage);
    _isLoading = true;
    notifyListeners();

    try {
      // Get response from API with conversation history for context
      final responseData = await _apiService.getCompanionResponse(
        userMessageText,
        _relationshipType!,
        conversationHistory:
            _messages, // Pass history for better context-aware responses
      );

      // Update user message with detected mood
      userMessage.mood = responseData.mood;
      userMessage.moodConfidence = responseData.moodConfidence;

      // Add companion response
      final companionMessage = Message(
        id: uuid.v4(),
        content: responseData.companionMessage,
        isUser: false,
        timestamp: DateTime.now(),
        relationshipType: _relationshipType!,
      );
      _messages.add(companionMessage);
      _isLoading = false;
      notifyListeners();
    } catch (e) {
      // Handle error
      _errorMessage = e.toString().replaceFirst('Exception: ', '');
      _isLoading = false;
      notifyListeners();
    }
  }

  /// Clear all messages
  void clearChat() {
    _messages = [];
    _errorMessage = null;
    _isLoading = false;
    notifyListeners();
  }

  /// Clear error message
  void clearError() {
    _errorMessage = null;
    notifyListeners();
  }
}
