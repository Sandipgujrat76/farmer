class OnboardingRequestStage7 {
  final String stage;
  final String email;
  final String panNumber;

  OnboardingRequestStage7({required this.stage, required this.email,required this.panNumber});

  Map<String, dynamic> toJson() {
    return {
      'stage': stage,
      'email': email,
      'panNumber': panNumber,
    };
  }

  @override
  String toString() {
    return 'OnboardingRequestStage7{stage: $stage, email: $email, panNumber: $panNumber}';
  }
}
