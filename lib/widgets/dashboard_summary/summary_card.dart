import 'package:flutter/material.dart';
import 'summary_card_model.dart';

class SummaryCard extends StatefulWidget {
  final SummaryCardData data;

  const SummaryCard({super.key, required this.data});

  @override
  State<SummaryCard> createState() => _SummaryCardState();
}

class _SummaryCardState extends State<SummaryCard>
    with SingleTickerProviderStateMixin {
  late AnimationController _animationController;
  late Animation<double> _scaleAnimation;
  late Animation<double> _fadeAnimation;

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
    _fadeAnimation = Tween<double>(begin: 0.0, end: 1.0).animate(
      CurvedAnimation(parent: _animationController, curve: Curves.easeOut),
    );

    // Fade in animation on mount
    Future.delayed(const Duration(milliseconds: 50), () {
      if (mounted) {
        _animationController.forward();
      }
    });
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
          ? 12.0
          : isSM
          ? 14.0
          : isMD
          ? 16.0
          : 20.0,
    );

    final iconSize = isXS
        ? 20.0
        : isSM
        ? 22.0
        : isMD
        ? 24.0
        : 28.0;

    final metricStyle = isXS || isSM
        ? theme.textTheme.headlineSmall
        : theme.textTheme.headlineMedium;

    return FadeTransition(
      opacity: _fadeAnimation,
      child: ScaleTransition(
        scale: _scaleAnimation,
        child: GestureDetector(
          onTapDown: (_) => _animationController.reverse(),
          onTapUp: (_) {
            _animationController.forward();
            widget.data.onTap?.call();
          },
          onTapCancel: () => _animationController.forward(),
          child: Card(
            elevation: 2,
            shadowColor: colorScheme.shadow.withValues(alpha: 0.1),
            shape: RoundedRectangleBorder(
              borderRadius: BorderRadius.circular(16),
            ),
            child: Material(
              color: Colors.transparent,
              child: InkWell(
                onTap: widget.data.onTap,
                borderRadius: BorderRadius.circular(16),
                child: Container(
                  padding: cardPadding,
                  decoration: BoxDecoration(
                    borderRadius: BorderRadius.circular(16),
                    border: Border.all(
                      color: colorScheme.outline.withValues(alpha: 0.08),
                    ),
                  ),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      // Row 1: Title and optional badge/alert
                      Row(
                        mainAxisAlignment: MainAxisAlignment.spaceBetween,
                        children: [
                          Expanded(
                            child: Text(
                              widget.data.title,
                              style: theme.textTheme.titleSmall?.copyWith(
                                fontWeight: FontWeight.w600,
                                color: colorScheme.onSurface,
                              ),
                              overflow: TextOverflow.ellipsis,
                            ),
                          ),
                          _buildBadgeOrAlert(context, isRTL),
                        ],
                      ),
                      const SizedBox(height: 8),

                      // Row 2: Primary metric
                      Row(
                        children: [
                          if (widget.data.icon != null) ...[
                            Icon(
                              widget.data.icon,
                              size: iconSize,
                              color: _getMetricColor(colorScheme),
                            ),
                            const SizedBox(width: 8),
                          ],
                          Expanded(
                            child: Text(
                              widget.data.primaryMetric,
                              style: metricStyle?.copyWith(
                                fontWeight: FontWeight.bold,
                                color: _getMetricColor(colorScheme),
                              ),
                              overflow: TextOverflow.ellipsis,
                            ),
                          ),
                          if (widget.data.trend != null)
                            _buildTrendIcon(colorScheme),
                        ],
                      ),

                      // Row 3: Optional micro-chart or helper text
                      if (widget.data.hasChart ||
                          widget.data.helperText != null) ...[
                        const SizedBox(height: 8),
                        _buildBottomContent(context, screenWidth),
                      ],
                    ],
                  ),
                ),
              ),
            ),
          ),
        ),
      ),
    );
  }

  Widget _buildBadgeOrAlert(BuildContext context, bool isRTL) {
    final theme = Theme.of(context);
    final colorScheme = theme.colorScheme;

    if (widget.data.hasAlert) {
      return Container(
        width: 12,
        height: 12,
        decoration: BoxDecoration(
          color: colorScheme.error,
          shape: BoxShape.circle,
        ),
      );
    }

    if (widget.data.badgeText != null) {
      return Container(
        padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
        decoration: BoxDecoration(
          color: widget.data.badgeColor ?? colorScheme.surfaceContainerHighest,
          borderRadius: BorderRadius.circular(12),
        ),
        child: Text(
          widget.data.badgeText!,
          style: theme.textTheme.labelSmall?.copyWith(
            color: widget.data.badgeColor == Colors.amber
                ? Colors.black87
                : colorScheme.onSurface,
            fontWeight: FontWeight.w500,
          ),
        ),
      );
    }

    return const SizedBox.shrink();
  }

  Widget _buildTrendIcon(ColorScheme colorScheme) {
    IconData icon;
    Color color;

    switch (widget.data.trend!) {
      case TrendDirection.up:
        icon = Icons.trending_up;
        color = colorScheme.tertiary;
        break;
      case TrendDirection.down:
        icon = Icons.trending_down;
        color = colorScheme.error;
        break;
      case TrendDirection.neutral:
        icon = Icons.trending_flat;
        color = colorScheme.onSurfaceVariant;
        break;
    }

    return Icon(icon, size: 20, color: color);
  }

  Widget _buildBottomContent(BuildContext context, double screenWidth) {
    final theme = Theme.of(context);
    final colorScheme = theme.colorScheme;

    if (widget.data.helperText != null) {
      return Text(
        widget.data.helperText!,
        style: theme.textTheme.labelSmall?.copyWith(
          color: colorScheme.onSurfaceVariant,
        ),
        overflow: TextOverflow.ellipsis,
      );
    }

    if (widget.data.hasChart) {
      final chartHeight = screenWidth < 840 ? 28.0 : 36.0;
      return _buildMicroChart(colorScheme, chartHeight);
    }

    return const SizedBox.shrink();
  }

  Widget _buildMicroChart(ColorScheme colorScheme, double height) {
    // Simple micro-chart representation
    return Container(
      height: height,
      decoration: BoxDecoration(
        color: colorScheme.surfaceContainerLowest,
        borderRadius: BorderRadius.circular(4),
      ),
      child: Row(
        children: List.generate(8, (index) {
          final barHeight = (index + 1) * (height / 10) + (height * 0.2);
          return Expanded(
            child: Container(
              margin: const EdgeInsets.symmetric(horizontal: 1),
              child: Align(
                alignment: Alignment.bottomCenter,
                child: Container(
                  height: barHeight,
                  decoration: BoxDecoration(
                    color: _getMetricColor(colorScheme).withValues(alpha: 0.7),
                    borderRadius: BorderRadius.circular(1),
                  ),
                ),
              ),
            ),
          );
        }),
      ),
    );
  }

  Color _getMetricColor(ColorScheme colorScheme) {
    // Color semantics based on data context
    if (widget.data.title.toLowerCase().contains('occupancy')) {
      final occupancy =
          int.tryParse(widget.data.primaryMetric.replaceAll('%', '')) ?? 0;
      if (occupancy >= 80) return colorScheme.error;
      if (occupancy >= 60) return Colors.amber.shade700;
      return colorScheme.tertiary;
    }

    if (widget.data.hasAlert ||
        widget.data.title.toLowerCase().contains('help')) {
      return colorScheme.error;
    }

    if (widget.data.badgeColor == Colors.amber) {
      return Colors.amber.shade700;
    }

    return colorScheme.primary;
  }
}
