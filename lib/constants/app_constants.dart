/// Application-wide constants
class AppConstants {
  // API Configuration
  // For Android Emulator: Use 10.0.2.2 (special alias for host machine)
  // For Physical Device: Use http://192.168.1.7:3001 (port 3001)
  static const String apiBaseUrl =
      'http://10.0.2.2:3001'; // Android emulator IP for host machine (port 3001)
  static const String apiCompanionEndpoint = '/api/companion/respond';
  static const Duration apiTimeout = Duration(seconds: 10);

  // UI Constants
  static const double defaultPadding = 16.0;
  static const double defaultBorderRadius = 12.0;

  // Message Constants
  static const String errorNetworkMessage =
      'Unable to connect. Please check your internet connection.';
  static const String errorTimeoutMessage =
      'Request timed out. Please try again.';
  static const String errorGenericMessage =
      'Something went wrong. Please try again.';
  static const String placeholderCompanionMessage =
      'Hey! What\'s on your mind? I\'m all ears... 💭';
}
