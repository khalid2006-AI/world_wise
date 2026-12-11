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
  int questionsAnswered = 0;
  String questionType = 'capital';
  bool isFinished = false;

  List<String> askedQuestions = [];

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

    final possibleTypes = ['capital', 'currency'];
    final remainingTypes = possibleTypes.where((t) => !askedQuestions.contains(t)).toList();

    if (remainingTypes.isEmpty) {
      setState(() {
        isFinished = true;
      });
      return;
    }

    questionType = (remainingTypes..shuffle()).first;
    askedQuestions.add(questionType);

    final String correctAnswer = questionType == 'capital'
        ? randomCountry.capital
        : randomCountry.currency;

    final List<String> allAnswers = [];
    final shuffledList = List.of(countries)..shuffle();

    for (var c in shuffledList) {
      final ans = questionType == 'capital' ? c.capital : c.currency;
      if (ans != correctAnswer && ans != 'Unknown' && !allAnswers.contains(ans)) {
        allAnswers.add(ans);
      }
      if (allAnswers.length == 2) break;
    }

    final List<String> allOptions = [correctAnswer, ...allAnswers];
    allOptions.shuffle();

    setState(() {
      options = allOptions;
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

          if (currentCountry == null && countries.isNotEmpty) {
            _generateQuestion(countries);
          }

          if (currentCountry == null) {
            return const Center(child: Text('No data available'));
          }

          final country = currentCountry!;
          final correctAnswer = questionType == 'capital' ? country.capital : country.currency;
          final questionText = questionType == 'capital'
              ? 'What is the capital of ${country.name}?'
              : 'What is the currency of ${country.name}?';

          return Padding(
            padding: const EdgeInsets.all(24.0),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.stretch,
              children: [
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    Text(
                      'Question ${questionsAnswered + 1} of 3',
                      style: const TextStyle(fontSize: 16, color: Colors.grey),
                    ),
                  ],
                ),
                const SizedBox(height: 10),
                LinearProgressIndicator(
                  value: (questionsAnswered + 1) / 3,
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
                      if (questionsAnswered >= 2 || askedQuestions.length >= 2) {
                        setState(() {
                          isFinished = true;
                        });
                      } else {
                        setState(() {
                          questionsAnswered++;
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
                      (questionsAnswered >= 2 || askedQuestions.length >= 2) ? 'Finish Quiz' : 'Next Question',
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