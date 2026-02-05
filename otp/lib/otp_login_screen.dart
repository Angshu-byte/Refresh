import 'package:flutter/material.dart';
import 'package:otp/authService.dart';
import 'package:otp/home_screen.dart';
import 'package:otp/securesStorage.dart';
import 'auth_service.dart';
import 'biometric_helper.dart';

class LoginScreen extends StatefulWidget {
  @override
  _LoginScreenState createState() => _LoginScreenState();
}

class _LoginScreenState extends State<LoginScreen> {
  final _mobileController = TextEditingController();
  final _otpController = TextEditingController();
  bool _isOtpSent = false;
  int _attempts = 0;

  @override
  void initState() {
    super.initState();
    _loadAttempts();
  }

  Future<void> _loadAttempts() async {
    _attempts = int.parse(
      await SecureStorage.getData('login_attempts') ?? '0',
    );
  }

  Future<void> _sendOtp() async {
    if (await AuthService.sendOtp(_mobileController.text)) {
      setState(() => _isOtpSent = true);
    }
  }

  Future<void> _verifyOtp() async {
    if (await AuthService.verifyOtp(
      _mobileController.text,
      _otpController.text,
    )) {
      Navigator.pushReplacement(
        context,
        MaterialPageRoute(builder: (_) => HomeScreen()),
      );
    } else {
      AuthService.handleFailedAttempt();
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(
          content: Text(
            'Invalid OTP. Attempts: ${_attempts + 1}/${AuthService.maxAttempts}',
          ),
        ),
      );
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Padding(
        padding: const EdgeInsets.all(20.0),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            TextField(
              controller: _mobileController,
              keyboardType: TextInputType.phone,
              decoration: InputDecoration(
                labelText: 'Mobile Number',
              ),
            ),
            if (_isOtpSent) ...[
              SizedBox(height: 20),
              TextField(
                controller: _otpController,
                keyboardType: TextInputType.number,
                decoration: InputDecoration(
                  labelText: 'OTP',
                ),
              ),
            ],
            SizedBox(height: 30),
            ElevatedButton(
              onPressed: _isOtpSent ? _verifyOtp : _sendOtp,
              child: Text(
                _isOtpSent ? 'Verify OTP' : 'Send OTP',
              ),
            ),
          ],
        ),
      ),
    );
  }
}
