import 'package:flutter/material.dart';

import '../core/app_theme.dart';

class ProbabilityRow extends StatelessWidget {
  final int digit;
  final double probability;
  final bool isPredicted;

  const ProbabilityRow({
    super.key,
    required this.digit,
    required this.probability,
    required this.isPredicted,
  });

  @override
  Widget build(BuildContext context) {
    final value = probability.clamp(0.0, 1.0).toDouble();

    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 7),
      child: Row(
        children: [
          SizedBox(
            width: 22,
            child: Text(
              '$digit',
              style: TextStyle(
                fontWeight: isPredicted ? FontWeight.bold : FontWeight.normal,
                color: AppTheme.dark,
              ),
            ),
          ),
          Expanded(
            child: ClipRRect(
              borderRadius: BorderRadius.circular(8),
              child: LinearProgressIndicator(
                value: value,
                minHeight: 8,
                backgroundColor: AppTheme.track,
                valueColor: AlwaysStoppedAnimation<Color>(
                  isPredicted ? AppTheme.primary : const Color(0xFFBFC3CC),
                ),
              ),
            ),
          ),
          SizedBox(
            width: 56,
            child: Text(
              '${(value * 100).toStringAsFixed(1)}%',
              textAlign: TextAlign.right,
              style: TextStyle(
                fontSize: 12,
                fontWeight: isPredicted ? FontWeight.bold : FontWeight.normal,
                color: AppTheme.dark,
              ),
            ),
          ),
        ],
      ),
    );
  }
}
