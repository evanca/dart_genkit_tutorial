import 'package:flutter/foundation.dart';
import 'package:genkit/genkit.dart';
import '../../shared/services/avatar_service.dart';

class HomeController extends ChangeNotifier {
  HomeController({AvatarService? service})
      : _service = service ?? AvatarService();

  final AvatarService _service;

  bool _isLoading = false;
  Media? _generatedMedia;
  String? _errorMessage;

  bool get isLoading => _isLoading;
  Media? get generatedMedia => _generatedMedia;
  String? get errorMessage => _errorMessage;

  Future<void> generateAvatar(String description) async {
    _isLoading = true;
    _generatedMedia = null;
    _errorMessage = null;
    notifyListeners();

    try {
      _generatedMedia = await _service.generateAvatar(description);
    } catch (e) {
      _errorMessage = e.toString();
    } finally {
      _isLoading = false;
      notifyListeners();
    }
  }

  void reset() {
    _generatedMedia = null;
    _errorMessage = null;
    notifyListeners();
  }
}
