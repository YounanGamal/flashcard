import 'package:flutter/material.dart';
import '../models/flashcard_model.dart';

class FlashcardProvider extends ChangeNotifier {
  final List<Flashcard> _cards = [
    Flashcard(
      id: '1',
      question: 'What is the capital of France?',
      answer: 'Paris',
      category: 'Geography',
    ),
    Flashcard(
      id: '2',
      question: 'What is the powerhouse of the cell?',
      answer: 'Mitochondria',
      category: 'Biology',
    ),
    Flashcard(
      id: '3',
      question: 'Who wrote "Romeo and Juliet"?',
      answer: 'William Shakespeare',
      category: 'Literature',
    ),
    Flashcard(
      id: '4',
      question: 'What is the speed of light?',
      answer: '299,792,458 meters per second',
      category: 'Physics',
    ),
    Flashcard(
      id: '5',
      question: 'What year did World War II end?',
      answer: '1945',
      category: 'History',
    ),
  ];

  int _currentIndex = 0;

  List<Flashcard> get cards => List.unmodifiable(_cards);
  int get currentIndex => _currentIndex;
  int get totalCards => _cards.length;

  Flashcard? get currentCard =>
      _cards.isNotEmpty ? _cards[_currentIndex] : null;

  bool get hasPrevious => _currentIndex > 0;
  bool get hasNext => _currentIndex < _cards.length - 1;

  void goToNext() {
    if (hasNext) {
      _currentIndex++;
      notifyListeners();
    }
  }

  void goToPrevious() {
    if (hasPrevious) {
      _currentIndex--;
      notifyListeners();
    }
  }

  void goToCard(int index) {
    if (index >= 0 && index < _cards.length) {
      _currentIndex = index;
      notifyListeners();
    }
  }

  void addCard(Flashcard card) {
    _cards.add(card);
    notifyListeners();
  }

  void updateCard(String id, {String? question, String? answer, String? category}) {
    final index = _cards.indexWhere((c) => c.id == id);
    if (index != -1) {
      _cards[index] = _cards[index].copyWith(
        question: question,
        answer: answer,
        category: category,
      );
      notifyListeners();
    }
  }

  void deleteCard(String id) {
    final index = _cards.indexWhere((c) => c.id == id);
    if (index != -1) {
      _cards.removeAt(index);
      if (_currentIndex >= _cards.length && _currentIndex > 0) {
        _currentIndex = _cards.length - 1;
      }
      notifyListeners();
    }
  }

  String generateId() {
    return DateTime.now().millisecondsSinceEpoch.toString();
  }
}
