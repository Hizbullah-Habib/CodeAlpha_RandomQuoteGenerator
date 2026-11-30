import 'dart:math';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';

void main() {
  runApp(const RandomQuoteApp());
}

class RandomQuoteApp extends StatelessWidget {
  const RandomQuoteApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'Random Quote Generator',
      theme: ThemeData(
        colorScheme: ColorScheme.fromSeed(seedColor: Colors.teal),
        useMaterial3: true,
      ),
      home: const QuoteHomeScreen(),
    );
  }
}

class Quote {
  final String text;
  final String author;

  const Quote({required this.text, required this.author});
}

class QuoteHomeScreen extends StatefulWidget {
  const QuoteHomeScreen({super.key});

  @override
  State<QuoteHomeScreen> createState() => _QuoteHomeScreenState();
}

class _QuoteHomeScreenState extends State<QuoteHomeScreen> {
  final Random _random = Random();
  int _currentIndex = 0;

  final List<Quote> _quotes = const [
    Quote(
      text: "The only way to do great work is to love what you do.",
      author: "Steve Jobs",
    ),
    Quote(
      text: "Believe you can and you're halfway there.",
      author: "Theodore Roosevelt",
    ),
    Quote(
      text: "It does not matter how slowly you go as long as you do not stop.",
      author: "Confucius",
    ),
    Quote(
      text: "Success is not final, failure is not fatal: it is the courage to continue that counts.",
      author: "Winston Churchill",
    ),
    Quote(
      text: "In the middle of every difficulty lies opportunity.",
      author: "Albert Einstein",
    ),
    Quote(
      text: "Your time is limited, so don't waste it living someone else's life.",
      author: "Steve Jobs",
    ),
    Quote(
      text: "Simplicity is the ultimate sophistication.",
      author: "Leonardo da Vinci",
    ),
    Quote(
      text: "Do what you can, with what you have, where you are.",
      author: "Theodore Roosevelt",
    ),
    Quote(
      text: "Code is like humor. When you have to explain it, it’s bad.",
      author: "Cory House",
    ),
    Quote(
      text: "First, solve the problem. Then, write the code.",
      author: "John Johnson",
    ),
    Quote(
      text: "The future belongs to those who believe in the beauty of their dreams.",
      author: "Eleanor Roosevelt",
    ),
  ];

  @override
  void initState() {
    super.initState();
    _currentIndex = _random.nextInt(_quotes.length);
  }

  void _generateNewQuote() {
    if (_quotes.length <= 1) return;
    int newIndex;
    do {
      newIndex = _random.nextInt(_quotes.length);
    } while (newIndex == _currentIndex);

    setState(() {
      _currentIndex = newIndex;
    });
  }

  void _copyQuote() {
    final quote = _quotes[_currentIndex];
    Clipboard.setData(ClipboardData(text: '"${quote.text}" — ${quote.author}'));
    ScaffoldMessenger.of(context).showSnackBar(
      const SnackBar(
        content: Text('Quote copied to clipboard!'),
        duration: Duration(seconds: 2),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    final currentQuote = _quotes[_currentIndex];

    return Scaffold(
      backgroundColor: const Color(0xFFF4F7F6),
      appBar: AppBar(
        title: const Text(
          'Daily Inspiration',
          style: TextStyle(fontWeight: FontWeight.bold, letterSpacing: 0.5),
        ),
        centerTitle: true,
        backgroundColor: Colors.teal,
        foregroundColor: Colors.white,
        elevation: 0,
      ),
      body: Padding(
        padding: const EdgeInsets.all(24.0),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            AnimatedSwitcher(
              duration: const Duration(milliseconds: 350),
              transitionBuilder: (child, animation) {
                return FadeTransition(opacity: animation, child: child);
              },
              child: Container(
                key: ValueKey<int>(_currentIndex),
                width: double.infinity,
                padding: const EdgeInsets.symmetric(horizontal: 28, vertical: 36),
                decoration: BoxDecoration(
                  color: Colors.white,
                  borderRadius: BorderRadius.circular(24),
                  boxShadow: [
                    BoxShadow(
                      color: Colors.teal.withValues(alpha: 0.1),
                      blurRadius: 20,
                      offset: const Offset(0, 10),
                    ),
                  ],
                ),
                child: Column(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    Icon(
                      Icons.format_quote_rounded,
                      size: 48,
                      color: Colors.teal.shade300,
                    ),
                    const SizedBox(height: 16),
                    Text(
                      currentQuote.text,
                      textAlign: TextAlign.center,
                      style: const TextStyle(
                        fontSize: 22,
                        fontWeight: FontWeight.w500,
                        color: Color(0xFF1E293B),
                        height: 1.5,
                        fontStyle: FontStyle.italic,
                      ),
                    ),
                    const SizedBox(height: 24),
                    Divider(color: Colors.grey.shade200, thickness: 1.5, indent: 40, endIndent: 40),
                    const SizedBox(height: 16),
                    Text(
                      '— ${currentQuote.author}',
                      textAlign: TextAlign.center,
                      style: TextStyle(
                        fontSize: 16,
                        fontWeight: FontWeight.bold,
                        color: Colors.teal.shade700,
                        letterSpacing: 0.5,
                      ),
                    ),
                  ],
                ),
              ),
            ),
            const SizedBox(height: 36),
            Row(
              children: [
                Expanded(
                  flex: 3,
                  child: SizedBox(
                    height: 54,
                    child: FilledButton.icon(
                      onPressed: _generateNewQuote,
                      icon: const Icon(Icons.refresh_rounded),
                      label: const Text(
                        'New Quote',
                        style: TextStyle(fontSize: 16, fontWeight: FontWeight.w600),
                      ),
                      style: FilledButton.styleFrom(
                        backgroundColor: Colors.teal,
                        shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(16),
                        ),
                      ),
                    ),
                  ),
                ),
                const SizedBox(width: 12),
                SizedBox(
                  height: 54,
                  width: 54,
                  child: OutlinedButton(
                    onPressed: _copyQuote,
                    style: OutlinedButton.styleFrom(
                      padding: EdgeInsets.zero,
                      side: BorderSide(color: Colors.teal.shade300, width: 1.5),
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(16),
                      ),
                    ),
                    child: Icon(Icons.copy_rounded, color: Colors.teal.shade700),
                  ),
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }
}