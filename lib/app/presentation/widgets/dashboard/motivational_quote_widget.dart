import 'dart:math';

import 'package:flutter/material.dart';
import 'package:taskflow_pro/app/config/constants.dart';

class MotivationalQuoteWidget extends StatelessWidget {
  const MotivationalQuoteWidget({super.key});

  @override
  Widget build(BuildContext context) {
    final quote = AppConstants
        .motivationalQuotes[Random().nextInt(AppConstants.motivationalQuotes.length)];
    return Card(
      child: Padding(
        padding: const EdgeInsets.all(16.0),
        child: Column(
          children: [
            Text(
              '"$quote"',
              style: Theme.of(context).textTheme.titleLarge,
              textAlign: TextAlign.center,
            ),
          ],
        ),
      ),
    );
  }
}
