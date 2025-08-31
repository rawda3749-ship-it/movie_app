enum BackgroundType {
  movieCollage,
  underwater,
  explosion,
  neonPurple,
  actionRed,
  wartime,
}

class OnboardingData {
  final String title;
  final String subtitle;
  final String primaryButtonText;
  final String secondaryButtonText;
  final BackgroundType backgroundType;
  final String? backgroundImage;

  OnboardingData({
    required this.title,
    required this.subtitle,
    required this.primaryButtonText,
    required this.secondaryButtonText,
    required this.backgroundType,
    required this.backgroundImage,
  });
}
