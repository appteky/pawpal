import 'package:flutter/foundation.dart';
import 'package:google_generative_ai/google_generative_ai.dart';

class GeminiService {
  static const String _modelName = 'gemini-1.5-flash';
  // In a real app, use --dart-define or .env
  // For this conversion, we'll assume the key is passed or handle the case where it's missing.
  final String? apiKey;

  GeminiService({this.apiKey});

  Future<String> getPetCareAdvice(String query) async {
    if (apiKey == null || apiKey!.isEmpty) {
      // Mock response if no key
      await Future.delayed(const Duration(seconds: 1));
      return "I'm having trouble connecting to my pet wisdom database right now (Missing API Key). But generally, for '$query', always consult your vet!";
    }

    try {
      final model = GenerativeModel(model: _modelName, apiKey: apiKey!);
      final content = [
        Content.text(
          'You are PawPal AI, a helpful pet care assistant. Provide concise, friendly, and expert advice for the following pet-related question: "$query". If it sounds like a medical emergency, always advise seeing a veterinarian immediately.',
        ),
      ];
      final response = await model.generateContent(content);
      return response.text ?? "I couldn't generate a response at this time.";
    } catch (e) {
      debugPrint('Gemini Error: $e');
      return "I'm having trouble connecting to my pet wisdom database right now. Please try again later!";
    }
  }
}
