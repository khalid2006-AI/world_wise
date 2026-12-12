import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';

import '../data/country_model.dart';
import '../providers/country_provider.dart';

class QuizScreen extends ConsumerStatefulWidget {
  final String? targetCountryCode;

  const QuizScreen({super.key, this.targetCountryCode});

  @override
  ConsumerState<QuizScreen> createState() => _QuizScreenState();
}

class _QuizScreenState extends ConsumerState<QuizScreen> {
  Country? currentCountry;
  List<String> options = [];
  String? selectedAnswer;
  bool isAnswered = false;
  int score = 0;
  int currentQuestionIndex = 0;
  String questionType = 'capital';
  bool isFinished = false;
  bool _isInitialized = false;

  final List<String> _askedTypes = [];

  @override
  void initState() {
    super.initState();
    Future.microtask(() {
      if (mounted && !_isInitialized) {
        final countries = ref.read(countriesProvider).value;
        if (countries != null && countries.isNotEmpty) {
          _startNewQuiz(countries);
        }
      }
    });
  }

  void _startNewQuiz(List<Country> countries) {
    _isInitialized = true;
    _askedTypes.clear();
    currentQuestionIndex = 0;
    score = 0;
    isFinished = false;
    _generateQuestion(countries);
  }

  void _generateQuestion(List<Country> countries) {
    if (countries.isEmpty) return;

    if (widget.targetCountryCode != null) {
      currentCountry = countries.firstWhere(
            (c) => c.code == widget.targetCountryCode,
        orElse: () => (List.of(countries)..shuffle()).first,
      );
    } else {
      currentCountry = (List.of(countries)..shuffle()).first;
    }

    final randomCountry = currentCountry!;

    final allTypes = ['capital', 'currency', 'region'];
    final remainingTypes = allTypes.where((t) => !_askedTypes.contains(t)).toList();

    if (remainingTypes.isEmpty) {
      setState(() {
        isFinished = true;
      });
      return;
    }

    questionType = (remainingTypes..shuffle()).first;
    _askedTypes.add(questionType);

    String correctAnswer;
    if (questionType == 'capital') {
      correctAnswer = randomCountry.capital;
    } else if (questionType == 'currency') {
      correctAnswer = randomCountry.currency;
    } else {
      correctAnswer = randomCountry.region;
    }

    final List<String> allAnswers = [];
    final shuffledList = List.of(countries)..shuffle();

    for (var c in shuffledList) {
      String ans;
      if (questionType == 'capital') {
        ans = c.capital;
      } else if (questionType == 'currency') {
        ans = c.currency;
      } else {
        ans = c.region;
      }

      if (ans != correctAnswer && ans != 'Unknown' && !allAnswers.contains(ans)) {
        allAnswers.add(ans);
      }
      if (allAnswers.length == 2) break;
    }

    final List<String> finalOptions = [correctAnswer, ...allAnswers];
    finalOptions.shuffle();

    setState(() {
      options = finalOptions;
      selectedAnswer = null;
      isAnswered = false;
    });
  }

