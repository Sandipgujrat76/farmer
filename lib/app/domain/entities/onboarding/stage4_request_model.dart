class OnboardingRequestStage4 {
  final String stage;
  final String email;
  final String agropreneurID;

  OnboardingRequestStage4({required this.stage, required this.email,required this.agropreneurID});

  Map<String, dynamic> toJson() {
    return {
      'stage': stage,
      'email': email,
      'agropreneurID': agropreneurID,
    };
  }

  @override
  String toString() {
    return 'OnboardingRequestStage4{stage: $stage, email: $email, agropreneurID: $agropreneurID}';
  }
}
