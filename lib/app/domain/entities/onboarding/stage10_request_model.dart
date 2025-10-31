class OnboardingRequestStage10 {
  final String stage;
  final String email;

  OnboardingRequestStage10({required this.stage, required this.email});

  Map<String, dynamic> toJson() {
    return {
      'stage': stage,
      'email': email,
    };
  }

  @override
  String toString() {
    return 'OnboardingRequestStage6{stage: $stage, email: $email}';
  }
}
