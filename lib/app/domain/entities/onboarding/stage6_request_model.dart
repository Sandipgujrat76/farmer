class OnboardingRequestStage6 {
  final String stage;
  final String email;
  final int otp;

  OnboardingRequestStage6({required this.stage, required this.email,required this.otp});

  Map<String, dynamic> toJson() {
    return {
      'stage': stage,
      'email': email,
      'otp': otp,
    };
  }

  @override
  String toString() {
    return 'OnboardingRequestStage6{stage: $stage, email: $email, otp: $otp}';
  }
}
