import 'package:flutter/material.dart';
import 'package:http/http.dart' show read;
import 'package:otp/main.dart';
import 'package:otp/re_login_screen.dart';
import 'package:provider/provider.dart';
import 'auth_service.dart';
import 'biometric_helper.dart';

class HomeScreen extends StatelessWidget {
  Future<void> _checkBiometric(BuildContext context) async {
    if (await BiometricHelper.hasBiometrics()) {
      final authenticated =
          await BiometricHelper.authenticate();
      if (authenticated) {
        Navigator.pushReplacement(
          context,
          MaterialPageRoute(
            builder: (_) => ReLoginScreen(),
          ),
        );
      }
    }
  }

  @override
  Widget build(BuildContext context) {
    WidgetsBinding.instance!.addPostFrameCallback(
      (_) => _checkBiometric(context),
    );

    return Scaffold(
      appBar: AppBar(
        title: Text('Home'),
        actions: [
          IconButton(
            icon: Icon(Icons.logout),
            onPressed: () =>
                context.read<AuthProvider>().logout(),
          ),
        ],
      ),
      body: Center(child: Text('Banking App Home')),
    );
  }
}
