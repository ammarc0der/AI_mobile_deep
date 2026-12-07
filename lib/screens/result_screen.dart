import 'dart:typed_data';

import 'package:flutter/material.dart';

import '../core/app_theme.dart';
import '../models/digit_prediction.dart';
import '../widgets/probability_row.dart';

class ResultScreen extends StatelessWidget {
  final DigitPrediction prediction;
  final Uint8List imageBytes;

  const ResultScreen({
    super.key,
    required this.prediction,
    required this.imageBytes,
  });

  @override
  Widget build(BuildContext context) {
    final confidencePercent = prediction.confidence * 100;

    return Scaffold(
      appBar: AppBar(
        title: const Text(
          'Result',
          style: TextStyle(fontWeight: FontWeight.w700),
        ),
      ),
      body: SafeArea(
        child: Center(
          child: ConstrainedBox(
            constraints: const BoxConstraints(maxWidth: 460),
            child: SingleChildScrollView(
              padding: const EdgeInsets.fromLTRB(22, 12, 22, 24),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Container(
                    padding: const EdgeInsets.all(16),
                    decoration: BoxDecoration(
                      color: Colors.white,
                      borderRadius: BorderRadius.circular(22),
                      border: Border.all(color: const Color(0xFFEAECF0)),
                    ),
                    child: Row(
                      children: [
                        ClipRRect(
                          borderRadius: BorderRadius.circular(14),
                          child: Container(
                            width: 88,
                            height: 88,
                            color: AppTheme.dark,
                            padding: const EdgeInsets.all(5),
                            child: Image.memory(
                              imageBytes,
                              fit: BoxFit.contain,
                            ),
                          ),
                        ),
                        const SizedBox(width: 16),
                        Expanded(
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              const Text(
                                'PREDICTED DIGIT',
                                style: TextStyle(
                                  fontSize: 11,
                                  letterSpacing: 0.6,
                                  color: AppTheme.muted,
                                  fontWeight: FontWeight.w600,
                                ),
                              ),
                              Text(
                                '${prediction.digit}',
                                style: const TextStyle(
                                  fontSize: 54,
                                  height: 1.1,
                                  color: AppTheme.primary,
                                  fontWeight: FontWeight.w800,
                                ),
                              ),
                              Container(
                                padding: const EdgeInsets.symmetric(
                                  horizontal: 10,
                                  vertical: 5,
                                ),
                                decoration: BoxDecoration(
                                  color: const Color(0xFFDCFCE7),
                                  borderRadius: BorderRadius.circular(20),
                                ),
                                child: Text(
                                  '${confidencePercent.toStringAsFixed(1)}% confident',
                                  style: const TextStyle(
                                    fontSize: 11,
                                    color: Color(0xFF15803D),
                                    fontWeight: FontWeight.w600,
                                  ),
                                ),
                              ),
                            ],
                          ),
                        ),
                      ],
                    ),
                  ),
                  const SizedBox(height: 24),
                  const Text(
                    'Probability by digit',
                    style: TextStyle(
                      fontSize: 16,
                      fontWeight: FontWeight.w700,
                      color: AppTheme.dark,
                    ),
                  ),
                  const SizedBox(height: 10),
                  for (var digit = 0; digit < 10; digit++)
                    ProbabilityRow(
                      digit: digit,
                      probability: prediction.probabilities[digit],
                      isPredicted: digit == prediction.digit,
                    ),
                  const SizedBox(height: 22),
                  SizedBox(
                    width: double.infinity,
                    child: FilledButton.icon(
                      onPressed: () => Navigator.of(context).pop(),
                      icon: const Icon(Icons.add),
                      label: const Text('Upload another image'),
                      style: FilledButton.styleFrom(
                        backgroundColor: AppTheme.primary,
                        foregroundColor: Colors.white,
                        minimumSize: const Size(0, 52),
                        shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(14),
                        ),
                      ),
                    ),
                  ),
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }
}
