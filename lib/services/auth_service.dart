import 'package:enterprise_flutter_app/utils/http_client.dart';

class AuthService {
  final HttpClient _client;

  AuthService(this._client);

  /// Send verification code to the designated phone number
  Future<bool> sendOtp(String phoneNumber) async {
    try {
      // Simulate real server call using our client POST wrapper
      // final response = await _client.post('/auth/send-otp', data: {'phone': phoneNumber});
      // return response.statusCode == 200;
      
      await Future.delayed(const Duration(seconds: 1)); // Simulate server delay
      return true;
    } catch (e) {
      return false;
    }
  }

  /// Confirm the OTP code and return an access token
  Future<String?> verifyOtp(String phoneNumber, String otp) async {
    try {
      // Simulate real verification
      // final response = await _client.post('/auth/verify-otp', data: {'phone': phoneNumber, 'otp': otp});
      // return response.data['token'];
      
      await Future.delayed(const Duration(seconds: 1));
      if (otp == '123456') { // Mock OTP code for testing
        return 'mock-jwt-token-from-phone-auth';
      }
      return null;
    } catch (e) {
      return null;
    }
  }

  /// Authenticate using Google Account Single Sign-On
  Future<String?> signInWithGoogle() async {
    try {
      // Typically utilizes google_sign_in package to obtain credentials
      // final googleUser = await GoogleSignIn().signIn();
      // final response = await _client.post('/auth/google', data: {'id_token': googleUser.auth.idToken});
      // return response.data['token'];
      
      await Future.delayed(const Duration(seconds: 1));
      return 'mock-jwt-token-from-google-sso';
    } catch (e) {
      return null;
    }
  }
}
