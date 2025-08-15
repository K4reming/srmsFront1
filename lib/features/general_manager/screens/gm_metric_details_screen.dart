import 'package:flutter/material.dart';
import 'package:fl_chart/fl_chart.dart';

enum ChartType { line, bar, donut }

class GMMetricDetailsScreen extends StatefulWidget {
  final String title;
  final String value;
  final ChartType chartType;
  final String period;

  const GMMetricDetailsScreen({
    super.key,
    required this.title,
    required this.value,
    required this.chartType,
    required this.period,
  });

  @override
  State<GMMetricDetailsScreen> createState() => _GMMetricDetailsScreenState();
}

class _GMMetricDetailsScreenState extends State<GMMetricDetailsScreen> {
  String selectedPeriod = '7d';

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final colorScheme = theme.colorScheme;

    return Scaffold(
      appBar: AppBar(
        title: Text(widget.title),
        backgroundColor: colorScheme.primaryContainer,
        foregroundColor: colorScheme.onPrimaryContainer,
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(16),
        child: Column(
          children: [
            // Value Display
            Container(
              width: double.infinity,
              padding: const EdgeInsets.all(24),
              decoration: BoxDecoration(
                gradient: LinearGradient(
                  begin: Alignment.topLeft,
                  end: Alignment.bottomRight,
                  colors: [
                    colorScheme.primaryContainer,
                    colorScheme.primaryContainer.withValues(alpha: 0.7),
                  ],
                ),
                borderRadius: BorderRadius.circular(20),
                boxShadow: [
                  BoxShadow(
                    color: colorScheme.shadow.withValues(alpha: 0.1),
                    blurRadius: 10,
                    offset: const Offset(0, 4),
                  ),
                ],
              ),
              child: Column(
                children: [
                  Text(
                    widget.value,
                    style: theme.textTheme.displayMedium?.copyWith(
                      fontWeight: FontWeight.bold,
                      color: colorScheme.onPrimaryContainer,
                    ),
                  ),
                  Text(
                    widget.period,
                    style: theme.textTheme.titleMedium?.copyWith(
                      color: colorScheme.onPrimaryContainer.withValues(
                        alpha: 0.8,
                      ),
                    ),
                  ),
                ],
              ),
            ),

            const SizedBox(height: 24),

            // Filter Chips
            Container(
              padding: const EdgeInsets.all(16),
              decoration: BoxDecoration(
                color: colorScheme.surface,
                borderRadius: BorderRadius.circular(16),
                boxShadow: [
                  BoxShadow(
                    color: colorScheme.shadow.withValues(alpha: 0.05),
                    blurRadius: 6,
                    offset: const Offset(0, 2),
                  ),
                ],
              ),
              child: Row(
                mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                children: [
                  _buildFilterChip('7d', '7 Days'),
                  _buildFilterChip('14d', '14 Days'),
                  _buildFilterChip('30d', '30 Days'),
                ],
              ),
            ),

            const SizedBox(height: 24),

            // Chart(s) - Special handling for dishes to show two separate charts
            if (widget.title.contains('Most') && widget.title.contains('Least'))
              ..._buildDishesCharts(colorScheme, theme)
            else
              Container(
                padding: const EdgeInsets.all(20),
                decoration: BoxDecoration(
                  color: colorScheme.surface,
                  borderRadius: BorderRadius.circular(16),
                  boxShadow: [
                    BoxShadow(
                      color: colorScheme.shadow.withValues(alpha: 0.1),
                      blurRadius: 8,
                      offset: const Offset(0, 2),
                    ),
                  ],
                ),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      '${widget.title} Trend',
                      style: theme.textTheme.titleLarge?.copyWith(
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                    const SizedBox(height: 20),
                    SizedBox(height: 250, child: _buildChart()),
                  ],
                ),
              ),

            const SizedBox(height: 24),

            // Additional Insights
            _buildInsightsCard(colorScheme),

            // Special handling for reorder suggestion
            if (widget.title.contains('Forecast'))
              _buildReorderSuggestion(colorScheme),
          ],
        ),
      ),
    );
  }

  Widget _buildFilterChip(String value, String label) {
    final isSelected = selectedPeriod == value;
    return FilterChip(
      label: Text(label),
      selected: isSelected,
      onSelected: (selected) {
        if (selected) {
          setState(() {
            selectedPeriod = value;
          });
        }
      },
      selectedColor: Theme.of(
        context,
      ).colorScheme.primary.withValues(alpha: 0.2),
      checkmarkColor: Theme.of(context).colorScheme.primary,
      labelStyle: TextStyle(
        color: isSelected ? Theme.of(context).colorScheme.primary : null,
        fontWeight: isSelected ? FontWeight.bold : null,
      ),
    );
  }

  List<Widget> _buildDishesCharts(ColorScheme colorScheme, ThemeData theme) {
    return [
      // Most Ordered Dishes Chart
      Container(
        padding: const EdgeInsets.all(20),
        decoration: BoxDecoration(
          color: colorScheme.surface,
          borderRadius: BorderRadius.circular(16),
          boxShadow: [
            BoxShadow(
              color: colorScheme.shadow.withValues(alpha: 0.1),
              blurRadius: 8,
              offset: const Offset(0, 2),
            ),
          ],
        ),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(
              children: [
                Icon(Icons.trending_up, color: Colors.green, size: 20),
                const SizedBox(width: 8),
                Text(
                  'Most Ordered Dishes',
                  style: theme.textTheme.titleLarge?.copyWith(
                    fontWeight: FontWeight.bold,
                    color: Colors.green,
                  ),
                ),
              ],
            ),
            const SizedBox(height: 20),
            SizedBox(height: 250, child: _buildMostOrderedChart()),
            const SizedBox(height: 12),

            // Most ordered data summary
            Container(
              padding: const EdgeInsets.all(12),
              decoration: BoxDecoration(
                color: Colors.green.withValues(alpha: 0.1),
                borderRadius: BorderRadius.circular(8),
              ),
              child: Row(
                mainAxisAlignment: MainAxisAlignment.spaceAround,
                children: [
                  _buildDishStat('Pizza', '145 orders', Colors.green),
                  _buildDishStat('Pasta', '132 orders', Colors.green),
                  _buildDishStat('Burger', '98 orders', Colors.green),
                  _buildDishStat('Salad', '87 orders', Colors.green),
                ],
              ),
            ),
          ],
        ),
      ),

      const SizedBox(height: 20),

      // Least Ordered Dishes Chart
      Container(
        padding: const EdgeInsets.all(20),
        decoration: BoxDecoration(
          color: colorScheme.surface,
          borderRadius: BorderRadius.circular(16),
          boxShadow: [
            BoxShadow(
              color: colorScheme.shadow.withValues(alpha: 0.1),
              blurRadius: 8,
              offset: const Offset(0, 2),
            ),
          ],
        ),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(
              children: [
                Icon(Icons.trending_down, color: Colors.red, size: 20),
                const SizedBox(width: 8),
                Text(
                  'Least Ordered Dishes',
                  style: theme.textTheme.titleLarge?.copyWith(
                    fontWeight: FontWeight.bold,
                    color: Colors.red,
                  ),
                ),
              ],
            ),
            const SizedBox(height: 20),
            SizedBox(height: 250, child: _buildLeastOrderedChart()),
            const SizedBox(height: 12),

            // Least ordered data summary
            Container(
              padding: const EdgeInsets.all(12),
              decoration: BoxDecoration(
                color: Colors.red.withValues(alpha: 0.1),
                borderRadius: BorderRadius.circular(8),
              ),
              child: Row(
                mainAxisAlignment: MainAxisAlignment.spaceAround,
                children: [
                  _buildDishStat('Soup', '12 orders', Colors.red),
                  _buildDishStat('Fish', '8 orders', Colors.red),
                  _buildDishStat('Steak', '15 orders', Colors.red),
                  _buildDishStat('Dessert', '5 orders', Colors.red),
                ],
              ),
            ),
          ],
        ),
      ),
    ];
  }

  Widget _buildChart() {
    switch (widget.chartType) {
      case ChartType.line:
        return _buildLineChart();
      case ChartType.bar:
        return _buildBarChart();
      case ChartType.donut:
        return _buildDonutChart();
    }
  }

  Widget _buildLineChart() {
    return LineChart(
      LineChartData(
        gridData: FlGridData(
          show: true,
          drawVerticalLine: false,
          horizontalInterval: _getLineChartInterval(),
          getDrawingHorizontalLine: (value) => FlLine(
            color: Theme.of(context).colorScheme.outline.withValues(alpha: 0.2),
            strokeWidth: 1,
          ),
        ),
        titlesData: FlTitlesData(
          leftTitles: AxisTitles(
            sideTitles: SideTitles(
              showTitles: true,
              getTitlesWidget: (value, meta) => Text(
                _formatLeftTitle(value),
                style: TextStyle(
                  fontSize: 10,
                  color: Theme.of(context).colorScheme.onSurfaceVariant,
                ),
              ),
            ),
          ),
          bottomTitles: AxisTitles(
            sideTitles: SideTitles(
              showTitles: true,
              getTitlesWidget: (value, meta) => Text(
                _getBottomTitle(value.toInt()),
                style: TextStyle(
                  fontSize: 10,
                  color: Theme.of(context).colorScheme.onSurfaceVariant,
                ),
              ),
            ),
          ),
          topTitles: const AxisTitles(
            sideTitles: SideTitles(showTitles: false),
          ),
          rightTitles: const AxisTitles(
            sideTitles: SideTitles(showTitles: false),
          ),
        ),
        borderData: FlBorderData(show: false),
        lineBarsData: [
          LineChartBarData(
            spots: _getLineChartData(),
            isCurved: true,
            gradient: LinearGradient(
              colors: widget.title.contains('Return')
                  ? [Colors.teal, Colors.teal.withValues(alpha: 0.3)]
                  : widget.title.contains('Bills')
                  ? [Colors.cyan, Colors.cyan.withValues(alpha: 0.3)]
                  : [
                      Theme.of(context).colorScheme.primary,
                      Theme.of(
                        context,
                      ).colorScheme.primary.withValues(alpha: 0.3),
                    ],
            ),
            barWidth:
                widget.title.contains('Return') ||
                    widget.title.contains('Bills')
                ? 4
                : 3,
            dotData: FlDotData(
              show: true,
              getDotPainter: (spot, percent, barData, index) =>
                  FlDotCirclePainter(
                    radius:
                        widget.title.contains('Return') ||
                            widget.title.contains('Bills')
                        ? 5
                        : 4,
                    color: widget.title.contains('Return')
                        ? Colors.teal
                        : widget.title.contains('Bills')
                        ? Colors.cyan
                        : Theme.of(context).colorScheme.primary,
                    strokeWidth: 2,
                    strokeColor: Colors.white,
                  ),
            ),
            belowBarData: BarAreaData(
              show: true,
              gradient: LinearGradient(
                begin: Alignment.topCenter,
                end: Alignment.bottomCenter,
                colors: widget.title.contains('Return')
                    ? [
                        Colors.teal.withValues(alpha: 0.3),
                        Colors.teal.withValues(alpha: 0.1),
                      ]
                    : widget.title.contains('Bills')
                    ? [
                        Colors.cyan.withValues(alpha: 0.3),
                        Colors.cyan.withValues(alpha: 0.1),
                      ]
                    : [
                        Theme.of(
                          context,
                        ).colorScheme.primary.withValues(alpha: 0.2),
                        Theme.of(
                          context,
                        ).colorScheme.primary.withValues(alpha: 0.05),
                      ],
              ),
            ),
          ),
        ],
        minY: 0,
        maxY: _getLineChartMaxY(),
      ),
    );
  }

  Widget _buildBarChart() {
    return BarChart(
      BarChartData(
        alignment: BarChartAlignment.spaceAround,
        maxY: _getBarChartMaxY(),
        barTouchData: BarTouchData(enabled: false),
        titlesData: FlTitlesData(
          leftTitles: AxisTitles(
            sideTitles: SideTitles(
              showTitles: true,
              getTitlesWidget: (value, meta) => Text(
                _formatLeftTitle(value),
                style: TextStyle(
                  fontSize: 10,
                  color: Theme.of(context).colorScheme.onSurfaceVariant,
                ),
              ),
            ),
          ),
          bottomTitles: AxisTitles(
            sideTitles: SideTitles(
              showTitles: true,
              getTitlesWidget: (value, meta) => Text(
                _getBottomTitle(value.toInt()),
                style: TextStyle(
                  fontSize: 10,
                  color: Theme.of(context).colorScheme.onSurfaceVariant,
                ),
              ),
            ),
          ),
          topTitles: const AxisTitles(
            sideTitles: SideTitles(showTitles: false),
          ),
          rightTitles: const AxisTitles(
            sideTitles: SideTitles(showTitles: false),
          ),
        ),
        borderData: FlBorderData(show: false),
        barGroups: _getBarChartData(),
        gridData: FlGridData(
          show: true,
          drawVerticalLine: false,
          horizontalInterval: _getBarChartInterval(),
          getDrawingHorizontalLine: (value) => FlLine(
            color: Theme.of(context).colorScheme.outline.withValues(alpha: 0.2),
            strokeWidth: 1,
          ),
        ),
      ),
    );
  }

  Widget _buildDonutChart() {
    return Stack(
      alignment: Alignment.center,
      children: [
        PieChart(
          PieChartData(
            sectionsSpace: 2,
            centerSpaceRadius: 60,
            sections: _getDonutChartData(),
          ),
        ),
        Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            Text(
              widget.value,
              style: Theme.of(context).textTheme.headlineMedium?.copyWith(
                fontWeight: FontWeight.bold,
                color: Theme.of(context).colorScheme.primary,
              ),
            ),
            Text(
              'Current',
              style: Theme.of(context).textTheme.bodyMedium?.copyWith(
                color: Theme.of(context).colorScheme.onSurfaceVariant,
              ),
            ),
          ],
        ),
      ],
    );
  }

  Widget _buildMostOrderedChart() {
    return BarChart(
      BarChartData(
        alignment: BarChartAlignment.spaceAround,
        maxY: 150,
        barTouchData: BarTouchData(enabled: false),
        titlesData: FlTitlesData(
          leftTitles: AxisTitles(
            sideTitles: SideTitles(
              showTitles: true,
              getTitlesWidget: (value, meta) => Text(
                '${value.toInt()}',
                style: TextStyle(
                  fontSize: 10,
                  color: Theme.of(context).colorScheme.onSurfaceVariant,
                ),
              ),
            ),
          ),
          bottomTitles: AxisTitles(
            sideTitles: SideTitles(
              showTitles: true,
              getTitlesWidget: (value, meta) {
                final dishes = ['Pizza', 'Pasta', 'Burger', 'Salad'];
                return Text(
                  dishes[value.toInt() % dishes.length],
                  style: TextStyle(
                    fontSize: 10,
                    color: Theme.of(context).colorScheme.onSurfaceVariant,
                  ),
                );
              },
            ),
          ),
          topTitles: const AxisTitles(
            sideTitles: SideTitles(showTitles: false),
          ),
          rightTitles: const AxisTitles(
            sideTitles: SideTitles(showTitles: false),
          ),
        ),
        borderData: FlBorderData(show: false),
        barGroups: [
          BarChartGroupData(
            x: 0,
            barRods: [
              BarChartRodData(toY: 145, color: Colors.green, width: 25),
            ],
          ),
          BarChartGroupData(
            x: 1,
            barRods: [
              BarChartRodData(toY: 132, color: Colors.green, width: 25),
            ],
          ),
          BarChartGroupData(
            x: 2,
            barRods: [BarChartRodData(toY: 98, color: Colors.green, width: 25)],
          ),
          BarChartGroupData(
            x: 3,
            barRods: [BarChartRodData(toY: 87, color: Colors.green, width: 25)],
          ),
        ],
        gridData: FlGridData(
          show: true,
          drawVerticalLine: false,
          horizontalInterval: 30,
          getDrawingHorizontalLine: (value) => FlLine(
            color: Theme.of(context).colorScheme.outline.withValues(alpha: 0.2),
            strokeWidth: 1,
          ),
        ),
      ),
    );
  }

  Widget _buildLeastOrderedChart() {
    return BarChart(
      BarChartData(
        alignment: BarChartAlignment.spaceAround,
        maxY: 50,
        barTouchData: BarTouchData(enabled: false),
        titlesData: FlTitlesData(
          leftTitles: AxisTitles(
            sideTitles: SideTitles(
              showTitles: true,
              getTitlesWidget: (value, meta) => Text(
                '${value.toInt()}',
                style: TextStyle(
                  fontSize: 10,
                  color: Theme.of(context).colorScheme.onSurfaceVariant,
                ),
              ),
            ),
          ),
          bottomTitles: AxisTitles(
            sideTitles: SideTitles(
              showTitles: true,
              getTitlesWidget: (value, meta) {
                final dishes = ['Soup', 'Fish', 'Steak', 'Dessert'];
                return Text(
                  dishes[value.toInt() % dishes.length],
                  style: TextStyle(
                    fontSize: 10,
                    color: Theme.of(context).colorScheme.onSurfaceVariant,
                  ),
                );
              },
            ),
          ),
          topTitles: const AxisTitles(
            sideTitles: SideTitles(showTitles: false),
          ),
          rightTitles: const AxisTitles(
            sideTitles: SideTitles(showTitles: false),
          ),
        ),
        borderData: FlBorderData(show: false),
        barGroups: [
          BarChartGroupData(
            x: 0,
            barRods: [BarChartRodData(toY: 12, color: Colors.red, width: 25)],
          ),
          BarChartGroupData(
            x: 1,
            barRods: [BarChartRodData(toY: 8, color: Colors.red, width: 25)],
          ),
          BarChartGroupData(
            x: 2,
            barRods: [BarChartRodData(toY: 15, color: Colors.red, width: 25)],
          ),
          BarChartGroupData(
            x: 3,
            barRods: [BarChartRodData(toY: 5, color: Colors.red, width: 25)],
          ),
        ],
        gridData: FlGridData(
          show: true,
          drawVerticalLine: false,
          horizontalInterval: 10,
          getDrawingHorizontalLine: (value) => FlLine(
            color: Theme.of(context).colorScheme.outline.withValues(alpha: 0.2),
            strokeWidth: 1,
          ),
        ),
      ),
    );
  }

  Widget _buildInsightsCard(ColorScheme colorScheme) {
    return Container(
      padding: const EdgeInsets.all(20),
      decoration: BoxDecoration(
        color: colorScheme.surface,
        borderRadius: BorderRadius.circular(16),
        boxShadow: [
          BoxShadow(
            color: colorScheme.shadow.withValues(alpha: 0.1),
            blurRadius: 8,
            offset: const Offset(0, 2),
          ),
        ],
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            'Key Insights',
            style: Theme.of(
              context,
            ).textTheme.titleLarge?.copyWith(fontWeight: FontWeight.bold),
          ),
          const SizedBox(height: 16),
          ..._getInsights()
              .map(
                (insight) => Padding(
                  padding: const EdgeInsets.symmetric(vertical: 4),
                  child: Row(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Container(
                        width: 6,
                        height: 6,
                        margin: const EdgeInsets.only(top: 6, right: 12),
                        decoration: BoxDecoration(
                          color: colorScheme.primary,
                          shape: BoxShape.circle,
                        ),
                      ),
                      Expanded(
                        child: Text(
                          insight,
                          style: const TextStyle(height: 1.5),
                        ),
                      ),
                    ],
                  ),
                ),
              )
              .toList(),
        ],
      ),
    );
  }

  Widget _buildReorderSuggestion(ColorScheme colorScheme) {
    return Container(
      margin: const EdgeInsets.only(top: 16),
      padding: const EdgeInsets.all(20),
      decoration: BoxDecoration(
        gradient: LinearGradient(
          begin: Alignment.topLeft,
          end: Alignment.bottomRight,
          colors: [
            Colors.amber.withValues(alpha: 0.1),
            Colors.orange.withValues(alpha: 0.1),
          ],
        ),
        borderRadius: BorderRadius.circular(16),
        border: Border.all(
          color: Colors.orange.withValues(alpha: 0.3),
          width: 1,
        ),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              Icon(Icons.warning_amber_rounded, color: Colors.orange),
              const SizedBox(width: 8),
              Text(
                'Reorder Suggestion',
                style: Theme.of(context).textTheme.titleMedium?.copyWith(
                  fontWeight: FontWeight.bold,
                  color: Colors.orange,
                ),
              ),
            ],
          ),
          const SizedBox(height: 12),
          Text(
            'Suggested reorder qty: 250 units of fresh ingredients',
            style: Theme.of(
              context,
            ).textTheme.bodyLarge?.copyWith(fontWeight: FontWeight.w500),
          ),
          const SizedBox(height: 8),
          Text(
            'Based on current occupancy forecast and historical consumption patterns.',
            style: Theme.of(context).textTheme.bodyMedium?.copyWith(
              color: colorScheme.onSurfaceVariant,
            ),
          ),
        ],
      ),
    );
  }

  // Data generation methods
  List<FlSpot> _getLineChartData() {
    if (widget.title.contains('Guest Spend')) {
      return const [
        FlSpot(0, 42),
        FlSpot(1, 44),
        FlSpot(2, 43),
        FlSpot(3, 45),
        FlSpot(4, 47),
        FlSpot(5, 46),
        FlSpot(6, 45.2),
      ];
    } else if (widget.title.contains('Forecast')) {
      return const [
        FlSpot(0, 65),
        FlSpot(1, 68),
        FlSpot(2, 70),
        FlSpot(3, 72),
        FlSpot(4, 74),
        FlSpot(5, 71),
        FlSpot(6, 72),
      ];
    } else if (widget.title.contains('Return')) {
      return const [
        FlSpot(0, 62),
        FlSpot(1, 65),
        FlSpot(2, 68),
        FlSpot(3, 66),
        FlSpot(4, 70),
        FlSpot(5, 72),
        FlSpot(6, 68),
      ];
    } else if (widget.title.contains('Bills')) {
      return const [
        FlSpot(0, 98),
        FlSpot(1, 115),
        FlSpot(2, 127),
        FlSpot(3, 134),
        FlSpot(4, 142),
        FlSpot(5, 138),
        FlSpot(6, 127),
      ];
    } else {
      return const [
        FlSpot(0, 40),
        FlSpot(1, 42),
        FlSpot(2, 45),
        FlSpot(3, 43),
        FlSpot(4, 46),
        FlSpot(5, 44),
        FlSpot(6, 45),
      ];
    }
  }

  List<BarChartGroupData> _getBarChartData() {
    if (widget.title.contains('Most')) {
      return [
        BarChartGroupData(
          x: 0,
          barRods: [BarChartRodData(toY: 145, color: Colors.green, width: 20)],
        ),
        BarChartGroupData(
          x: 1,
          barRods: [BarChartRodData(toY: 132, color: Colors.blue, width: 20)],
        ),
        BarChartGroupData(
          x: 2,
          barRods: [BarChartRodData(toY: 98, color: Colors.orange, width: 20)],
        ),
        BarChartGroupData(
          x: 3,
          barRods: [BarChartRodData(toY: 45, color: Colors.red, width: 20)],
        ),
      ];
    } else if (widget.title.contains('Return')) {
      return [
        BarChartGroupData(
          x: 0,
          barRods: [
            BarChartRodData(
              toY: 65,
              color: Theme.of(context).colorScheme.primary,
              width: 25,
            ),
          ],
        ),
        BarChartGroupData(
          x: 1,
          barRods: [
            BarChartRodData(
              toY: 68,
              color: Theme.of(context).colorScheme.primary,
              width: 25,
            ),
          ],
        ),
        BarChartGroupData(
          x: 2,
          barRods: [
            BarChartRodData(
              toY: 70,
              color: Theme.of(context).colorScheme.primary,
              width: 25,
            ),
          ],
        ),
        BarChartGroupData(
          x: 3,
          barRods: [
            BarChartRodData(
              toY: 68,
              color: Theme.of(context).colorScheme.primary,
              width: 25,
            ),
          ],
        ),
      ];
    } else {
      return [
        BarChartGroupData(
          x: 0,
          barRods: [
            BarChartRodData(
              toY: 85,
              color: Theme.of(context).colorScheme.primary,
              width: 25,
            ),
          ],
        ),
        BarChartGroupData(
          x: 1,
          barRods: [
            BarChartRodData(
              toY: 92,
              color: Theme.of(context).colorScheme.primary,
              width: 25,
            ),
          ],
        ),
        BarChartGroupData(
          x: 2,
          barRods: [
            BarChartRodData(
              toY: 78,
              color: Theme.of(context).colorScheme.primary,
              width: 25,
            ),
          ],
        ),
        BarChartGroupData(
          x: 3,
          barRods: [
            BarChartRodData(
              toY: 88,
              color: Theme.of(context).colorScheme.primary,
              width: 25,
            ),
          ],
        ),
      ];
    }
  }

  List<PieChartSectionData> _getDonutChartData() {
    if (widget.title.contains('Occupancy')) {
      return [
        PieChartSectionData(
          value: 65,
          color: Colors.green,
          radius: 50,
          showTitle: false,
        ),
        PieChartSectionData(
          value: 35,
          color: Theme.of(context).colorScheme.surfaceContainerHighest,
          radius: 50,
          showTitle: false,
        ),
      ];
    } else if (widget.title.contains('Material')) {
      return [
        PieChartSectionData(
          value: 85,
          color: Colors.brown,
          radius: 50,
          showTitle: false,
        ),
        PieChartSectionData(
          value: 15,
          color: Theme.of(context).colorScheme.surfaceContainerHighest,
          radius: 50,
          showTitle: false,
        ),
      ];
    } else {
      return [
        PieChartSectionData(
          value: 75,
          color: Colors.orange,
          radius: 50,
          showTitle: false,
        ),
        PieChartSectionData(
          value: 25,
          color: Theme.of(context).colorScheme.surfaceContainerHighest,
          radius: 50,
          showTitle: false,
        ),
      ];
    }
  }

  List<String> _getInsights() {
    if (widget.title.contains('Guest Spend')) {
      return [
        'Average spend increased by 8% compared to last week',
        'Peak spending hours: 7-9 PM',
        'Beverages contribute 35% to total spend',
      ];
    } else if (widget.title.contains('Occupancy')) {
      return [
        'Current occupancy is above average for this time',
        'Weekend bookings are 85% full',
        'Table turnover rate could be optimized',
      ];
    } else if (widget.title.contains('Return')) {
      return [
        'Customer retention improved by 12% this month (68% current rate)',
        'Loyalty program shows positive impact: +15% return rate',
        'First-time visitors: 32% conversion rate to returning customers',
        'Peak return rate reached 72% in week 6',
      ];
    } else if (widget.title.contains('Bills')) {
      return [
        'Daily bill count increased by 15% this week (127 today)',
        'Peak day: Wednesday with 142 bills processed',
        'Average bill processing time: 3.2 minutes',
        'Digital payment adoption: 78% of all bills',
      ];
    } else if (widget.title.contains('Material')) {
      return [
        'Current usage at 85% - within optimal range',
        'Top consumption: Tomatoes (32%), Chicken (28%), Oil (15%)',
        'Inventory turnover rate: 4.2 days average',
        'Waste reduction improved by 8% this month',
      ];
    } else {
      return [
        'Performance trending upward this week',
        'Seasonal patterns detected in the data',
        'Optimization opportunities identified',
      ];
    }
  }

  double _getLineChartMaxY() {
    if (widget.title.contains('Guest Spend')) return 50;
    if (widget.title.contains('Forecast')) return 80;
    if (widget.title.contains('Return')) return 80;
    if (widget.title.contains('Bills')) return 150;
    return 50;
  }

  double _getBarChartMaxY() {
    if (widget.title.contains('Most')) return 150;
    if (widget.title.contains('Return')) return 80;
    return 100;
  }

  double _getLineChartInterval() {
    if (widget.title.contains('Guest Spend')) return 10;
    if (widget.title.contains('Forecast')) return 20;
    if (widget.title.contains('Return')) return 20;
    if (widget.title.contains('Bills')) return 30;
    return 10;
  }

  double _getBarChartInterval() {
    if (widget.title.contains('Most')) return 50;
    if (widget.title.contains('Return')) return 20;
    return 25;
  }

  String _formatLeftTitle(double value) {
    if (widget.title.contains('Guest Spend')) return '\$${value.toInt()}';
    if (widget.title.contains('Occupancy') ||
        widget.title.contains('Return') ||
        widget.title.contains('Material'))
      return '${value.toInt()}%';
    return value.toInt().toString();
  }

  String _getBottomTitle(int index) {
    if (selectedPeriod == '7d') {
      final days = ['Mon', 'Tue', 'Wed', 'Thu', 'Fri', 'Sat', 'Sun'];
      return days[index % days.length];
    } else if (selectedPeriod == '14d') {
      return 'W${index + 1}';
    } else {
      final weeks = ['W1', 'W2', 'W3', 'W4'];
      return weeks[index % weeks.length];
    }
  }

  Widget _buildDishStat(String dishName, String orderCount, Color color) {
    return Column(
      children: [
        Text(
          dishName,
          style: TextStyle(
            fontWeight: FontWeight.bold,
            color: color,
            fontSize: 12,
          ),
        ),
        const SizedBox(height: 4),
        Text(
          orderCount,
          style: TextStyle(
            fontSize: 11,
            color: Theme.of(context).colorScheme.onSurfaceVariant,
          ),
        ),
      ],
    );
  }
}
