import 'package:flutter/material.dart';
import 'package:flutter_animate/flutter_animate.dart';

class SuggestionButtons extends StatelessWidget {
  final List<String> suggestions;
  final Function(String) onSuggestionSelected;

  const SuggestionButtons({
    super.key,
    required this.suggestions,
    required this.onSuggestionSelected,
  });

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final colorScheme = theme.colorScheme;
    final isWide = MediaQuery.of(context).size.width >= 900;

    if (suggestions.isEmpty) return const SizedBox.shrink();

    return Container(
          margin: EdgeInsets.only(
            left: isWide ? 100 : 16,
            right: isWide ? 100 : 16,
            top: 8,
            bottom: 16,
          ),
          child: Wrap(
            spacing: 8,
            runSpacing: 8,
            children: suggestions.map((suggestion) {
              return _buildSuggestionButton(context, suggestion, colorScheme);
            }).toList(),
          ),
        )
        .animate()
        .fadeIn(duration: 400.ms)
        .slideY(
          begin: 0.2,
          end: 0,
          duration: 400.ms,
          curve: Curves.easeOutCubic,
        );
  }

  Widget _buildSuggestionButton(
    BuildContext context,
    String suggestion,
    ColorScheme colorScheme,
  ) {
    return Material(
      color: Colors.transparent,
      child: InkWell(
        onTap: () => onSuggestionSelected(suggestion),
        borderRadius: BorderRadius.circular(20),
        child: Container(
          padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 10),
          decoration: BoxDecoration(
            color: colorScheme.surface,
            borderRadius: BorderRadius.circular(20),
            border: Border.all(
              color: colorScheme.outline.withValues(alpha: 0.3),
              width: 1,
            ),
            boxShadow: [
              BoxShadow(
                color: Colors.black.withValues(alpha: 0.05),
                blurRadius: 4,
                offset: const Offset(0, 1),
              ),
            ],
          ),
          child: Text(
            suggestion,
            style: Theme.of(context).textTheme.bodyMedium?.copyWith(
              color: colorScheme.onSurface,
              fontWeight: FontWeight.w500,
            ),
          ),
        ),
      ),
    ).animate().scale(
      begin: const Offset(0.8, 0.8),
      end: const Offset(1, 1),
      duration: 300.ms,
      curve: Curves.easeOutBack,
    );
  }
}

class DefaultSuggestions {
  static const List<String> suggestions = [
    'Quelles études après le bac ?',
    'Comment choisir ma filière ?',
    'Quels métiers pour moi ?',
    'Comment réussir mon orientation ?',
    'Quelles sont les formations disponibles ?',
    'Comment préparer mon avenir ?',
  ];
}

