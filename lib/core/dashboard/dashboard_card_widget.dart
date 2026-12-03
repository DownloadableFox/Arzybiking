import 'package:flutter/widgets.dart';

import 'package:arzybiking/core/theme/app_theme.dart';

class DashboardCardStat {
  final String value;
  final String unit;

  const DashboardCardStat({required this.value, this.unit = ''});
}

class DashboardCard extends StatelessWidget {
  final String title;
  final String value;
  final String unit;
  final Map<String, DashboardCardStat> stats;

  const DashboardCard({
    super.key,
    required this.title,
    required this.value,
    required this.unit,
    this.stats = const {},
  });

  @override
  Widget build(BuildContext context) {
    final theme = AppTheme.of(context);

    return Container(
      padding: const EdgeInsets.all(16),
      alignment: Alignment.center,
      decoration: BoxDecoration(
        color: theme.surface,
        border: Border.all(color: theme.secondary, width: 1),
      ),
      child: FittedBox(
        fit: BoxFit.scaleDown,
        child: SizedBox(
          width: 260, // design width; content scales down from this if needed
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              Text(
                title,
                style: TextStyle(
                  color: theme.secondary,
                  fontSize: 12,
                  letterSpacing: 2,
                ),
              ),
              const SizedBox(height: 16),
              Text(
                value,
                style: TextStyle(
                  color: theme.primary,
                  fontSize: 64,
                  fontWeight: FontWeight.bold,
                ),
              ),
              Text(
                unit,
                style: TextStyle(color: theme.secondary, fontSize: 14),
              ),
              if (stats.isNotEmpty) ...[
                const SizedBox(height: 24),
                Container(height: 1, color: theme.secondary),
                const SizedBox(height: 16),
                ...stats.entries.map((entry) {
                  return Padding(
                    padding: const EdgeInsets.only(bottom: 12),
                    child: Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        Text(
                          entry.key,
                          style: TextStyle(
                            color: theme.secondary,
                            fontSize: 11,
                            letterSpacing: 1,
                          ),
                        ),
                        Flexible(
                          child: Text(
                            '${entry.value.value} ${entry.value.unit}'.trim(),
                            textAlign: TextAlign.end,
                            style: TextStyle(
                              color: theme.secondary,
                              fontSize: 14,
                            ),
                          ),
                        ),
                      ],
                    ),
                  );
                }),
              ],
            ],
          ),
        ),
      ),
    );
  }
}
