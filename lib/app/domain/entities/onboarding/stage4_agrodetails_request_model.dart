class OnboardingRequestStage4Agro {
  final String stage;
  final String agropreneurID;

  OnboardingRequestStage4Agro({required this.stage,required this.agropreneurID});

  Map<String, dynamic> toJson() {
    return {
      'stage': stage,
      'agropreneurID': agropreneurID,
    };
  }

  @override
  String toString() {
    return 'OnboardingRequestStage4Agro{stage: $stage, agropreneurID: $agropreneurID}';
  }
}
