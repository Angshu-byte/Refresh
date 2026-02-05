// import 'dart:convert';
// import 'package:http/http.dart' as http;
// import 'package:otp/securesStorage.dart';

// class AuthService {
//   static const String baseUrl = "YOUR_API_BASE_URL";
//   static const int maxAttempts = 3;

//   // Send OTP to mobile
//   static Future<bool> sendOtp(String mobile) async {
//     final response = await http.post(
//       Uri.parse('$baseUrl/send_otp.php'),
//       body: {'mobile': mobile},
//     );
//     return response.statusCode == 200;
//   }

//   // Verify OTP and get tokens
//   static Future<bool> verifyOtp(
//     String mobile,
//     String otp,
//   ) async {
//     final response = await http.post(
//       Uri.parse('$baseUrl/verify_otp.php'),
//       body: {'mobile': mobile, 'otp': otp},
//     );

//     if (response.statusCode == 200) {
//       final data = json.decode(response.body);
//       await SecureStorage.saveData(
//         'access_token',
//         data['access_token'],
//       );
//       await SecureStorage.saveData('mobile', mobile);
//       await SecureStorage.saveData('login_attempts', '0');
//       return true;
//     }
//     return false;
//   }

//   // Refresh token using mobile number
//   static Future<bool> refreshToken(String mobile) async {
//     final response = await http.post(
//       Uri.parse('$baseUrl/user/relogin.php'),
//       headers: {
//         'Authorization': 'Bearer YOUR_STATIC_SECRET',
//       }, // Add your static secret
//       body: {'mobile': mobile},
//     );

//     if (response.statusCode == 200) {
//       final data = json.decode(response.body);
//       await SecureStorage.saveData(
//         'access_token',
//         data['access_token'],
//       );
//       return true;
//     }
//     return false;
//   }

//   // Handle failed login attempts
//   static Future<void> handleFailedAttempt() async {
//     final attempts =
//         int.parse(
//           await SecureStorage.getData('login_attempts') ??
//               '0',
//         ) +
//         1;
//     await SecureStorage.saveData(
//       'login_attempts',
//       attempts.toString(),
//     );

//     if (attempts >= maxAttempts) {
//       await SecureStorage.deleteData('access_token');
//     }
//   }
// }

import 'dart:convert';
import 'package:http/http.dart' as http;
import 'package:otp/securesStorage.dart';

class AuthService {
  static const String baseUrl = "YOUR_API_BASE_URL";
  static const int maxAttempts = 3;

  // Send OTP to mobile
  static Future<bool> sendOtp(String mobile) async {
    final response = await http.post(
      Uri.parse('$baseUrl/send_otp.php'),
      body: {'mobile': mobile},
    );
    return response.statusCode == 200;
  }

  // Verify OTP and get tokens
  static Future<bool> verifyOtp(
    String mobile,
    String otp,
  ) async {
    final response = await http.post(
      Uri.parse('$baseUrl/verify_otp.php'),
      body: {'mobile': mobile, 'otp': otp},
    );

    if (response.statusCode == 200) {
      final data = json.decode(response.body);
      await SecureStorage.saveData(
        'access_token',
        data['access_token'],
      );
      await SecureStorage.saveData('mobile', mobile);
      await SecureStorage.saveData('login_attempts', '0');
      return true;
    }
    return false;
  }

  // Refresh token using mobile number
  static Future<bool> refreshToken(String mobile) async {
    final response = await http.post(
      Uri.parse('$baseUrl/user/relogin.php'),
      headers: {
        'Authorization': 'Bearer YOUR_STATIC_SECRET',
      }, // Add your static secret
      body: {'mobile': mobile},
    );

    if (response.statusCode == 200) {
      final data = json.decode(response.body);
      await SecureStorage.saveData(
        'access_token',
        data['access_token'],
      );
      return true;
    }
    return false;
  }

  // Handle failed login attempts
  static Future<void> handleFailedAttempt() async {
    final attempts =
        int.parse(
          await SecureStorage.getData('login_attempts') ??
              '0',
        ) +
        1;
    await SecureStorage.saveData(
      'login_attempts',
      attempts.toString(),
    );

    if (attempts >= maxAttempts) {
      await SecureStorage.deleteData('access_token');
    }
  }
}
