import 'dart:async';
import 'dart:math';

class MockApiService {
  // Fake base URL (for structure only)
  static const String baseUrl = 'https://mock.api';
  static const String refreshTokenEndpoint =
      '/refresh-token';

  static const String staticSecret = 'YOUR_STATIC_SECRET';

  /// Mock POST request
  static Future<Map<String, dynamic>> post(
    String endpoint, {
    required Map<String, dynamic> body,
    Map<String, String>? headers,
  }) async {
    // Simulate network delay
    await Future.delayed(const Duration(milliseconds: 800));

    if (endpoint != refreshTokenEndpoint) {
      return _error(404, 'Endpoint not found');
    }

    // Authorization check
    final auth = headers?['Authorization'];
    if (auth != 'Bearer $staticSecret') {
      return _error(401, 'Unauthorized');
    }

    final mobile = body['mobile']?.toString() ?? '';

    // Mobile validation
    if (!RegExp(r'^[0-9]{10}$').hasMatch(mobile)) {
      return _error(400, 'Invalid mobile number');
    }

    // Success response
    return {'access_token': _generateToken()};
  }

  static Map<String, dynamic> _error(
    int code,
    String message,
  ) {
    return {'status': code, 'error': message};
  }

  static String _generateToken() {
    const chars = 'abcdef0123456789';
    final rand = Random();
    return List.generate(
      64,
      (_) => chars[rand.nextInt(chars.length)],
    ).join();
  }
}
