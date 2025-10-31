class OnboardingRequestStage2 {
  final String stage;
  final String email;
  final int otp;

  OnboardingRequestStage2({required this.stage, required this.email,required this.otp});

  Map<String, dynamic> toJson() {
    return {
      'stage': stage,
      'email': email,
      'otp': otp,
    };
  }

  @override
  String toString() {
    return 'OnboardingRequestStage2{stage: $stage, email: $email, otp: $otp}';
  }
}
