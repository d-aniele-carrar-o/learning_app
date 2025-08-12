class AppConstants {
  // Database
  static const String databaseName = 'learning_app.db';
  static const int databaseVersion = 1;
  
  // Anki Import
  static const String ankiCollectionFile = 'collection.anki2';
  static const String ankiMediaFile = 'media';
  static const int ankiFieldSeparator = 0x1f; // ASCII unit separator
  
  // FSRS
  static const double defaultDesiredRetention = 0.9;
  static const double minDesiredRetention = 0.7;
  static const double maxDesiredRetention = 0.98;
  
  // Gamification
  static const int xpPerLevel = 1000;
  static const int baseXpPerReview = 10;
  static const int dailyStudyGoalDefault = 20;
  static const int maxDailyStudyGoal = 100;
  
  // UI
  static const double mobileBreakpoint = 600;
  static const double tabletBreakpoint = 1100;
  
  // Card Templates
  static const String frontSideMarker = '{{FrontSide}}';
  static const String answerDivider = '<hr id="answer">';
  
  // File Extensions
  static const List<String> supportedImageExtensions = ['.jpg', '.jpeg', '.png', '.gif', '.webp'];
  static const List<String> supportedAudioExtensions = ['.mp3', '.wav', '.ogg', '.m4a'];
  static const List<String> supportedVideoExtensions = ['.mp4', '.webm', '.mov'];
  
  // Regex Patterns
  static const String clozePattern = r'\{\{c(\d+)::(.+?)(?:::(.+?))?\}\}';
  static const String fieldPattern = r'\{\{(.+?)\}\}';
  
  // Default Note Types
  static const String basicNoteTypeName = 'Basic';
  static const String clozeNoteTypeName = 'Cloze';
  static const String japaneseVocabNoteTypeName = 'Japanese Vocabulary';
  static const String imageOcclusionNoteTypeName = 'Image Occlusion';
}