  @override
  Widget build(BuildContext context) {
    final countriesAsync = ref.watch(countriesProvider);

    return Scaffold(
      appBar: AppBar(
        title: const Text('Daily Quiz'),
        actions: [
          Padding(
            padding: const EdgeInsets.only(right: 16.0),
            child: Center(
              child: Text(
                'Score: $score',
                style: const TextStyle(fontSize: 18, fontWeight: FontWeight.bold, color: Colors.amber),
              ),
            ),
          )
        ],
      ),
      body: countriesAsync.when(
        loading: () => const Center(child: CircularProgressIndicator()),
        error: (error, stack) => Center(child: Text('Error: $error')),
        data: (countries) {
          if (countries.isEmpty) return const Center(child: Text('No data available'));

          if (!_isInitialized) {
            WidgetsBinding.instance.addPostFrameCallback((_) {
              if (mounted) _startNewQuiz(countries);
            });
            return const Center(child: CircularProgressIndicator());
          }

          if (isFinished) {
            return Center(
              child: Column(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  const Icon(Icons.stars, size: 100, color: Colors.amber),
                  const SizedBox(height: 20),
                  const Text(
                    'Quiz Completed!',
                    style: TextStyle(fontSize: 28, fontWeight: FontWeight.bold),
                  ),
                  const SizedBox(height: 10),
                  Text(
                    'Your Score: $score',
                    style: const TextStyle(fontSize: 22, color: Colors.greenAccent),
                  ),
                  const SizedBox(height: 40),
                  FilledButton.icon(
                    onPressed: () {
                      context.go('/home');
                    },
                    icon: const Icon(Icons.explore),
                    label: const Text('Discover New Country'),
                    style: FilledButton.styleFrom(
                      padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 16),
                    ),
                  ),
                ],
              ),
            );
          }

          final country = currentCountry!;

          String correctAnswer;
          String questionText;

          if (questionType == 'capital') {
            correctAnswer = country.capital;
            questionText = 'What is the capital of ${country.name}?';
          } else if (questionType == 'currency') {
            correctAnswer = country.currency;
            questionText = 'What is the currency of ${country.name}?';
          } else {
            correctAnswer = country.region;
            questionText = 'In which region is ${country.name} located?';
          }

          return Padding(
            padding: const EdgeInsets.all(24.0),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.stretch,
              children: [
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    Text(
                      'Question ${currentQuestionIndex + 1} of 3',
                      style: const TextStyle(fontSize: 16, color: Colors.grey),
                    ),
                  ],
                ),
                const SizedBox(height: 10),
                LinearProgressIndicator(
                  value: (currentQuestionIndex + 1) / 3,
                  backgroundColor: Colors.grey[800],
                  color: const Color(0xFF00B4D8),
                ),
                const SizedBox(height: 30),
                Center(
                  child: ClipRRect(
                    borderRadius: BorderRadius.circular(12),
                    child: Image.network(
                      country.flag,
                      height: 100,
                      fit: BoxFit.cover,
                      errorBuilder: (_, __, ___) => const Icon(Icons.flag, size: 100),
                    ),
                  ),
                ),
                const SizedBox(height: 20),
                Text(
                  questionText,
                  style: const TextStyle(fontSize: 22, fontWeight: FontWeight.bold),
                  textAlign: TextAlign.center,
                ),
                const SizedBox(height: 30),
                ...options.map((option) {
                  final isCorrect = option == correctAnswer;
                  final isSelected = option == selectedAnswer;

                  Color buttonColor = Theme.of(context).colorScheme.surface;
                  if (isAnswered) {
                    if (isCorrect) buttonColor = Colors.green;
                    if (isSelected && !isCorrect) buttonColor = Colors.red;
                  }

                  return Padding(
                    padding: const EdgeInsets.only(bottom: 16.0),
                    child: ElevatedButton(
                      style: ElevatedButton.styleFrom(
                        backgroundColor: buttonColor,
                        padding: const EdgeInsets.symmetric(vertical: 18),
                        shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(12),
                          side: BorderSide(color: isAnswered && isCorrect ? Colors.green : Colors.transparent, width: 2),
                        ),
                      ),
                      onPressed: isAnswered
                          ? null
                          : () {
                        setState(() {
                          selectedAnswer = option;
                          isAnswered = true;
                          if (isCorrect) {
                            score += 10;
                          }
                        });
                      },
                      child: Text(
                        option,
                        style: const TextStyle(fontSize: 18, color: Colors.white),
                      ),
                    ),
                  );
                }),

                if (isAnswered)
                  Padding(
                    padding: const EdgeInsets.only(top: 10.0),
                    child: Text(
                      selectedAnswer == correctAnswer ? 'Correct! 🎉' : 'Wrong! The answer is $correctAnswer',
                      style: TextStyle(
                        fontSize: 18,
                        fontWeight: FontWeight.bold,
                        color: selectedAnswer == correctAnswer ? Colors.greenAccent : Colors.redAccent,
                      ),
                      textAlign: TextAlign.center,
                    ),
                  ),

                const Spacer(),

                if (isAnswered)
                  FilledButton(
                    onPressed: () {
                      if (currentQuestionIndex >= 2) {
                        setState(() {
                          isFinished = true;
                        });
                      } else {
                        setState(() {
                          currentQuestionIndex++;
                          isAnswered = false;
                          selectedAnswer = null;
                        });
                        _generateQuestion(countries);
                      }
                    },
                    style: FilledButton.styleFrom(
                      padding: const EdgeInsets.symmetric(vertical: 16),
                      backgroundColor: const Color(0xFF00B4D8),
                    ),
                    child: Text(
                      currentQuestionIndex >= 2 ? 'Finish Quiz' : 'Next Question',
                      style: const TextStyle(fontSize: 16, fontWeight: FontWeight.bold),
                    ),
                  ),
              ],
            ),
          );
        },
      ),
    );
  }
}