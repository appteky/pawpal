
import 'package:get/get.dart';
import '../services/gemini_service.dart';

class HomeController extends GetxController {
  final GeminiService _geminiService = GeminiService(); // In real app, inject this
  
  final _activeTab = 'home'.obs;
  String get activeTab => _activeTab.value;

  final _aiQuery = ''.obs;
  String get aiQuery => _aiQuery.value;

  final _aiResponse = RxnString();
  String? get aiResponse => _aiResponse.value;

  final _loadingAi = false.obs;
  bool get loadingAi => _loadingAi.value;

  void setActiveTab(String tab) {
    _activeTab.value = tab;
  }

  void setAiQuery(String query) {
    _aiQuery.value = query;
  }

  Future<void> askAi() async {
    if (_aiQuery.value.trim().isEmpty) return;
    
    _loadingAi.value = true;
    _aiResponse.value = await _geminiService.getPetCareAdvice(_aiQuery.value);
    _loadingAi.value = false;
  }

  void clearAiResponse() {
    _aiResponse.value = null;
  }
}
