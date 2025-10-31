class OnboardingRequestStage8 {
  final String stage;
  final String email;
  final String phone_number;

  OnboardingRequestStage8({required this.stage, required this.email,required this.phone_number});

  Map<String, dynamic> toJson() {
    return {
      'stage': stage,
      'email': email,
      'phone_number': phone_number,
    };
  }

  @override
  String toString() {
    return 'OnboardingRequestStage8{stage: $stage, email: $email, phone_number: $phone_number}';
  }
}
