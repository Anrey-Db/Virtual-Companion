import 'dart:async';
import 'package:http/http.dart' as http;
import 'package:my_first_app/constants/app_constants.dart';
import 'package:my_first_app/models/companion_models.dart';
import 'dart:convert';

/// Service for communicating with the companion API
class CompanionApiService {
  static final CompanionApiService _instance = CompanionApiService._internal();

  /// Private constructor for singleton pattern
  CompanionApiService._internal();

  /// Get singleton instance
  factory CompanionApiService() {
    return _instance;
  }

  /// Get companion response from API
  ///
  /// Returns the full response including mood data
  /// Throws:
  /// - Exception for network errors
  /// - Exception for timeouts
  Future<CompanionResponseDto> getCompanionResponse(
    String userMessage,
    RelationshipType relationshipType, {
    List<Message> conversationHistory = const [],
  }) async {
    try {
      final request = CompanionRequestDto(
        userMessage: userMessage,
        relationshipType: relationshipType.toApiString(),
        conversationHistory: conversationHistory
            .map((msg) => {'content': msg.content, 'isUser': msg.isUser})
            .toList(),
      );

      final response = await http
          .post(
            Uri.parse(
              '${AppConstants.apiBaseUrl}${AppConstants.apiCompanionEndpoint}',
            ),
            headers: {'Content-Type': 'application/json'},
            body: jsonEncode(request.toJson()),
          )
          .timeout(
            AppConstants.apiTimeout,
            onTimeout: () {
              throw TimeoutException(
                'API request timeout',
                AppConstants.apiTimeout,
              );
            },
          );

      if (response.statusCode == 200) {
        final responseData = CompanionResponseDto.fromJson(
          jsonDecode(response.body),
        );

        if (responseData.success) {
          return responseData;
        } else {
          throw Exception(
            responseData.error ?? AppConstants.errorGenericMessage,
          );
        }
      } else {
        throw Exception(
          'API Error: ${response.statusCode} - ${response.reasonPhrase}',
        );
      }
    } catch (e) {
      if (e is TimeoutException) {
        throw Exception(AppConstants.errorTimeoutMessage);
      } else if (e is http.ClientException) {
        throw Exception(AppConstants.errorNetworkMessage);
      } else {
        rethrow;
      }
    }
  }
}
