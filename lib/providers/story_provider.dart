import 'dart:convert';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_tts/flutter_tts.dart';
import '../models/quiz_model.dart';

enum StoryState {
  initial,
  loading,
  playing,
  finished,
  quizRevealed,
  quizAnswered,
  error
}

class StoryProvider extends ChangeNotifier {
  final FlutterTts _flutterTts = FlutterTts();
  
  StoryState _state = StoryState.initial;
  QuizModel? _quiz;
  String? _errorMessage;
  int? _selectedOptionIndex;
  bool _isCorrectAnswer = false;
  bool _showShakeAnimation = false;
  
  // Current story
  StoryModel? _currentStory;
  String _storyText = "Once upon a time, a clever little robot named Pip lost his shiny blue gear in the Whispering Woods...";
  
  StoryState get state => _state;
  QuizModel? get quiz => _quiz;
  String? get errorMessage => _errorMessage;
  String get storyText => _storyText;
  int? get selectedOptionIndex => _selectedOptionIndex;
  bool get isCorrectAnswer => _isCorrectAnswer;
  bool get showShakeAnimation => _showShakeAnimation;
  StoryModel? get currentStory => _currentStory;

  StoryProvider() {
    _initializeTts();
    _loadDefaultQuiz();
  }
  
  void setStory(StoryModel story) {
    _currentStory = story;
    _storyText = story.story;
    _quiz = story.quiz;
    _state = StoryState.initial;
    _selectedOptionIndex = null;
    _isCorrectAnswer = false;
    _showShakeAnimation = false;
    _errorMessage = null;
    notifyListeners();
  }

  Future<void> _initializeTts() async {
    try {
      // Configure TTS for child-friendly voice
      await _flutterTts.setLanguage("en-US");
      await _flutterTts.setSpeechRate(0.45); // Slower for children
      await _flutterTts.setVolume(1.0);
      await _flutterTts.setPitch(1.2); // Slightly higher pitch for friendliness
      
      // Set up completion handler
      _flutterTts.setCompletionHandler(() {
        _onAudioComplete();
      });
      
      // Set up error handler
      _flutterTts.setErrorHandler((msg) {
        _handleTtsError(msg);
      });
    } catch (e) {
      debugPrint('TTS initialization error: $e');
    }
  }

  Future<void> _loadDefaultQuiz() async {
    try {
      // Default quiz for the original story
      final quizJson = {
        "question": "What colour was Pip the Robot's lost gear?",
        "options": ["Red", "Green", "Blue", "Yellow"],
        "answer": "Blue"
      };
      
      _quiz = QuizModel.fromJson(quizJson);
      notifyListeners();
    } catch (e) {
      debugPrint('Quiz loading error: $e');
      _errorMessage = 'Failed to load quiz';
      _state = StoryState.error;
      notifyListeners();
    }
  }

  Future<void> playStory() async {
    try {
      _state = StoryState.loading;
      _errorMessage = null;
      _selectedOptionIndex = null;
      _isCorrectAnswer = false;
      notifyListeners();

      // Simulate preparing audio (for API scenarios)
      await Future.delayed(const Duration(milliseconds: 500));

      _state = StoryState.playing;
      notifyListeners();

      // Start TTS narration
      final result = await _flutterTts.speak(_storyText);
      
      if (result == 0) {
        // Speech failed to start
        throw Exception('TTS failed to start');
      }
    } catch (e) {
      _handleTtsError('Failed to play story. Please try again.');
    }
  }

  void _onAudioComplete() {
    _state = StoryState.finished;
    notifyListeners();
    
    // Smooth reveal of quiz after a brief pause
    Future.delayed(const Duration(milliseconds: 800), () {
      if (_state == StoryState.finished) {
        _state = StoryState.quizRevealed;
        notifyListeners();
      }
    });
  }

  void _handleTtsError(String message) {
    _state = StoryState.error;
    _errorMessage = message;
    notifyListeners();
  }

  Future<void> stopAudio() async {
    await _flutterTts.stop();
    if (_state == StoryState.playing) {
      _state = StoryState.initial;
      notifyListeners();
    }
  }

  void selectOption(int index) {
    if (_state != StoryState.quizRevealed) return;
    
    _selectedOptionIndex = index;
    final selectedAnswer = _quiz!.options[index];
    _isCorrectAnswer = selectedAnswer == _quiz!.answer;
    
    if (_isCorrectAnswer) {
      // Correct answer - celebrate!
      _state = StoryState.quizAnswered;
      HapticFeedback.heavyImpact();
      notifyListeners();
    } else {
      // Wrong answer - shake and retry
      _showShakeAnimation = true;
      HapticFeedback.vibrate();
      notifyListeners();
      
      // Reset shake after animation
      Future.delayed(const Duration(milliseconds: 500), () {
        _showShakeAnimation = false;
        _selectedOptionIndex = null;
        notifyListeners();
      });
    }
  }

  void resetStory() {
    _state = StoryState.initial;
    _selectedOptionIndex = null;
    _isCorrectAnswer = false;
    _showShakeAnimation = false;
    _errorMessage = null;
    notifyListeners();
  }

  @override
  void dispose() {
    _flutterTts.stop();
    super.dispose();
  }
}
