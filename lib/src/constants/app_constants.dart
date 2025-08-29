class AppConstants {
  // App Information
  static const String appName = 'Agri-Voice';
  static const String appVersion = '1.0.0';
  static const String appDescription = 'Empowering Women Farmers with AI and Knowledge';
  
  // Storage Keys
  static const String userProfileKey = 'user_profile';
  static const String isLoggedInKey = 'is_logged_in';
  static const String tutorialsCacheKey = 'tutorials_cache';
  static const String userPreferencesKey = 'user_preferences';
  
  // Mock Data
  static const String mockUserName = 'Marie Dupont';
  static const String mockCooperativeName = 'Coopérative des Femmes Agricoles';
  
  // API Configuration (Placeholder)
  static const String baseUrl = 'https://api.agri-voice.com'; // Placeholder
  static const int apiTimeout = 30000; // 30 seconds
  
  // Image Configuration
  static const double maxImageSize = 5.0; // 5MB
  static const List<String> supportedImageFormats = ['jpg', 'jpeg', 'png'];
  
  // Tutorial Configuration
  static const int maxOfflineTutorials = 10;
  static const String tutorialVideoUrl = 'https://sample-videos.com/zip/10/mp4/SampleVideo_1280x720_1mb.mp4';
  
  // Marketplace Configuration
  static const int maxListingsPerPage = 20;
  static const double minPrice = 0.01;
  static const double maxPrice = 10000.0;
  
  // UI Configuration
  static const double defaultPadding = 16.0;
  static const double smallPadding = 8.0;
  static const double largePadding = 24.0;
  static const double borderRadius = 12.0;
  static const double cardElevation = 2.0;
  
  // Animation Durations
  static const Duration shortAnimation = Duration(milliseconds: 200);
  static const Duration mediumAnimation = Duration(milliseconds: 300);
  static const Duration longAnimation = Duration(milliseconds: 500);
}
