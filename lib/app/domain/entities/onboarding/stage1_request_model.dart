class OnboardingRequest {
  final String stage;
  final String email;

  OnboardingRequest({required this.stage, required this.email});

  Map<String, dynamic> toJson() {
    return {
      'stage': stage,
      'email': email,
    };
  }

  @override
  String toString() {
    return 'OnboardingRequest{stage: $stage, email: $email}';
  }
}
