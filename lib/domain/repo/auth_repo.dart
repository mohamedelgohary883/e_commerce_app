abstract class AuthRepo {
  Future<Map<String, dynamic>> login({
    required String email,
    required String password,
  });

  Future<Map<String, dynamic>> signUp({
    required String firstName,
    required String lastName,
    required String email,
    required String password,
  });

  Future<void> verifyEmail({required String email, required String otp});
  Future<Map<String, dynamic>> resendOtp({required String email});
}
