import 'package:flutter/material.dart';
import 'package:fl_chart/fl_chart.dart';

class GMBusinessReportScreen extends StatefulWidget {
  const GMBusinessReportScreen({super.key});

  @override
  State<GMBusinessReportScreen> createState() => _GMBusinessReportScreenState();
}

class _GMBusinessReportScreenState extends State<GMBusinessReportScreen>
    with TickerProviderStateMixin {
  late TabController _tabController;
  String selectedPeriod = 'This Month';

  @override
  void initState() {
    super.initState();
    _tabController = TabController(length: 4, vsync: this);
  }

  @override
  void dispose() {
    _tabController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final colorScheme = theme.colorScheme;

    return Scaffold(
      appBar: AppBar(
        title: const Text('Business Intelligence Reports'),
        backgroundColor: colorScheme.primaryContainer,
        foregroundColor: colorScheme.onPrimaryContainer,
        bottom: TabBar(
          controller: _tabController,
          labelColor: colorScheme.onPrimaryContainer,
          unselectedLabelColor: colorScheme.onPrimaryContainer.withValues(
            alpha: 0.7,
          ),
          indicatorColor: colorScheme.onPrimaryContainer,
          tabs: const [
            Tab(text: 'Overview', icon: Icon(Icons.dashboard, size: 20)),
            Tab(text: 'Financial', icon: Icon(Icons.account_balance, size: 20)),
            Tab(text: 'Operations', icon: Icon(Icons.settings, size: 20)),
            Tab(text: 'Forecasts', icon: Icon(Icons.trending_up, size: 20)),
          ],
        ),
      ),
      body: TabBarView(
        controller: _tabController,
        children: [
          _buildOverviewTab(colorScheme),
          _buildFinancialTab(colorScheme),
          _buildOperationsTab(colorScheme),
          _buildForecastsTab(colorScheme),
        ],
      ),
    );
  }

  Widget _buildOverviewTab(ColorScheme colorScheme) {
    return SingleChildScrollView(
      padding: const EdgeInsets.all(16),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          _buildPeriodSelector(colorScheme),
          const SizedBox(height: 24),

          // Executive Summary
          _buildExecutiveSummaryCard(colorScheme),
          const SizedBox(height: 24),

          // Key Performance Indicators
          _buildKPIOverviewCard(colorScheme),
          const SizedBox(height: 24),

          // Business Health Score
          _buildBusinessHealthCard(colorScheme),
          const SizedBox(height: 24),

          // Critical Alerts
          _buildCriticalAlertsCard(colorScheme),
        ],
      ),
    );
  }

  Widget _buildFinancialTab(ColorScheme colorScheme) {
    return SingleChildScrollView(
      padding: const EdgeInsets.all(16),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          _buildPeriodSelector(colorScheme),
          const SizedBox(height: 24),

          // Revenue Analysis
          _buildRevenueAnalysisCard(colorScheme),
          const SizedBox(height: 24),

          // Cost Breakdown
          _buildCostBreakdownCard(colorScheme),
          const SizedBox(height: 24),

          // Profit Margin Trends
          _buildProfitMarginCard(colorScheme),
          const SizedBox(height: 24),

          // Cash Flow Analysis
          _buildCashFlowCard(colorScheme),
        ],
      ),
    );
  }

  Widget _buildOperationsTab(ColorScheme colorScheme) {
    return SingleChildScrollView(
      padding: const EdgeInsets.all(16),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          _buildPeriodSelector(colorScheme),
          const SizedBox(height: 24),

          // Operational Efficiency
          _buildOperationalEfficiencyCard(colorScheme),
          const SizedBox(height: 24),

          // Staff Performance
          _buildStaffPerformanceCard(colorScheme),
          const SizedBox(height: 24),

          // Customer Satisfaction
          _buildCustomerSatisfactionCard(colorScheme),
          const SizedBox(height: 24),

          // Inventory Management
          _buildInventoryManagementCard(colorScheme),
        ],
      ),
    );
  }

  Widget _buildForecastsTab(ColorScheme colorScheme) {
    return SingleChildScrollView(
      padding: const EdgeInsets.all(16),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          _buildPeriodSelector(colorScheme),
          const SizedBox(height: 24),

          // Revenue Forecast
          _buildRevenueForecastCard(colorScheme),
          const SizedBox(height: 24),

          // Demand Prediction
          _buildDemandPredictionCard(colorScheme),
          const SizedBox(height: 24),

          // Resource Planning
          _buildResourcePlanningCard(colorScheme),
          const SizedBox(height: 24),

          // Strategic Recommendations
          _buildStrategicRecommendationsCard(colorScheme),
        ],
      ),
    );
  }

  Widget _buildPeriodSelector(ColorScheme colorScheme) {
    final periods = ['This Week', 'This Month', 'This Quarter', 'This Year'];

    return Container(
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: colorScheme.surface,
        borderRadius: BorderRadius.circular(12),
        boxShadow: [
          BoxShadow(
            color: colorScheme.shadow.withValues(alpha: 0.1),
            blurRadius: 4,
            offset: const Offset(0, 2),
          ),
        ],
      ),
      child: Row(
        children: [
          Icon(Icons.calendar_today, color: colorScheme.primary),
          const SizedBox(width: 12),
          Text(
            'Report Period:',
            style: Theme.of(
              context,
            ).textTheme.titleMedium?.copyWith(fontWeight: FontWeight.bold),
          ),
          const Spacer(),
          DropdownButton<String>(
            value: selectedPeriod,
            onChanged: (value) => setState(() => selectedPeriod = value!),
            items: periods
                .map(
                  (period) =>
                      DropdownMenuItem(value: period, child: Text(period)),
                )
                .toList(),
          ),
        ],
      ),
    );
  }

  Widget _buildExecutiveSummaryCard(ColorScheme colorScheme) {
    return Container(
      padding: const EdgeInsets.all(20),
      decoration: BoxDecoration(
        gradient: LinearGradient(
          begin: Alignment.topLeft,
          end: Alignment.bottomRight,
          colors: [
            colorScheme.primaryContainer,
            colorScheme.primaryContainer.withValues(alpha: 0.7),
          ],
        ),
        borderRadius: BorderRadius.circular(16),
        boxShadow: [
          BoxShadow(
            color: colorScheme.shadow.withValues(alpha: 0.1),
            blurRadius: 8,
            offset: const Offset(0, 4),
          ),
        ],
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              Icon(Icons.summarize, color: colorScheme.onPrimaryContainer),
              const SizedBox(width: 12),
              Text(
                'Executive Summary',
                style: Theme.of(context).textTheme.headlineSmall?.copyWith(
                  fontWeight: FontWeight.bold,
                  color: colorScheme.onPrimaryContainer,
                ),
              ),
            ],
          ),
          const SizedBox(height: 16),
          _buildSummaryText(
            'Business Performance Analysis',
            'Our restaurant operations have demonstrated strong performance this month with a 12% increase in revenue compared to the previous period. The overall customer satisfaction score has improved to 4.6/5.0, reflecting our enhanced service quality initiatives.',
            colorScheme,
          ),
          const SizedBox(height: 12),
          _buildSummaryText(
            'Key Achievement Highlights',
            '• Revenue growth of \$15,200 (+12%) driven by increased foot traffic\n'
                '• Operational efficiency improved by 8.5% through optimized kitchen workflows\n'
                '• Staff productivity increased by 15% with new training programs\n'
                '• Food waste reduced by 22% through better inventory management\n'
                '• Customer return rate improved to 68% (+5% from last month)',
            colorScheme,
          ),
          const SizedBox(height: 12),
          _buildSummaryText(
            'Areas Requiring Attention',
            'While overall performance is positive, we need to address peak hour staffing challenges and optimize table turnover rates during weekend rushes. Supply chain costs have increased by 3.2%, requiring strategic vendor negotiations.',
            colorScheme,
          ),
        ],
      ),
    );
  }

  Widget _buildSummaryText(
    String title,
    String content,
    ColorScheme colorScheme,
  ) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          title,
          style: Theme.of(context).textTheme.titleMedium?.copyWith(
            fontWeight: FontWeight.bold,
            color: colorScheme.onPrimaryContainer,
          ),
        ),
        const SizedBox(height: 8),
        Text(
          content,
          style: Theme.of(context).textTheme.bodyMedium?.copyWith(
            color: colorScheme.onPrimaryContainer.withValues(alpha: 0.9),
            height: 1.5,
          ),
        ),
      ],
    );
  }

  Widget _buildKPIOverviewCard(ColorScheme colorScheme) {
    return Container(
      padding: const EdgeInsets.all(20),
      decoration: BoxDecoration(
        color: colorScheme.surface,
        borderRadius: BorderRadius.circular(16),
        boxShadow: [
          BoxShadow(
            color: colorScheme.shadow.withValues(alpha: 0.1),
            blurRadius: 8,
            offset: const Offset(0, 4),
          ),
        ],
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            'Key Performance Indicators Overview',
            style: Theme.of(
              context,
            ).textTheme.titleLarge?.copyWith(fontWeight: FontWeight.bold),
          ),
          const SizedBox(height: 20),

          // KPI Chart
          SizedBox(
            height: 250,
            child: BarChart(
              BarChartData(
                alignment: BarChartAlignment.spaceAround,
                maxY: 100,
                barTouchData: BarTouchData(enabled: true),
                titlesData: FlTitlesData(
                  leftTitles: AxisTitles(
                    sideTitles: SideTitles(
                      showTitles: true,
                      reservedSize: 40,
                      getTitlesWidget: (value, meta) => Text(
                        '${value.toInt()}%',
                        style: const TextStyle(fontSize: 10),
                      ),
                    ),
                  ),
                  bottomTitles: AxisTitles(
                    sideTitles: SideTitles(
                      showTitles: true,
                      getTitlesWidget: (value, meta) {
                        final titles = [
                          'Revenue',
                          'Efficiency',
                          'Quality',
                          'Staff',
                          'Cost',
                        ];
                        return Padding(
                          padding: const EdgeInsets.only(top: 8),
                          child: Text(
                            titles[value.toInt() % titles.length],
                            style: const TextStyle(fontSize: 10),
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
                      BarChartRodData(toY: 85, color: Colors.green, width: 30),
                    ],
                  ),
                  BarChartGroupData(
                    x: 1,
                    barRods: [
                      BarChartRodData(toY: 78, color: Colors.blue, width: 30),
                    ],
                  ),
                  BarChartGroupData(
                    x: 2,
                    barRods: [
                      BarChartRodData(toY: 92, color: Colors.purple, width: 30),
                    ],
                  ),
                  BarChartGroupData(
                    x: 3,
                    barRods: [
                      BarChartRodData(toY: 74, color: Colors.orange, width: 30),
                    ],
                  ),
                  BarChartGroupData(
                    x: 4,
                    barRods: [
                      BarChartRodData(toY: 68, color: Colors.red, width: 30),
                    ],
                  ),
                ],
                gridData: FlGridData(
                  show: true,
                  drawVerticalLine: false,
                  horizontalInterval: 20,
                  getDrawingHorizontalLine: (value) => FlLine(
                    color: colorScheme.outline.withValues(alpha: 0.2),
                    strokeWidth: 1,
                  ),
                ),
              ),
            ),
          ),

          const SizedBox(height: 16),
          _buildKPIInsight(colorScheme),
        ],
      ),
    );
  }

  Widget _buildKPIInsight(ColorScheme colorScheme) {
    return Container(
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: colorScheme.surfaceContainer,
        borderRadius: BorderRadius.circular(12),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            'Performance Analysis',
            style: Theme.of(
              context,
            ).textTheme.titleMedium?.copyWith(fontWeight: FontWeight.bold),
          ),
          const SizedBox(height: 8),
          Text(
            'Quality metrics show exceptional performance at 92%, indicating strong customer satisfaction. '
            'Revenue achievement at 85% suggests we are on track to exceed monthly targets. '
            'Staff performance at 74% indicates opportunity for training improvements, while operational '
            'efficiency at 78% shows good process optimization. Cost control at 68% requires immediate '
            'attention to maintain profit margins.',
            style: Theme.of(
              context,
            ).textTheme.bodyMedium?.copyWith(height: 1.5),
          ),
        ],
      ),
    );
  }

  Widget _buildBusinessHealthCard(ColorScheme colorScheme) {
    return Container(
      padding: const EdgeInsets.all(20),
      decoration: BoxDecoration(
        color: colorScheme.surface,
        borderRadius: BorderRadius.circular(16),
        boxShadow: [
          BoxShadow(
            color: colorScheme.shadow.withValues(alpha: 0.1),
            blurRadius: 8,
            offset: const Offset(0, 4),
          ),
        ],
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            'Business Health Score',
            style: Theme.of(
              context,
            ).textTheme.titleLarge?.copyWith(fontWeight: FontWeight.bold),
          ),
          const SizedBox(height: 20),

          // Health Score Gauge
          SizedBox(
            height: 200,
            child: Stack(
              alignment: Alignment.center,
              children: [
                PieChart(
                  PieChartData(
                    sectionsSpace: 2,
                    centerSpaceRadius: 80,
                    startDegreeOffset: 180,
                    sections: [
                      PieChartSectionData(
                        value: 82,
                        color: Colors.green,
                        radius: 30,
                        showTitle: false,
                      ),
                      PieChartSectionData(
                        value: 18,
                        color: colorScheme.surfaceContainerHighest,
                        radius: 30,
                        showTitle: false,
                      ),
                    ],
                  ),
                ),
                Column(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    Text(
                      '82%',
                      style: Theme.of(context).textTheme.displayMedium
                          ?.copyWith(
                            fontWeight: FontWeight.bold,
                            color: Colors.green,
                          ),
                    ),
                    Text(
                      'Healthy',
                      style: Theme.of(context).textTheme.titleMedium?.copyWith(
                        color: Colors.green,
                        fontWeight: FontWeight.w600,
                      ),
                    ),
                  ],
                ),
              ],
            ),
          ),

          const SizedBox(height: 16),
          _buildHealthMetrics(colorScheme),
        ],
      ),
    );
  }

  Widget _buildHealthMetrics(ColorScheme colorScheme) {
    final metrics = [
      {'name': 'Financial Stability', 'score': 85, 'color': Colors.green},
      {'name': 'Operational Excellence', 'score': 78, 'color': Colors.orange},
      {'name': 'Customer Loyalty', 'score': 92, 'color': Colors.green},
      {'name': 'Staff Satisfaction', 'score': 74, 'color': Colors.orange},
      {'name': 'Market Position', 'score': 88, 'color': Colors.green},
    ];

    return Column(
      children: metrics
          .map(
            (metric) => Padding(
              padding: const EdgeInsets.symmetric(vertical: 8),
              child: Row(
                children: [
                  Expanded(
                    flex: 2,
                    child: Text(
                      metric['name'] as String,
                      style: Theme.of(context).textTheme.bodyMedium,
                    ),
                  ),
                  Expanded(
                    flex: 3,
                    child: LinearProgressIndicator(
                      value: (metric['score'] as int) / 100,
                      backgroundColor: colorScheme.surfaceContainerHighest,
                      valueColor: AlwaysStoppedAnimation<Color>(
                        metric['color'] as Color,
                      ),
                    ),
                  ),
                  const SizedBox(width: 8),
                  Text(
                    '${metric['score']}%',
                    style: Theme.of(context).textTheme.bodyMedium?.copyWith(
                      fontWeight: FontWeight.bold,
                      color: metric['color'] as Color,
                    ),
                  ),
                ],
              ),
            ),
          )
          .toList(),
    );
  }

  Widget _buildCriticalAlertsCard(ColorScheme colorScheme) {
    return Container(
      padding: const EdgeInsets.all(20),
      decoration: BoxDecoration(
        color: colorScheme.surface,
        borderRadius: BorderRadius.circular(16),
        boxShadow: [
          BoxShadow(
            color: colorScheme.shadow.withValues(alpha: 0.1),
            blurRadius: 8,
            offset: const Offset(0, 4),
          ),
        ],
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              Icon(Icons.warning_amber_rounded, color: Colors.orange),
              const SizedBox(width: 8),
              Text(
                'Critical Business Alerts',
                style: Theme.of(
                  context,
                ).textTheme.titleLarge?.copyWith(fontWeight: FontWeight.bold),
              ),
            ],
          ),
          const SizedBox(height: 16),

          _buildAlert(
            'Inventory Management',
            'Fresh vegetables stock is running low. Recommend immediate reorder of 150kg mixed vegetables.',
            Colors.orange,
            Icons.inventory,
            colorScheme,
          ),
          const SizedBox(height: 12),
          _buildAlert(
            'Staff Scheduling',
            'Weekend shifts are understaffed. 3 additional waiters needed for Saturday dinner service.',
            Colors.red,
            Icons.people,
            colorScheme,
          ),
          const SizedBox(height: 12),
          _buildAlert(
            'Equipment Maintenance',
            'Kitchen refrigerator #2 requires service. Temperature monitoring shows fluctuations.',
            Colors.orange,
            Icons.kitchen,
            colorScheme,
          ),
        ],
      ),
    );
  }

  Widget _buildAlert(
    String title,
    String description,
    Color color,
    IconData icon,
    ColorScheme colorScheme,
  ) {
    return Container(
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        border: Border.all(color: color.withValues(alpha: 0.3)),
        borderRadius: BorderRadius.circular(12),
        color: color.withValues(alpha: 0.05),
      ),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Icon(icon, color: color, size: 20),
          const SizedBox(width: 12),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  title,
                  style: Theme.of(context).textTheme.titleSmall?.copyWith(
                    fontWeight: FontWeight.bold,
                    color: color,
                  ),
                ),
                const SizedBox(height: 4),
                Text(
                  description,
                  style: Theme.of(
                    context,
                  ).textTheme.bodySmall?.copyWith(height: 1.4),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }

  // Placeholder methods for other tabs (Financial, Operations, Forecasts)
  Widget _buildRevenueAnalysisCard(ColorScheme colorScheme) {
    return Container(
      padding: const EdgeInsets.all(20),
      decoration: BoxDecoration(
        color: colorScheme.surface,
        borderRadius: BorderRadius.circular(16),
        boxShadow: [
          BoxShadow(
            color: colorScheme.shadow.withValues(alpha: 0.1),
            blurRadius: 8,
            offset: const Offset(0, 4),
          ),
        ],
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            'Revenue Analysis & Trends',
            style: Theme.of(
              context,
            ).textTheme.titleLarge?.copyWith(fontWeight: FontWeight.bold),
          ),
          const SizedBox(height: 20),

          // Revenue trend chart
          SizedBox(
            height: 200,
            child: LineChart(
              LineChartData(
                gridData: FlGridData(
                  show: true,
                  drawVerticalLine: false,
                  horizontalInterval: 5000,
                  getDrawingHorizontalLine: (value) => FlLine(
                    color: colorScheme.outline.withValues(alpha: 0.2),
                    strokeWidth: 1,
                  ),
                ),
                titlesData: FlTitlesData(
                  leftTitles: AxisTitles(
                    sideTitles: SideTitles(
                      showTitles: true,
                      reservedSize: 50,
                      getTitlesWidget: (value, meta) => Text(
                        '\$${(value / 1000).toInt()}K',
                        style: const TextStyle(fontSize: 10),
                      ),
                    ),
                  ),
                  bottomTitles: AxisTitles(
                    sideTitles: SideTitles(
                      showTitles: true,
                      getTitlesWidget: (value, meta) {
                        final months = [
                          'Jan',
                          'Feb',
                          'Mar',
                          'Apr',
                          'May',
                          'Jun',
                        ];
                        return Text(
                          months[value.toInt() % months.length],
                          style: const TextStyle(fontSize: 10),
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
                lineBarsData: [
                  LineChartBarData(
                    spots: const [
                      FlSpot(0, 28000),
                      FlSpot(1, 31000),
                      FlSpot(2, 29500),
                      FlSpot(3, 33000),
                      FlSpot(4, 35500),
                      FlSpot(5, 38200),
                    ],
                    isCurved: true,
                    color: Colors.green,
                    barWidth: 3,
                    dotData: FlDotData(show: true),
                    belowBarData: BarAreaData(
                      show: true,
                      color: Colors.green.withValues(alpha: 0.1),
                    ),
                  ),
                ],
              ),
            ),
          ),

          const SizedBox(height: 16),
          Text(
            'Revenue Growth Analysis',
            style: Theme.of(
              context,
            ).textTheme.titleMedium?.copyWith(fontWeight: FontWeight.bold),
          ),
          const SizedBox(height: 8),
          Text(
            'Revenue has shown consistent growth over the past 6 months with a 36% increase from January to June. '
            'The upward trend indicates strong market acceptance and effective pricing strategies. Peak performance '
            'in June (\$38.2K) reflects successful summer menu introduction and extended operating hours.',
            style: Theme.of(
              context,
            ).textTheme.bodyMedium?.copyWith(height: 1.5),
          ),
        ],
      ),
    );
  }

  Widget _buildCostBreakdownCard(ColorScheme colorScheme) {
    return Container(
      padding: const EdgeInsets.all(20),
      decoration: BoxDecoration(
        color: colorScheme.surface,
        borderRadius: BorderRadius.circular(16),
        boxShadow: [
          BoxShadow(
            color: colorScheme.shadow.withValues(alpha: 0.1),
            blurRadius: 8,
            offset: const Offset(0, 4),
          ),
        ],
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            'Operational Cost Breakdown',
            style: Theme.of(
              context,
            ).textTheme.titleLarge?.copyWith(fontWeight: FontWeight.bold),
          ),
          const SizedBox(height: 20),

          // Cost breakdown pie chart
          SizedBox(
            height: 200,
            child: PieChart(
              PieChartData(
                sectionsSpace: 2,
                centerSpaceRadius: 40,
                sections: [
                  PieChartSectionData(
                    value: 35,
                    color: Colors.red,
                    title: '35%\nFood Costs',
                    radius: 60,
                  ),
                  PieChartSectionData(
                    value: 30,
                    color: Colors.blue,
                    title: '30%\nLabor',
                    radius: 60,
                  ),
                  PieChartSectionData(
                    value: 15,
                    color: Colors.orange,
                    title: '15%\nRent',
                    radius: 60,
                  ),
                  PieChartSectionData(
                    value: 10,
                    color: Colors.green,
                    title: '10%\nUtilities',
                    radius: 60,
                  ),
                  PieChartSectionData(
                    value: 10,
                    color: Colors.purple,
                    title: '10%\nOther',
                    radius: 60,
                  ),
                ],
              ),
            ),
          ),

          const SizedBox(height: 16),
          Text(
            'Cost Management Insights',
            style: Theme.of(
              context,
            ).textTheme.titleMedium?.copyWith(fontWeight: FontWeight.bold),
          ),
          const SizedBox(height: 8),
          Text(
            'Food costs at 35% are within industry standards but show 2% increase from last quarter. '
            'Labor costs at 30% indicate efficient staffing. Utility costs have decreased by 5% due to '
            'energy-efficient equipment installation. Opportunities exist to reduce food waste and '
            'negotiate better supplier contracts to improve margins.',
            style: Theme.of(
              context,
            ).textTheme.bodyMedium?.copyWith(height: 1.5),
          ),
        ],
      ),
    );
  }

  Widget _buildProfitMarginCard(ColorScheme colorScheme) {
    return Container(
      padding: const EdgeInsets.all(20),
      decoration: BoxDecoration(
        color: colorScheme.surface,
        borderRadius: BorderRadius.circular(16),
        boxShadow: [
          BoxShadow(
            color: colorScheme.shadow.withValues(alpha: 0.1),
            blurRadius: 8,
            offset: const Offset(0, 4),
          ),
        ],
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            'Profit Margin Trends & Analysis',
            style: Theme.of(
              context,
            ).textTheme.titleLarge?.copyWith(fontWeight: FontWeight.bold),
          ),
          const SizedBox(height: 20),

          // Profit margin chart
          SizedBox(
            height: 200,
            child: LineChart(
              LineChartData(
                gridData: FlGridData(show: true, drawVerticalLine: false),
                titlesData: FlTitlesData(
                  leftTitles: AxisTitles(
                    sideTitles: SideTitles(
                      showTitles: true,
                      reservedSize: 40,
                      getTitlesWidget: (value, meta) => Text(
                        '${value.toInt()}%',
                        style: const TextStyle(fontSize: 10),
                      ),
                    ),
                  ),
                  bottomTitles: AxisTitles(
                    sideTitles: SideTitles(
                      showTitles: true,
                      getTitlesWidget: (value, meta) {
                        final months = [
                          'Jan',
                          'Feb',
                          'Mar',
                          'Apr',
                          'May',
                          'Jun',
                        ];
                        return Text(
                          months[value.toInt() % months.length],
                          style: const TextStyle(fontSize: 10),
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
                lineBarsData: [
                  LineChartBarData(
                    spots: const [
                      FlSpot(0, 18),
                      FlSpot(1, 22),
                      FlSpot(2, 20),
                      FlSpot(3, 25),
                      FlSpot(4, 23),
                      FlSpot(5, 27),
                    ],
                    isCurved: true,
                    color: Colors.green,
                    barWidth: 3,
                    dotData: FlDotData(show: true),
                  ),
                ],
              ),
            ),
          ),

          const SizedBox(height: 16),
          Text(
            'Margin Performance Review',
            style: Theme.of(
              context,
            ).textTheme.titleMedium?.copyWith(fontWeight: FontWeight.bold),
          ),
          const SizedBox(height: 8),
          Text(
            'Profit margins have improved significantly from 18% in January to 27% in June, representing a 50% improvement. '
            'This enhancement is attributed to menu optimization, portion control, and supplier cost negotiations. '
            'The target margin of 25% has been exceeded, positioning the business for sustainable growth.',
            style: Theme.of(
              context,
            ).textTheme.bodyMedium?.copyWith(height: 1.5),
          ),
        ],
      ),
    );
  }

  Widget _buildCashFlowCard(ColorScheme colorScheme) {
    return Container(
      padding: const EdgeInsets.all(20),
      decoration: BoxDecoration(
        color: colorScheme.surface,
        borderRadius: BorderRadius.circular(16),
        boxShadow: [
          BoxShadow(
            color: colorScheme.shadow.withValues(alpha: 0.1),
            blurRadius: 8,
            offset: const Offset(0, 4),
          ),
        ],
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            'Cash Flow Analysis',
            style: Theme.of(
              context,
            ).textTheme.titleLarge?.copyWith(fontWeight: FontWeight.bold),
          ),
          const SizedBox(height: 16),
          Text(
            'Cash flow remains positive with strong inflows from daily operations. Average daily cash receipts of \$1,200 '
            'provide sufficient working capital. Payment terms optimization with suppliers has improved cash cycle by 15%. '
            'Emergency reserves stand at \$25,000, covering 3 months of operational expenses.',
            style: Theme.of(
              context,
            ).textTheme.bodyMedium?.copyWith(height: 1.5),
          ),
        ],
      ),
    );
  }

  // Add similar detailed implementations for Operations and Forecasts tabs...
  Widget _buildOperationalEfficiencyCard(ColorScheme colorScheme) {
    return Container(
      padding: const EdgeInsets.all(20),
      decoration: BoxDecoration(
        color: colorScheme.surface,
        borderRadius: BorderRadius.circular(16),
        boxShadow: [
          BoxShadow(
            color: colorScheme.shadow.withValues(alpha: 0.1),
            blurRadius: 8,
            offset: const Offset(0, 4),
          ),
        ],
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            'Operational Efficiency Metrics',
            style: Theme.of(
              context,
            ).textTheme.titleLarge?.copyWith(fontWeight: FontWeight.bold),
          ),
          const SizedBox(height: 16),
          Text(
            'Kitchen efficiency has improved to 78% with average order preparation time reduced to 12 minutes. '
            'Table turnover rate is 2.3 times per evening service. Staff utilization is optimized at 85% during peak hours. '
            'Inventory turnover has increased to 18 times per month, indicating efficient stock management.',
            style: Theme.of(
              context,
            ).textTheme.bodyMedium?.copyWith(height: 1.5),
          ),
        ],
      ),
    );
  }

  Widget _buildStaffPerformanceCard(ColorScheme colorScheme) {
    return Container(
      padding: const EdgeInsets.all(20),
      decoration: BoxDecoration(
        color: colorScheme.surface,
        borderRadius: BorderRadius.circular(16),
        boxShadow: [
          BoxShadow(
            color: colorScheme.shadow.withValues(alpha: 0.1),
            blurRadius: 8,
            offset: const Offset(0, 4),
          ),
        ],
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            'Staff Performance Analysis',
            style: Theme.of(
              context,
            ).textTheme.titleLarge?.copyWith(fontWeight: FontWeight.bold),
          ),
          const SizedBox(height: 16),
          Text(
            'Employee satisfaction survey results show 78% positive rating. Training completion rate is 92% with '
            'customer service scores averaging 4.6/5. Attendance rate is 95% with minimal turnover. '
            'Performance bonuses have increased productivity by 15% month-over-month.',
            style: Theme.of(
              context,
            ).textTheme.bodyMedium?.copyWith(height: 1.5),
          ),
        ],
      ),
    );
  }

  Widget _buildCustomerSatisfactionCard(ColorScheme colorScheme) {
    return Container(
      padding: const EdgeInsets.all(20),
      decoration: BoxDecoration(
        color: colorScheme.surface,
        borderRadius: BorderRadius.circular(16),
        boxShadow: [
          BoxShadow(
            color: colorScheme.shadow.withValues(alpha: 0.1),
            blurRadius: 8,
            offset: const Offset(0, 4),
          ),
        ],
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            'Customer Satisfaction Insights',
            style: Theme.of(
              context,
            ).textTheme.titleLarge?.copyWith(fontWeight: FontWeight.bold),
          ),
          const SizedBox(height: 16),
          Text(
            'Overall customer satisfaction rating of 4.6/5 with 92% of customers rating their experience as excellent. '
            'Return customer rate is 68% showing strong loyalty. Average complaint resolution time is 24 hours. '
            'Online reviews maintain 4.8-star average across platforms with 95% positive sentiment.',
            style: Theme.of(
              context,
            ).textTheme.bodyMedium?.copyWith(height: 1.5),
          ),
        ],
      ),
    );
  }

  Widget _buildInventoryManagementCard(ColorScheme colorScheme) {
    return Container(
      padding: const EdgeInsets.all(20),
      decoration: BoxDecoration(
        color: colorScheme.surface,
        borderRadius: BorderRadius.circular(16),
        boxShadow: [
          BoxShadow(
            color: colorScheme.shadow.withValues(alpha: 0.1),
            blurRadius: 8,
            offset: const Offset(0, 4),
          ),
        ],
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            'Inventory Management Performance',
            style: Theme.of(
              context,
            ).textTheme.titleLarge?.copyWith(fontWeight: FontWeight.bold),
          ),
          const SizedBox(height: 16),
          Text(
            'Food waste has been reduced by 22% through improved forecasting and portion control. '
            'Stock-out incidents decreased to 2% with automated reorder systems. Fresh ingredient utilization '
            'is at 94% efficiency. Supplier relationship improvements have reduced costs by 8% while maintaining quality standards.',
            style: Theme.of(
              context,
            ).textTheme.bodyMedium?.copyWith(height: 1.5),
          ),
        ],
      ),
    );
  }

  Widget _buildRevenueForecastCard(ColorScheme colorScheme) {
    return Container(
      padding: const EdgeInsets.all(20),
      decoration: BoxDecoration(
        color: colorScheme.surface,
        borderRadius: BorderRadius.circular(16),
        boxShadow: [
          BoxShadow(
            color: colorScheme.shadow.withValues(alpha: 0.1),
            blurRadius: 8,
            offset: const Offset(0, 4),
          ),
        ],
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            'Revenue Forecast & Projections',
            style: Theme.of(
              context,
            ).textTheme.titleLarge?.copyWith(fontWeight: FontWeight.bold),
          ),
          const SizedBox(height: 16),
          Text(
            'Q4 revenue projected at \$125,000 based on current growth trends and seasonal patterns. '
            'Holiday season expected to contribute 35% increase. New menu items forecast to generate '
            'additional \$15,000 monthly revenue. Market expansion opportunities could yield 20% growth.',
            style: Theme.of(
              context,
            ).textTheme.bodyMedium?.copyWith(height: 1.5),
          ),
        ],
      ),
    );
  }

  Widget _buildDemandPredictionCard(ColorScheme colorScheme) {
    return Container(
      padding: const EdgeInsets.all(20),
      decoration: BoxDecoration(
        color: colorScheme.surface,
        borderRadius: BorderRadius.circular(16),
        boxShadow: [
          BoxShadow(
            color: colorScheme.shadow.withValues(alpha: 0.1),
            blurRadius: 8,
            offset: const Offset(0, 4),
          ),
        ],
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            'Demand Prediction Analysis',
            style: Theme.of(
              context,
            ).textTheme.titleLarge?.copyWith(fontWeight: FontWeight.bold),
          ),
          const SizedBox(height: 16),
          Text(
            'Peak hours demand analysis shows 7-9 PM requires 40% more staff capacity. Weekend demand '
            'increases by 60% requiring additional inventory planning. Seasonal menu items show 25% higher '
            'demand during appropriate seasons. Weather patterns correlate with 15% demand variation.',
            style: Theme.of(
              context,
            ).textTheme.bodyMedium?.copyWith(height: 1.5),
          ),
        ],
      ),
    );
  }

  Widget _buildResourcePlanningCard(ColorScheme colorScheme) {
    return Container(
      padding: const EdgeInsets.all(20),
      decoration: BoxDecoration(
        color: colorScheme.surface,
        borderRadius: BorderRadius.circular(16),
        boxShadow: [
          BoxShadow(
            color: colorScheme.shadow.withValues(alpha: 0.1),
            blurRadius: 8,
            offset: const Offset(0, 4),
          ),
        ],
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            'Strategic Resource Planning',
            style: Theme.of(
              context,
            ).textTheme.titleLarge?.copyWith(fontWeight: FontWeight.bold),
          ),
          const SizedBox(height: 16),
          Text(
            'Staffing optimization requires 2 additional part-time waiters for peak hours. Kitchen equipment '
            'upgrade budget of \$25,000 allocated for Q1 next year. Technology investment in POS system '
            'will improve efficiency by 20%. Training program expansion will cost \$5,000 but increase productivity by 25%.',
            style: Theme.of(
              context,
            ).textTheme.bodyMedium?.copyWith(height: 1.5),
          ),
        ],
      ),
    );
  }

  Widget _buildStrategicRecommendationsCard(ColorScheme colorScheme) {
    return Container(
      padding: const EdgeInsets.all(20),
      decoration: BoxDecoration(
        gradient: LinearGradient(
          begin: Alignment.topLeft,
          end: Alignment.bottomRight,
          colors: [
            colorScheme.primaryContainer,
            colorScheme.primaryContainer.withValues(alpha: 0.7),
          ],
        ),
        borderRadius: BorderRadius.circular(16),
        boxShadow: [
          BoxShadow(
            color: colorScheme.shadow.withValues(alpha: 0.1),
            blurRadius: 8,
            offset: const Offset(0, 4),
          ),
        ],
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              Icon(Icons.lightbulb, color: colorScheme.onPrimaryContainer),
              const SizedBox(width: 8),
              Text(
                'Strategic Recommendations',
                style: Theme.of(context).textTheme.titleLarge?.copyWith(
                  fontWeight: FontWeight.bold,
                  color: colorScheme.onPrimaryContainer,
                ),
              ),
            ],
          ),
          const SizedBox(height: 16),
          _buildRecommendation(
            '1. Implement Dynamic Pricing',
            'Introduce time-based pricing to optimize revenue during peak and off-peak hours.',
            colorScheme,
          ),
          const SizedBox(height: 12),
          _buildRecommendation(
            '2. Expand Delivery Services',
            'Partner with additional delivery platforms to capture 30% more market share.',
            colorScheme,
          ),
          const SizedBox(height: 12),
          _buildRecommendation(
            '3. Loyalty Program Enhancement',
            'Develop mobile app with loyalty rewards to increase customer retention by 25%.',
            colorScheme,
          ),
          const SizedBox(height: 12),
          _buildRecommendation(
            '4. Sustainable Practices',
            'Implement eco-friendly packaging and local sourcing to attract conscious consumers.',
            colorScheme,
          ),
        ],
      ),
    );
  }

  Widget _buildRecommendation(
    String title,
    String description,
    ColorScheme colorScheme,
  ) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          title,
          style: Theme.of(context).textTheme.titleSmall?.copyWith(
            fontWeight: FontWeight.bold,
            color: colorScheme.onPrimaryContainer,
          ),
        ),
        const SizedBox(height: 4),
        Text(
          description,
          style: Theme.of(context).textTheme.bodyMedium?.copyWith(
            color: colorScheme.onPrimaryContainer.withValues(alpha: 0.9),
            height: 1.4,
          ),
        ),
      ],
    );
  }
}
