import 'package:flutter/material.dart';
import '../../models/onboarding_data.dart';
import '../backgrounds/background_image.dart';
import 'onboarding_button.dart';

class OnboardingPage extends StatelessWidget {
  final OnboardingData data;
  final Animation<double> fadeAnimation;
  final Animation<Offset> slideAnimation;
  final VoidCallback onNext;
  final VoidCallback onBack;

  const OnboardingPage({
    Key? key,
    required this.data,
    required this.fadeAnimation,
    required this.slideAnimation,
    required this.onNext,
    required this.onBack,
  }) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Stack(
      children: [
        // Full screen background image - remove fade to prevent flash
        Positioned.fill(
          child: data.backgroundImage != null && data.backgroundImage!.isNotEmpty
              ? Image.asset(
            data.backgroundImage!,
            fit: BoxFit.cover,
            errorBuilder: (context, error, stackTrace) {
              return BackgroundImage(type: data.backgroundType); // شيلي toString()
            },
          )
              : BackgroundImage(type: data.backgroundType),
        ),
        // Light gradient overlay - less intense since we have a container
        Positioned.fill(
          child: Container(
            decoration: BoxDecoration(
              gradient: LinearGradient(
                begin: Alignment.topCenter,
                end: Alignment.bottomCenter,
                colors: [
                  Colors.transparent,
                  Colors.black.withOpacity(0.1),
                  Colors.black.withOpacity(0.3),
                ],
                stops: const [0.0, 0.6, 1.0],
              ),
            ),
          ),
        ),

        // OnBoarding text at top
        Positioned(
          top: MediaQuery.of(context).padding.top + 16,
          left: 24,
          child: FadeTransition(
            opacity: fadeAnimation,
            child: Text(
              'OnBoarding',
              style: TextStyle(
                color: Colors.white.withOpacity(0.7),
                fontSize: 14,
                fontWeight: FontWeight.w400,
              ),
            ),
          ),
        ),

        // Bottom Sheet Design
        Positioned(
          bottom: 0,
          left: 0,
          right: 0,
          child: Container(
            decoration: BoxDecoration(
              color: Colors.black.withOpacity(0.9),
              borderRadius: const BorderRadius.only(
                topLeft: Radius.circular(24),
                topRight: Radius.circular(24),
              ),
              border: Border.all(
                color: Colors.white.withOpacity(0.1),
                width: 1,
              ),
              boxShadow: [
                BoxShadow(
                  color: Colors.black.withOpacity(0.4),
                  blurRadius: 25,
                  offset: const Offset(0, -10),
                  spreadRadius: 0,
                ),
              ],
            ),
            child: Column(
              mainAxisSize: MainAxisSize.min,
              children: [
                // Bottom sheet handle/indicator
                Container(
                  margin: const EdgeInsets.only(top: 12, bottom: 8),
                  width: 40,
                  height: 4,
                  decoration: BoxDecoration(
                    color: Colors.white.withOpacity(0.3),
                    borderRadius: BorderRadius.circular(2),
                  ),
                ),

                Container(
                  padding: const EdgeInsets.fromLTRB(24, 16, 24, 24),
                  child: Column(
                    mainAxisSize: MainAxisSize.min,
                    children: [
                      // Title - simplified animation
                      FadeTransition(
                        opacity: fadeAnimation,
                        child: Text(
                          data.title,
                          style: const TextStyle(
                            fontSize: 28,
                            fontWeight: FontWeight.bold,
                            color: Colors.white,
                            height: 1.2,
                          ),
                          textAlign: TextAlign.center,
                        ),
                      ),

                      const SizedBox(height: 16),

                      // Subtitle - simplified animation
                      FadeTransition(
                        opacity: fadeAnimation,
                        child: Text(
                          data.subtitle,
                          style: TextStyle(
                            fontSize: 16,
                            color: Colors.white.withOpacity(0.8),
                            height: 1.5,
                            fontWeight: FontWeight.w400,
                          ),
                          textAlign: TextAlign.center,
                        ),
                      ),

                      const SizedBox(height: 32),

                      // Buttons
                      FadeTransition(
                        opacity: fadeAnimation,
                        child: Row(
                          children: [
                            // Back button (if available)
                            if (data.secondaryButtonText.isNotEmpty)
                              Expanded(
                                child: OnboardingButton(
                                  text: data.secondaryButtonText,
                                  onPressed: onBack,
                                  isSecondary: true,
                                ),
                              ),

                            if (data.secondaryButtonText.isNotEmpty)
                              const SizedBox(width: 16),

                            // Primary button
                            Expanded(
                              child: OnboardingButton(
                                text: data.primaryButtonText,
                                onPressed: onNext,
                                isSecondary: false,
                              ),
                            ),
                          ],
                        ),
                      ),

                      SizedBox(
                        height: MediaQuery.of(context).padding.bottom + 8,
                      ),
                    ],
                  ),
                ),
              ],
            ),
          ),
        ),
      ],
    );
  }
}
