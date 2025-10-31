class OnboardingRequestStage3 {
  final String stage;
  final String email;
  final String password;

  OnboardingRequestStage3({required this.stage, required this.email,required this.password});

  Map<String, dynamic> toJson() {
    return {
      'stage': stage,
      'email': email,
      'password': password,
    };
  }

  @override
  String toString() {
    return 'OnboardingRequestStage3{stage: $stage, email: $email, password: $password}';
  }
}
