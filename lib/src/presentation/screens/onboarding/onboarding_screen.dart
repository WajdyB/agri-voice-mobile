import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:agri_voice/src/constants/colors.dart';
import 'package:agri_voice/src/constants/app_constants.dart';
import 'package:agri_voice/src/presentation/widgets/app_button.dart';
import 'package:agri_voice/src/presentation/screens/onboarding/onboarding_page.dart';

class OnboardingScreen extends StatefulWidget {
  const OnboardingScreen({Key? key}) : super(key: key);

  @override
  State<OnboardingScreen> createState() => _OnboardingScreenState();
}

class _OnboardingScreenState extends State<OnboardingScreen> {
  final PageController _pageController = PageController();
  int _currentPage = 0;

  final List<OnboardingPage> _pages = [
    OnboardingPage(
      title: 'Bienvenue sur Agri-Voice',
      subtitle: 'Votre compagnon agricole intelligent',
      description: 'Découvrez comment l\'intelligence artificielle peut transformer votre façon de cultiver et de gérer votre ferme.',
      image: 'assets/images/onboarding_1.png',
      icon: Icons.agriculture,
    ),
    OnboardingPage(
      title: 'Identification des Maladies',
      subtitle: 'Scannez vos plantes',
      description: 'Prenez une photo de vos plantes malades et obtenez un diagnostic instantané avec des conseils de traitement personnalisés.',
      image: 'assets/images/onboarding_2.png',
      icon: Icons.camera_alt,
    ),
    OnboardingPage(
      title: 'Apprentissage Hors Ligne',
      subtitle: 'Tutoriels agricoles',
      description: 'Accédez à une bibliothèque de tutoriels vidéo que vous pouvez télécharger pour les regarder même sans connexion internet.',
      image: 'assets/images/onboarding_3.png',
      icon: Icons.school,
    ),
    OnboardingPage(
      title: 'Marché Local',
      subtitle: 'Vendez vos produits',
      description: 'Connectez-vous avec d\'autres agricultrices de votre coopérative pour vendre et acheter des produits frais localement.',
      image: 'assets/images/onboarding_4.png',
      icon: Icons.store,
    ),
  ];

  @override
  void dispose() {
    _pageController.dispose();
    super.dispose();
  }

  void _nextPage() {
    if (_currentPage < _pages.length - 1) {
      _pageController.nextPage(
        duration: AppConstants.mediumAnimation,
        curve: Curves.easeInOut,
      );
    }
  }

  void _previousPage() {
    if (_currentPage > 0) {
      _pageController.previousPage(
        duration: AppConstants.mediumAnimation,
        curve: Curves.easeInOut,
      );
    }
  }

  void _onPageChanged(int page) {
    setState(() {
      _currentPage = page;
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.background,
      body: SafeArea(
        child: Column(
          children: [
            // Skip button
            Align(
              alignment: Alignment.topRight,
              child: Padding(
                padding: const EdgeInsets.all(AppConstants.defaultPadding),
                child: TextButton(
                  onPressed: () {
                    // Navigate to login screen
                    Navigator.pushReplacementNamed(context, '/login');
                  },
                  child: Text(
                    'Passer',
                    style: GoogleFonts.roboto(
                      fontSize: 16,
                      color: AppColors.textSecondary,
                    ),
                  ),
                ),
              ),
            ),
            
            // Page content
            Expanded(
              child: PageView.builder(
                controller: _pageController,
                onPageChanged: _onPageChanged,
                itemCount: _pages.length,
                itemBuilder: (context, index) {
                  return _pages[index];
                },
              ),
            ),
            
            // Bottom navigation
            Padding(
              padding: const EdgeInsets.all(AppConstants.defaultPadding),
              child: Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  // Previous button
                  if (_currentPage > 0)
                    AppButton(
                      text: 'Précédent',
                      onPressed: _previousPage,
                      isOutlined: true,
                      width: 120,
                    )
                  else
                    const SizedBox(width: 120),
                  
                  // Page indicators
                  Row(
                    children: List.generate(
                      _pages.length,
                      (index) => Container(
                        margin: const EdgeInsets.symmetric(horizontal: 4),
                        width: 12,
                        height: 12,
                        decoration: BoxDecoration(
                          shape: BoxShape.circle,
                          color: _currentPage == index
                              ? AppColors.primary
                              : AppColors.border,
                        ),
                      ),
                    ),
                  ),
                  
                  // Next/Get Started button
                  AppButton(
                    text: _currentPage == _pages.length - 1 ? 'Commencer' : 'Suivant',
                    onPressed: _currentPage == _pages.length - 1
                        ? () => Navigator.pushReplacementNamed(context, '/login')
                        : _nextPage,
                    width: 120,
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}
