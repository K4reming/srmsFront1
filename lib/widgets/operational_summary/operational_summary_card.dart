import 'package:flutter/material.dart';
import 'operational_summary_model.dart';

class OperationalSummaryCard extends StatefulWidget {
  final OperationalCardData data;

  const OperationalSummaryCard({super.key, required this.data});

  @override
  State<OperationalSummaryCard> createState() => _OperationalSummaryCardState();
}

class _OperationalSummaryCardState extends State<OperationalSummaryCard>
    with SingleTickerProviderStateMixin {
  late AnimationController _animationController;
  late Animation<double> _scaleAnimation;

  @override
  void initState() {
    super.initState();
    _animationController = AnimationController(
      duration: const Duration(milliseconds: 150),
      vsync: this,
    );
    _scaleAnimation = Tween<double>(begin: 1.0, end: 0.98).animate(
      CurvedAnimation(parent: _animationController, curve: Curves.easeInOut),
    );
  }

  @override
  void dispose() {
    _animationController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final colorScheme = theme.colorScheme;
    final isRTL = Directionality.of(context) == TextDirection.rtl;
    final screenWidth = MediaQuery.of(context).size.width;

    // Responsive sizing
    final isXS = screenWidth < 600;
    final isSM = screenWidth >= 600 && screenWidth < 840;
    final isMD = screenWidth >= 840 && screenWidth < 1200;

    final cardPadding = EdgeInsets.all(
      isXS
          ? 4.0 // Further reduced from 8.0
          : isSM
          ? 6.0 // Further reduced from 10.0
          : isMD
          ? 8.0 // Further reduced from 12.0
          : 10.0, // Further reduced from 14.0
    );

    final iconSize = isXS
        ? 14.0 // Further reduced from 16.0
        : isSM
        ? 16.0 // Further reduced from 18.0
        : isMD
        ? 18.0 // Further reduced from 20.0
        : 20.0; // Further reduced from 22.0

    return ScaleTransition(
      scale: _scaleAnimation,
      child: GestureDetector(
        onTapDown: (_) => _animationController.reverse(),
        onTapUp: (_) {
          _animationController.forward();
          widget.data.onTap?.call();
        },
        onTapCancel: () => _animationController.forward(),
        child: Card(
          elevation: 1, // Reduced from 2
          shadowColor: colorScheme.shadow.withValues(alpha: 0.1),
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(12), // Reduced from 16
          ),
          child: Material(
            color: Colors.transparent,
            child: InkWell(
              onTap: widget.data.onTap,
              borderRadius: BorderRadius.circular(12), // Reduced from 16
              child: Container(
                constraints: const BoxConstraints(
                  minHeight: 48,
                ), // Ensure tap target
                padding: cardPadding,
                decoration: BoxDecoration(
                  borderRadius: BorderRadius.circular(12), // Reduced from 16
                  border: Border.all(
                    color: colorScheme.outline.withValues(alpha: 0.08),
                  ),
                ),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    // Row 1: Icon, Title and optional alert/badge
                    Row(
                      children: [
                        Stack(
                          children: [
                            Icon(
                              widget.data.icon,
                              size: iconSize,
                              color: _getIconColor(colorScheme),
                            ),
                            if (widget.data.hasAlert)
                              Positioned(
                                right: isRTL ? null : 0,
                                left: isRTL ? 0 : null,
                                top: 0,
                                child: Container(
                                  width: 8,
                                  height: 8,
                                  decoration: BoxDecoration(
                                    color: colorScheme.error,
                                    shape: BoxShape.circle,
                                  ),
                                ),
                              ),
                            if (widget.data.hasBadge)
                              Positioned(
                                right: isRTL ? null : -2,
                                left: isRTL ? -2 : null,
                                top: -2,
                                child: Container(
                                  padding: const EdgeInsets.all(4),
                                  decoration: BoxDecoration(
                                    color: colorScheme.primary,
                                    shape: BoxShape.circle,
                                  ),
                                  child: Icon(
                                    Icons.notifications,
                                    size: 8,
                                    color: colorScheme.onPrimary,
                                  ),
                                ),
                              ),
                          ],
                        ),
                        const SizedBox(width: 4), // Further reduced from 6
                        Expanded(
                          child: Text(
                            widget.data.title,
                            style: theme.textTheme.labelMedium?.copyWith(
                              // Changed from labelLarge for smaller text
                              fontWeight: FontWeight.w600,
                              color: colorScheme.onSurface,
                            ),
                            overflow: TextOverflow.ellipsis,
                          ),
                        ),
                      ],
                    ),
                    const SizedBox(height: 2), // Further reduced from 4
                    // Row 2: Primary metric
                    Text(
                      widget.data.primaryMetric,
                      style: theme.textTheme.titleLarge?.copyWith(
                        // Changed from headlineSmall for smaller text
                        fontWeight: FontWeight.bold,
                        color: _getMetricColor(colorScheme),
                      ),
                    ),

                    // Row 3: Optional progress bar
                    if (widget.data.hasProgressBar &&
                        widget.data.progressValue != null) ...[
                      const SizedBox(height: 2), // Further reduced from 4
                      _buildProgressBar(colorScheme),
                    ],
                  ],
                ),
              ),
            ),
          ),
        ),
      ),
    );
  }

  Widget _buildProgressBar(ColorScheme colorScheme) {
    final progress = widget.data.progressValue!;
    Color progressColor;

    // Color thresholds for occupied tables
    if (progress <= 0.5) {
      progressColor = colorScheme.tertiary; // Green
    } else if (progress <= 0.8) {
      progressColor = Colors.amber.shade700; // Amber
    } else {
      progressColor = colorScheme.error; // Red
    }

    return Container(
      height: 3, // Reduced from 4
      decoration: BoxDecoration(
        color: colorScheme.surfaceContainerHighest,
        borderRadius: BorderRadius.circular(1.5), // Adjusted for smaller height
      ),
      child: FractionallySizedBox(
        alignment: AlignmentDirectional.centerStart,
        widthFactor: progress,
        child: Container(
          decoration: BoxDecoration(
            color: progressColor,
            borderRadius: BorderRadius.circular(
              1.5,
            ), // Adjusted for smaller height
          ),
        ),
      ),
    );
  }

  Color _getIconColor(ColorScheme colorScheme) {
    if (widget.data.hasAlert) return colorScheme.error;
    if (widget.data.hasBadge) return colorScheme.primary;
    return colorScheme.primary;
  }

  Color _getMetricColor(ColorScheme colorScheme) {
    if (widget.data.hasAlert) return colorScheme.error;

    // For occupied tables, match progress bar color
    if (widget.data.hasProgressBar && widget.data.progressValue != null) {
      final progress = widget.data.progressValue!;
      if (progress <= 0.5) return colorScheme.tertiary;
      if (progress <= 0.8) return Colors.amber.shade700;
      return colorScheme.error;
    }

    return colorScheme.primary;
  }
}
