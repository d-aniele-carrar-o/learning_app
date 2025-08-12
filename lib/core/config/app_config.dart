class AppConfig {
  static const String appName = 'Learning App';
  static const String appVersion = '1.0.0';
  
  // FSRS Configuration
  static const double defaultDesiredRetention = 0.9;
  static const int maxReviewInterval = 36500; // ~100 years in days
  static const int minReviewInterval = 1; // 1 day
  
  // Gamification Configuration
  static const int xpPerCard = 10;
  static const int xpPerLevel = 1000;
  static const int dailyXpGoal = 100;
  
  // UI Configuration
  static const int maxCardsPerSession = 50;
  static const int defaultNewCardsPerDay = 20;
  
  // Database Configuration
  static const String databaseName = 'learning_app.db';
  static const int databaseVersion = 1;
}