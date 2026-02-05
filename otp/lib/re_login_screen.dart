import 'package:flutter/material.dart';
import 'package:otp/authService.dart';
import 'auth_service.dart';

class ReLoginScreen extends StatefulWidget {
  @override
  _ReLoginScreenState createState() =>
      _ReLoginScreenState();
}

class _ReLoginScreenState extends State<ReLoginScreen> {
  final _mobileController = TextEditingController();

  Future<void> _refreshToken() async {
    if (await AuthService.refreshToken(
      _mobileController.text,
    )) {
      Navigator.pop(context); // Return to HomeScreen
    } else {
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(content: Text('Token refresh failed')),
      );
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text('Verify Identity')),
      body: Padding(
        padding: const EdgeInsets.all(20.0),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Text('Enter mobile number to refresh token'),
            SizedBox(height: 20),
            TextField(
              controller: _mobileController,
              keyboardType: TextInputType.phone,
              decoration: InputDecoration(
                labelText: 'Mobile Number',
              ),
            ),
            SizedBox(height: 30),
            ElevatedButton(
              onPressed: _refreshToken,
              child: Text('Refresh Token'),
            ),
          ],
        ),
      ),
    );
  }
}
