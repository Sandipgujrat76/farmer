class OnboardingRequestStage9 {
  final String stage;
  final String email;
  final String phone_number;
  final int otp;

  OnboardingRequestStage9({required this.stage, required this.email,required this.otp,required this.phone_number});

  Map<String, dynamic> toJson() {
    return {
      'stage': stage,
      'email': email,
      'otp': otp,
      'phone_number': phone_number,
    };
  }

  @override
  String toString() {
    return 'OnboardingRequestStage6{stage: $stage, email: $email, otp: $otp,phone_number:$phone_number}';
  }
}
