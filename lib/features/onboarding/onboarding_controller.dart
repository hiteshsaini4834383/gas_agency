import 'package:flutter/material.dart';

class OnboardingController with ChangeNotifier {
  final PageController pageController = PageController();
  int _currentPage = 0;

  int get currentPage => _currentPage;

  void setPage(int index) {
    _currentPage = index;
    notifyListeners();
  }

  void nextPage() {
    if (_currentPage < 2) { // 👈 total pages - 1 (here 3 pages: 0,1,2)
      pageController.animateToPage(
        _currentPage + 1,
        duration: const Duration(milliseconds: 300),
        curve: Curves.easeInOut,
      );
    }
  }

  void previousPage() {
    if (_currentPage > 0) {
      pageController.animateToPage(
        _currentPage - 1,
        duration: const Duration(milliseconds: 300),
        curve: Curves.easeInOut,
      );
    }
  }

  @override
  void dispose() {
    pageController.dispose();
    super.dispose();
  }
}

// import 'package:flutter/material.dart';
//
// class OnboardingController with ChangeNotifier {
//   int _currentPage = 0;
//
//   int get currentPage => _currentPage;
//
//   void setPage(int index) {
//     _currentPage = index;
//     notifyListeners();
//   }
// }
