import 'package:flutter/material.dart';
import '../models/onboarding_data.dart';
import '../widgets/onboarding/onboarding_page.dart';
import 'home_screen.dart';
import 'login_screen.dart';

class OnboardingScreen extends StatefulWidget {
  const OnboardingScreen({Key? key}) : super(key: key);

  @override
  _OnboardingScreenState createState() => _OnboardingScreenState();
}

class _OnboardingScreenState extends State<OnboardingScreen>
    with TickerProviderStateMixin {
  final PageController _pageController = PageController();
  int currentPage = 0;
  late AnimationController _animationController;
  late Animation<double> _fadeAnimation;
  late Animation<Offset> _slideAnimation;
  late AnimationController _transitionController;

  final List<OnboardingData> onboardingPages = [
    OnboardingData(
      title: "Find Your Next\nFavorite Movie Here",
      subtitle:
          "Get access to a huge library of movies\nto suit all tastes. You will surely like it.",
      primaryButtonText: "Explore Now",
      secondaryButtonText: "",
      backgroundType: BackgroundType.movieCollage,
      backgroundImage: "assets/images/onbording1.png",
    ),
    OnboardingData(
      title: "Discover Movies",
      subtitle:
          "Explore a vast collection of movies in all\nqualities and genres. Find your next\nfavorite film with ease.",
      primaryButtonText: "Next",
      secondaryButtonText: "",
      backgroundType: BackgroundType.underwater,
      backgroundImage: "assets/images/onbording2.png",
    ),
    OnboardingData(
      title: "Explore All Genres",
      subtitle:
          "Discover movies from every genre, in all\navailable qualities. Find something new\nand exciting to watch every day.",
      primaryButtonText: "Next",
      secondaryButtonText: "Back",
      backgroundType: BackgroundType.explosion,
      backgroundImage: "assets/images/onbording3.png",
    ),
    OnboardingData(
      title: "Create Watchlists",
      subtitle:
          "Save movies to your watchlist to keep\ntrack of what you want to watch next.\nEnjoy films from all preferred qualities and\ngenres.",
      primaryButtonText: "Next",
      secondaryButtonText: "Back",
      backgroundType: BackgroundType.neonPurple,
      backgroundImage: "assets/images/onbording4.png",
    ),
    OnboardingData(
      title: "Rate, Review, and Learn",
      subtitle:
          "Share your thoughts on the movies\nyou've watched. Dive deep into film\ndetails and help others discover great\nmovies with your reviews.",
      primaryButtonText: "Next",
      secondaryButtonText: "Back",
      backgroundType: BackgroundType.actionRed,
      backgroundImage: "assets/images/onbording5.png",
    ),
    OnboardingData(
      title: "Start Watching Now",
      subtitle:
          "Your cinematic journey begins here.\nDiscover, watch, and enjoy unlimited\nentertainment.",
      primaryButtonText: "Finish",
      secondaryButtonText: "Back",
      backgroundType: BackgroundType.wartime,
      backgroundImage: "assets/images/onbording6.png",
    ),
  ];

  @override
  void initState() {
    super.initState();
    _animationController = AnimationController(
      duration: const Duration(milliseconds: 600),
      vsync: this,
    );
    _transitionController = AnimationController(
      duration: const Duration(milliseconds: 300),
      vsync: this,
    );

    _fadeAnimation = Tween<double>(begin: 0.0, end: 1.0).animate(
      CurvedAnimation(parent: _animationController, curve: Curves.easeOutCubic),
    );
    _slideAnimation =
        Tween<Offset>(begin: const Offset(0, 0.2), end: Offset.zero).animate(
          CurvedAnimation(
            parent: _animationController,
            curve: Curves.easeOutCubic,
          ),
        );

    // Start the initial animation
    _animationController.forward();
    _transitionController.forward();
  }

  @override
  void dispose() {
    _animationController.dispose();
    _transitionController.dispose();
    _pageController.dispose();
    super.dispose();
  }

  void _nextPage() {
    if (currentPage < onboardingPages.length - 1) {
      _pageController.nextPage(
        duration: const Duration(milliseconds: 400),
        curve: Curves.easeInOut,
      );
    } else {
      Navigator.pushReplacement(
        context,
        PageRouteBuilder(
          pageBuilder: (context, animation, secondaryAnimation) =>
          const LoginScreen(),  // ← حطي LoginScreen بدل HomeScreen
          transitionsBuilder: (context, animation, secondaryAnimation, child) {
            return FadeTransition(opacity: animation, child: child);
          },
        ),
      );
    }
  }

  void _previousPage() {
    if (currentPage > 0) {
      _pageController.previousPage(
        duration: const Duration(milliseconds: 400),
        curve: Curves.easeInOut,
      );
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: PageView.builder(
        controller: _pageController,
        onPageChanged: (index) {
          setState(() {
            currentPage = index;
          });
          // Remove the jarring animation reset - let PageView handle transitions
        },
        itemCount: onboardingPages.length,
        itemBuilder: (context, index) {
          return OnboardingPage(
            data: onboardingPages[index],
            fadeAnimation: _fadeAnimation,
            slideAnimation: _slideAnimation,
            onNext: _nextPage,
            onBack: _previousPage,
          );
        },
      ),
    );
  }
}
