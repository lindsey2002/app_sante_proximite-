
abstract interface class EmailService {
  Future<void> sendRegistrationCode({
    required String email,
    required String verificationCode,
  });

  Future<void> sendPasswordResetCode({
    required String email,
    required String verificationCode,
  });
}
