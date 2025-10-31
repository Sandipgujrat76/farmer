class OnboardingRequestStage5 {
  final String stage;
  final String email;
  final String aadhaarNumber;
  final String consent='Y';

  OnboardingRequestStage5({required this.stage, required this.email,required this.aadhaarNumber});

  Map<String, dynamic> toJson() {
    return {
      'stage': stage,
      'email': email,
      'aadhaarNumber': aadhaarNumber,
      'consent': consent,
    };
  }

  @override
  String toString() {
    return 'OnboardingRequestStage5{stage: $stage, email: $email, aadhaarNumber: $aadhaarNumber,consent: $consent}';
  }
}
