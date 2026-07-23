import 'package:flutter_riverpod/flutter_riverpod.dart';

/// Abstract facade for AI Services, prepared for Gemini / Vertex AI integration.
abstract class AiService {
  /// Generates a concise summary of a diary entry.
  Future<String> generateDiarySummary(String content);

  /// Extracts actionable tasks from a diary entry's text.
  Future<List<String>> extractActionableTasks(String content);

  /// Analyzes a list of moods to provide wellness insights.
  Future<String> analyzeMoodTrends(List<String> recentMoods);
}

/// Production implementation with offline fallbacks / mock logic.
class MockAiService implements AiService {
  // Configuration fields (Future: API Keys, Endpoints)
  final String? _apiKey;
  final String _modelEndpoint;

  MockAiService({
    String? apiKey,
    String modelEndpoint = 'gemini-pro-v1',
  })  : _apiKey = apiKey,
        _modelEndpoint = modelEndpoint;

  @override
  Future<String> generateDiarySummary(String content) async {
    // Integration Point: Initialize Gemini Client here if _apiKey is provided
    await Future.delayed(const Duration(seconds: 1));
    if (content.isEmpty) return "No content to summarize.";
    return "Summary: A reflective entry exploring current activities and personal observations.";
  }

  @override
  Future<List<String>> extractActionableTasks(String content) async {
    await Future.delayed(const Duration(milliseconds: 800));
    return [
      "Process today's insights",
      "Update priority lists",
      "Schedule follow-up reflection"
    ];
  }

  @override
  Future<String> analyzeMoodTrends(List<String> recentMoods) async {
    await Future.delayed(const Duration(seconds: 1));
    return "Insight: Your mood trajectory suggests a balanced week. Maintain your current mindfulness practices.";
  }
}

// Provider for the AI Service
final aiServiceProvider = Provider<AiService>((ref) {
  // Logic to switch between Mock and Real implementation based on config
  return MockAiService();
});
