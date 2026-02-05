import 'package:flutter/material.dart';
import 'package:otp/home_screen.dart';
import 'package:otp/otp_login_screen.dart';
import 'package:otp/securesStorage.dart';
import 'package:provider/provider.dart';
import 'auth_service.dart';
// import 'secure_storage.dart';
// import 'biometric_helper.dart';

void main() async {
  WidgetsFlutterBinding.ensureInitialized();
  runApp(MyApp());
}

class MyApp extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return ChangeNotifierProvider(
      create: (_) => AuthProvider(),
      child: MaterialApp(home: AuthWrapper()),
    );
  }
}

class AuthProvider with ChangeNotifier {
  bool _isAuthenticated = false;

  bool get isAuthenticated => _isAuthenticated;

  Future<void> checkAuth() async {
    final token = await SecureStorage.getData(
      'access_token',
    );
    _isAuthenticated = token != null;
    notifyListeners();
  }

  void logout() async {
    await SecureStorage.clearAll();
    _isAuthenticated = false;
    notifyListeners();
  }
}

class AuthWrapper extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return FutureBuilder(
      future: _checkInitialAuth(),
      builder: (context, snapshot) {
        if (snapshot.connectionState ==
            ConnectionState.done) {
          return snapshot.data == true
              ? HomeScreen()
              : LoginScreen();
        }
        return Scaffold(
          body: Center(child: CircularProgressIndicator()),
        );
      },
    );
  }

  Future<bool> _checkInitialAuth() async {
    final token = await SecureStorage.getData(
      'access_token',
    );
    return token != null;
  }
}
