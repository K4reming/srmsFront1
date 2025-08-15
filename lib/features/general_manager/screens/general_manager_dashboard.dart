import 'package:flutter/material.dart';
import 'package:fl_chart/fl_chart.dart';
import 'gm_kpi_details_screen.dart';
import 'gm_pnl_details_screen.dart';
import 'gm_metric_details_screen.dart';
import 'gm_business_report_screen.dart';
import '../modals/gm_employees_modal.dart';

class GeneralManagerDashboard extends StatefulWidget {
  const GeneralManagerDashboard({super.key});

  @override
  State<GeneralManagerDashboard> createState() =>
      _GeneralManagerDashboardState();
}

class _GeneralManagerDashboardState extends State<GeneralManagerDashboard> {
  // Dummy KPI data
  final double kpiPercentage = 78.5;
  final double profitAmount = 12500.0;
  final double lossAmount = 8200.0;
  final int onlineEmployees = 15;
  final int totalEmployees = 30;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final colorScheme = theme.colorScheme;
    final screenWidth = MediaQuery.of(context).size.width;

    return Scaffold(
      body: CustomScrollView(
        slivers: [
          // Enhanced App Bar
          SliverAppBar(
            expandedHeight: 120,
            floating: false,
            pinned: true,
            elevation: 0,
            flexibleSpace: Container(
              decoration: BoxDecoration(
                gradient: LinearGradient(
                  begin: Alignment.topLeft,
                  end: Alignment.bottomRight,
                  colors: [
                    colorScheme.primary,
                    colorScheme.primary.withValues(alpha: 0.8),
                    colorScheme.primaryContainer,
                  ],
                ),
              ),
              child: FlexibleSpaceBar(
                title: const Text(
                  'General Manager',
                  style: TextStyle(
                    fontWeight: FontWeight.bold,
                    color: Colors.white,
                  ),
                ),
                titlePadding: const EdgeInsets.only(left: 16, bottom: 16),
                background: Container(
                  decoration: BoxDecoration(
                    gradient: LinearGradient(
                      begin: Alignment.topLeft,
                      end: Alignment.bottomRight,
                      colors: [
                        colorScheme.primary,
                        colorScheme.primary.withValues(alpha: 0.8),
                        colorScheme.primaryContainer,
                      ],
                    ),
                  ),
                  child: Stack(
                    children: [
                      Positioned(
                        right: 20,
                        top: 40,
                        child: Icon(
                          Icons.analytics_outlined,
                          size: 80,
                          color: Colors.white.withValues(alpha: 0.1),
                        ),
                      ),
                    ],
                  ),
                ),
              ),
            ),
          ),

          // Main Dashboard Content
          SliverPadding(
            padding: const EdgeInsets.all(16),
            sliver: SliverList(
              delegate: SliverChildListDelegate([
                // KPI Section
                _buildKPISection(colorScheme),
                const SizedBox(height: 16),

                // Profit/Loss and Employees Row
                _buildTopMetricsRow(colorScheme, screenWidth),
                const SizedBox(height: 24),

                // Metrics Grid
                _buildMetricsGrid(colorScheme, screenWidth),
                const SizedBox(height: 24),

                // Business Intelligence & Reports Section
                _buildBusinessReportsSection(colorScheme),
                const SizedBox(height: 24),

                // Performance Analytics Section
                _buildPerformanceAnalyticsSection(colorScheme),
              ]),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildKPISection(ColorScheme colorScheme) {
    return Container(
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
            'Overall Performance KPI',
            style: Theme.of(context).textTheme.titleLarge?.copyWith(
              fontWeight: FontWeight.bold,
              color: colorScheme.onPrimaryContainer,
            ),
          ),
          const SizedBox(height: 20),
          GestureDetector(
            onTap: () => Navigator.push(
              context,
              MaterialPageRoute<void>(
                builder: (context) =>
                    GMKPIDetailsScreen(kpiPercentage: kpiPercentage),
              ),
            ),
            child: SizedBox(
              height: 200,
              child: Stack(
                alignment: Alignment.center,
                children: [
                  PieChart(
                    PieChartData(
                      sectionsSpace: 0,
                      centerSpaceRadius: 60,
                      sections: [
                        PieChartSectionData(
                          value: kpiPercentage,
                          color: _getKPIColor(kpiPercentage),
                          radius: 30,
                          showTitle: false,
                        ),
                        PieChartSectionData(
                          value: 100 - kpiPercentage,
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
                        '${kpiPercentage.toStringAsFixed(1)}%',
                        style: Theme.of(context).textTheme.headlineMedium
                            ?.copyWith(
                              fontWeight: FontWeight.bold,
                              color: _getKPIColor(kpiPercentage),
                            ),
                      ),
                      Text(
                        'Performance',
                        style: Theme.of(context).textTheme.bodyMedium?.copyWith(
                          color: colorScheme.onPrimaryContainer,
                        ),
                      ),
                    ],
                  ),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildTopMetricsRow(ColorScheme colorScheme, double screenWidth) {
    final isWide = screenWidth > 600;

    if (isWide) {
      return Row(
        children: [
          Expanded(child: _buildProfitLossCard(colorScheme)),
          const SizedBox(width: 16),
          Expanded(child: _buildEmployeesCard(colorScheme)),
        ],
      );
    } else {
      return Column(
        children: [
          _buildProfitLossCard(colorScheme),
          const SizedBox(height: 16),
          _buildEmployeesCard(colorScheme),
        ],
      );
    }
  }

  Widget _buildProfitLossCard(ColorScheme colorScheme) {
    final netAmount = profitAmount - lossAmount;
    final isProfit = netAmount > 0;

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
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Text(
                'Profit vs Loss',
                style: Theme.of(
                  context,
                ).textTheme.titleMedium?.copyWith(fontWeight: FontWeight.bold),
              ),
              Icon(Icons.trending_up, color: colorScheme.primary),
            ],
          ),
          const SizedBox(height: 16),
          GestureDetector(
            onTap: () => Navigator.push(
              context,
              MaterialPageRoute<void>(
                builder: (context) => GMPnLDetailsScreen(
                  profitAmount: profitAmount,
                  lossAmount: lossAmount,
                ),
              ),
            ),
            child: SizedBox(
              height: 120,
              child: PieChart(
                PieChartData(
                  sectionsSpace: 2,
                  centerSpaceRadius: 0,
                  sections: [
                    PieChartSectionData(
                      value: profitAmount,
                      color: Colors.green,
                      radius: 50,
                      title: 'Profit',
                      titleStyle: const TextStyle(
                        fontSize: 12,
                        fontWeight: FontWeight.bold,
                        color: Colors.white,
                      ),
                    ),
                    PieChartSectionData(
                      value: lossAmount,
                      color: Colors.red,
                      radius: 50,
                      title: 'Loss',
                      titleStyle: const TextStyle(
                        fontSize: 12,
                        fontWeight: FontWeight.bold,
                        color: Colors.white,
                      ),
                    ),
                  ],
                ),
              ),
            ),
          ),
          const SizedBox(height: 12),
          Center(
            child: Container(
              padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
              decoration: BoxDecoration(
                color: isProfit
                    ? Colors.green.withValues(alpha: 0.1)
                    : Colors.red.withValues(alpha: 0.1),
                borderRadius: BorderRadius.circular(20),
              ),
              child: Text(
                '${isProfit ? 'Net Profit' : 'Net Loss'}: \$${netAmount.abs().toStringAsFixed(0)}',
                style: TextStyle(
                  color: isProfit ? Colors.green : Colors.red,
                  fontWeight: FontWeight.bold,
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildEmployeesCard(ColorScheme colorScheme) {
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
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    'Team Management',
                    style: Theme.of(context).textTheme.titleMedium?.copyWith(
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                  Text(
                    'Tap to manage roles & view details',
                    style: Theme.of(context).textTheme.bodySmall?.copyWith(
                      color: colorScheme.onSurfaceVariant,
                    ),
                  ),
                ],
              ),
              Container(
                padding: const EdgeInsets.all(8),
                decoration: BoxDecoration(
                  color: colorScheme.primaryContainer,
                  borderRadius: BorderRadius.circular(8),
                ),
                child: Row(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    Icon(
                      Icons.people,
                      color: colorScheme.onPrimaryContainer,
                      size: 20,
                    ),
                    const SizedBox(width: 4),
                    Icon(
                      Icons.edit,
                      color: colorScheme.onPrimaryContainer,
                      size: 16,
                    ),
                  ],
                ),
              ),
            ],
          ),
          const SizedBox(height: 20),
          Material(
            color: Colors.transparent,
            child: InkWell(
              borderRadius: BorderRadius.circular(12),
              onTap: () => showModalBottomSheet<void>(
                context: context,
                isScrollControlled: true,
                useSafeArea: true,
                builder: (context) => const GMEmployeesModal(),
              ),
              child: Container(
                padding: const EdgeInsets.all(16),
                decoration: BoxDecoration(
                  color: colorScheme.surfaceContainer.withValues(alpha: 0.5),
                  borderRadius: BorderRadius.circular(12),
                  border: Border.all(
                    color: colorScheme.outline.withValues(alpha: 0.2),
                  ),
                ),
                child: Column(
                  children: [
                    Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Text(
                              '$onlineEmployees / $totalEmployees',
                              style: Theme.of(context).textTheme.headlineMedium
                                  ?.copyWith(
                                    fontWeight: FontWeight.bold,
                                    color: colorScheme.primary,
                                  ),
                            ),
                            Text(
                              'employees online',
                              style: Theme.of(context).textTheme.bodyMedium
                                  ?.copyWith(
                                    color: colorScheme.onSurfaceVariant,
                                  ),
                            ),
                          ],
                        ),
                        Icon(
                          Icons.arrow_forward_ios,
                          color: colorScheme.primary,
                          size: 20,
                        ),
                      ],
                    ),
                    const SizedBox(height: 12),
                    LinearProgressIndicator(
                      value: onlineEmployees / totalEmployees,
                      backgroundColor: colorScheme.surfaceContainerHighest,
                      valueColor: AlwaysStoppedAnimation(colorScheme.primary),
                    ),
                    const SizedBox(height: 12),
                    Row(
                      children: [
                        Icon(
                          Icons.edit,
                          size: 16,
                          color: colorScheme.onSurfaceVariant,
                        ),
                        const SizedBox(width: 4),
                        Text(
                          'Manage roles, view details & track status',
                          style: Theme.of(context).textTheme.bodySmall
                              ?.copyWith(
                                color: colorScheme.onSurfaceVariant,
                                fontStyle: FontStyle.italic,
                              ),
                        ),
                      ],
                    ),
                  ],
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildMetricsGrid(ColorScheme colorScheme, double screenWidth) {
    final crossAxisCount = _getGridCrossAxisCount(screenWidth);

    final metrics = [
      _MetricTile(
        title: 'Avg Guest Spend',
        subtitle: 'Today',
        value: '\$45.20',
        icon: Icons.payments,
        color: Colors.blue,
        route: () => GMMetricDetailsScreen(
          title: 'Average Guest Spend (Today)',
          value: '\$45.20',
          chartType: ChartType.line,
          period: 'Today',
        ),
      ),
      _MetricTile(
        title: 'Dining Hall Occupancy',
        subtitle: 'Current',
        value: '65%',
        icon: Icons.restaurant,
        color: Colors.orange,
        route: () => GMMetricDetailsScreen(
          title: 'Dining Hall Occupancy',
          value: '65%',
          chartType: ChartType.donut,
          period: 'Current',
        ),
      ),
      _MetricTile(
        title: 'Dish Prep Rate',
        subtitle: 'Per Hour',
        value: '42 dishes',
        icon: Icons.kitchen,
        color: Colors.green,
        route: () => GMMetricDetailsScreen(
          title: 'Dish Prep Rate',
          value: '42 dishes/hr',
          chartType: ChartType.donut,
          period: 'Hourly',
        ),
      ),
      _MetricTile(
        title: '14-day Occupancy',
        subtitle: 'Forecast',
        value: '72%',
        icon: Icons.trending_up,
        color: Colors.purple,
        route: () => GMMetricDetailsScreen(
          title: '14-day Occupancy Forecast',
          value: '72% avg',
          chartType: ChartType.line,
          period: '14 days',
        ),
      ),
      _MetricTile(
        title: 'Most Ordered',
        subtitle: 'This Week',
        value: 'Pizza',
        icon: Icons.local_pizza,
        color: Colors.red,
        route: () => GMMetricDetailsScreen(
          title: 'Most & Least Ordered Dishes',
          value: 'Pizza (145 orders)',
          chartType: ChartType.bar,
          period: 'This Week',
        ),
      ),
      _MetricTile(
        title: 'Customer Return',
        subtitle: 'Monthly Avg',
        value: '68%',
        icon: Icons.replay,
        color: Colors.teal,
        route: () => GMMetricDetailsScreen(
          title: 'Customer Return Rate',
          value: '68% monthly',
          chartType: ChartType.line,
          period: 'Monthly',
        ),
      ),
      _MetricTile(
        title: 'Table Turnover',
        subtitle: 'Today',
        value: '3.2x',
        icon: Icons.table_restaurant,
        color: Colors.indigo,
        route: () => GMMetricDetailsScreen(
          title: 'Table Turnover Rate',
          value: '3.2x today',
          chartType: ChartType.bar,
          period: 'Today',
        ),
      ),
      _MetricTile(
        title: 'Avg Stay Duration',
        subtitle: 'Today',
        value: '45 min',
        icon: Icons.access_time,
        color: Colors.amber,
        route: () => GMMetricDetailsScreen(
          title: 'Average Stay Duration',
          value: '45 minutes',
          chartType: ChartType.line,
          period: 'Today',
        ),
      ),
      _MetricTile(
        title: 'Daily Bills',
        subtitle: 'Count',
        value: '127',
        icon: Icons.receipt,
        color: Colors.cyan,
        route: () => GMMetricDetailsScreen(
          title: 'Daily Bills Count',
          value: '127 bills',
          chartType: ChartType.line,
          period: 'Today',
        ),
      ),
      _MetricTile(
        title: 'Raw Materials',
        subtitle: 'Daily Usage',
        value: '85%',
        icon: Icons.inventory,
        color: Colors.brown,
        route: () => GMMetricDetailsScreen(
          title: 'Raw Material Consumption',
          value: '85% daily usage',
          chartType: ChartType.donut,
          period: 'Daily',
        ),
      ),
    ];

    return GridView.builder(
      shrinkWrap: true,
      physics: const NeverScrollableScrollPhysics(),
      gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
        crossAxisCount: crossAxisCount,
        childAspectRatio: 1.1,
        crossAxisSpacing: 12,
        mainAxisSpacing: 12,
      ),
      itemCount: metrics.length,
      itemBuilder: (context, index) {
        final metric = metrics[index];
        return _buildMetricTile(metric, colorScheme);
      },
    );
  }

  Widget _buildMetricTile(_MetricTile metric, ColorScheme colorScheme) {
    return Container(
      decoration: BoxDecoration(
        color: colorScheme.surface,
        borderRadius: BorderRadius.circular(16),
        border: Border.all(
          color: metric.color.withValues(alpha: 0.2),
          width: 1,
        ),
        boxShadow: [
          BoxShadow(
            color: colorScheme.shadow.withValues(alpha: 0.05),
            blurRadius: 6,
            offset: const Offset(0, 2),
          ),
        ],
      ),
      child: Material(
        color: Colors.transparent,
        child: InkWell(
          onTap: () => Navigator.push(
            context,
            MaterialPageRoute<void>(builder: (context) => metric.route()),
          ),
          borderRadius: BorderRadius.circular(16),
          child: Padding(
            padding: const EdgeInsets.all(16),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    Container(
                      padding: const EdgeInsets.all(8),
                      decoration: BoxDecoration(
                        color: metric.color.withValues(alpha: 0.1),
                        borderRadius: BorderRadius.circular(8),
                      ),
                      child: Icon(metric.icon, size: 20, color: metric.color),
                    ),
                    Icon(
                      Icons.arrow_forward_ios,
                      size: 12,
                      color: colorScheme.onSurfaceVariant,
                    ),
                  ],
                ),
                const Spacer(),
                Text(
                  metric.title,
                  style: Theme.of(
                    context,
                  ).textTheme.bodyMedium?.copyWith(fontWeight: FontWeight.w600),
                  maxLines: 2,
                  overflow: TextOverflow.ellipsis,
                ),
                Text(
                  metric.subtitle,
                  style: Theme.of(context).textTheme.bodySmall?.copyWith(
                    color: colorScheme.onSurfaceVariant,
                  ),
                ),
                const SizedBox(height: 4),
                Text(
                  metric.value,
                  style: Theme.of(context).textTheme.titleLarge?.copyWith(
                    fontWeight: FontWeight.bold,
                    color: metric.color,
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }

  Color _getKPIColor(double percentage) {
    if (percentage >= 80) return Colors.green;
    if (percentage >= 60) return Colors.orange;
    return Colors.red;
  }

  int _getGridCrossAxisCount(double width) {
    if (width < 600) return 2; // XS
    if (width < 840) return 3; // SM
    if (width < 1200) return 4; // MD
    return 5; // LG
  }

  Widget _buildBusinessReportsSection(ColorScheme colorScheme) {
    return Container(
      padding: const EdgeInsets.all(20),
      decoration: BoxDecoration(
        gradient: LinearGradient(
          begin: Alignment.topLeft,
          end: Alignment.bottomRight,
          colors: [
            colorScheme.tertiaryContainer,
            colorScheme.tertiaryContainer.withValues(alpha: 0.7),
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
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              Container(
                padding: const EdgeInsets.all(12),
                decoration: BoxDecoration(
                  color: colorScheme.onTertiaryContainer.withValues(alpha: 0.1),
                  borderRadius: BorderRadius.circular(12),
                ),
                child: Icon(
                  Icons.analytics,
                  color: colorScheme.onTertiaryContainer,
                  size: 24,
                ),
              ),
              const SizedBox(width: 16),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      'Business Intelligence Reports',
                      style: Theme.of(context).textTheme.titleLarge?.copyWith(
                        fontWeight: FontWeight.bold,
                        color: colorScheme.onTertiaryContainer,
                      ),
                    ),
                    Text(
                      'Comprehensive analytics and insights',
                      style: Theme.of(context).textTheme.bodyMedium?.copyWith(
                        color: colorScheme.onTertiaryContainer.withValues(
                          alpha: 0.8,
                        ),
                      ),
                    ),
                  ],
                ),
              ),
              IconButton(
                onPressed: () => Navigator.push(
                  context,
                  MaterialPageRoute<void>(
                    builder: (context) => const GMBusinessReportScreen(),
                  ),
                ),
                icon: Icon(
                  Icons.arrow_forward_ios,
                  color: colorScheme.onTertiaryContainer,
                ),
              ),
            ],
          ),
          const SizedBox(height: 20),

          // Quick insights
          _buildQuickInsights(colorScheme),

          const SizedBox(height: 16),

          // Report summary cards
          Row(
            children: [
              Expanded(
                child: _buildReportSummaryCard(
                  'Financial Health',
                  '85% Score',
                  'Strong performance with 12% growth',
                  Icons.account_balance,
                  Colors.green,
                  colorScheme,
                ),
              ),
              const SizedBox(width: 12),
              Expanded(
                child: _buildReportSummaryCard(
                  'Operational Efficiency',
                  '78% Score',
                  'Good performance, room for improvement',
                  Icons.settings,
                  Colors.orange,
                  colorScheme,
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }

  Widget _buildQuickInsights(ColorScheme colorScheme) {
    return Container(
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: colorScheme.surface.withValues(alpha: 0.8),
        borderRadius: BorderRadius.circular(12),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            'Today\'s Key Insights',
            style: Theme.of(
              context,
            ).textTheme.titleMedium?.copyWith(fontWeight: FontWeight.bold),
          ),
          const SizedBox(height: 12),
          _buildInsightItem(
            '• Revenue is trending 15% above yesterday with strong lunch service performance',
            Icons.trending_up,
            Colors.green,
          ),
          const SizedBox(height: 8),
          _buildInsightItem(
            '• Kitchen efficiency improved by 8% after implementing new prep workflows',
            Icons.kitchen,
            Colors.blue,
          ),
          const SizedBox(height: 8),
          _buildInsightItem(
            '• Customer satisfaction scores increased to 4.7/5 based on recent feedback',
            Icons.star,
            Colors.purple,
          ),
          const SizedBox(height: 8),
          _buildInsightItem(
            '• Food waste reduced by 12% this week through better portion control',
            Icons.eco,
            Colors.teal,
          ),
        ],
      ),
    );
  }

  Widget _buildInsightItem(String text, IconData icon, Color color) {
    return Row(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Icon(icon, size: 16, color: color),
        const SizedBox(width: 8),
        Expanded(
          child: Text(
            text,
            style: Theme.of(context).textTheme.bodySmall?.copyWith(height: 1.4),
          ),
        ),
      ],
    );
  }

  Widget _buildReportSummaryCard(
    String title,
    String score,
    String description,
    IconData icon,
    Color color,
    ColorScheme colorScheme,
  ) {
    return Container(
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: colorScheme.surface.withValues(alpha: 0.9),
        borderRadius: BorderRadius.circular(12),
        border: Border.all(color: color.withValues(alpha: 0.3), width: 1),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              Icon(icon, color: color, size: 20),
              const SizedBox(width: 8),
              Expanded(
                child: Text(
                  title,
                  style: Theme.of(
                    context,
                  ).textTheme.titleSmall?.copyWith(fontWeight: FontWeight.bold),
                ),
              ),
            ],
          ),
          const SizedBox(height: 8),
          Text(
            score,
            style: Theme.of(context).textTheme.headlineSmall?.copyWith(
              fontWeight: FontWeight.bold,
              color: color,
            ),
          ),
          const SizedBox(height: 4),
          Text(
            description,
            style: Theme.of(context).textTheme.bodySmall?.copyWith(
              color: colorScheme.onSurface.withValues(alpha: 0.7),
              height: 1.3,
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildPerformanceAnalyticsSection(ColorScheme colorScheme) {
    return Container(
      padding: const EdgeInsets.all(20),
      decoration: BoxDecoration(
        color: colorScheme.surface,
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
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              Container(
                padding: const EdgeInsets.all(12),
                decoration: BoxDecoration(
                  color: colorScheme.primaryContainer,
                  borderRadius: BorderRadius.circular(12),
                ),
                child: Icon(
                  Icons.assessment,
                  color: colorScheme.onPrimaryContainer,
                  size: 24,
                ),
              ),
              const SizedBox(width: 16),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      'Performance Analytics',
                      style: Theme.of(context).textTheme.titleLarge?.copyWith(
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                    Text(
                      'Real-time business performance metrics',
                      style: Theme.of(context).textTheme.bodyMedium?.copyWith(
                        color: colorScheme.onSurface.withValues(alpha: 0.7),
                      ),
                    ),
                  ],
                ),
              ),
            ],
          ),
          const SizedBox(height: 20),

          // Performance trends chart
          _buildPerformanceTrendsChart(colorScheme),

          const SizedBox(height: 20),

          // Performance insights paragraph
          _buildPerformanceInsightsParagraph(colorScheme),

          const SizedBox(height: 16),

          // Weekly performance comparison
          _buildWeeklyPerformanceComparison(colorScheme),
        ],
      ),
    );
  }

  Widget _buildPerformanceTrendsChart(ColorScheme colorScheme) {
    return Container(
      height: 200,
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: colorScheme.surfaceContainer,
        borderRadius: BorderRadius.circular(12),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            '7-Day Performance Trends',
            style: Theme.of(
              context,
            ).textTheme.titleMedium?.copyWith(fontWeight: FontWeight.bold),
          ),
          const SizedBox(height: 12),
          Expanded(
            child: LineChart(
              LineChartData(
                gridData: FlGridData(
                  show: true,
                  drawVerticalLine: false,
                  horizontalInterval: 20,
                  getDrawingHorizontalLine: (value) => FlLine(
                    color: colorScheme.outline.withValues(alpha: 0.2),
                    strokeWidth: 1,
                  ),
                ),
                titlesData: FlTitlesData(
                  leftTitles: AxisTitles(
                    sideTitles: SideTitles(
                      showTitles: true,
                      reservedSize: 35,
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
                        final days = [
                          'Mon',
                          'Tue',
                          'Wed',
                          'Thu',
                          'Fri',
                          'Sat',
                          'Sun',
                        ];
                        return Text(
                          days[value.toInt() % days.length],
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
                  // Revenue line
                  LineChartBarData(
                    spots: const [
                      FlSpot(0, 75),
                      FlSpot(1, 78),
                      FlSpot(2, 82),
                      FlSpot(3, 79),
                      FlSpot(4, 85),
                      FlSpot(5, 88),
                      FlSpot(6, 85),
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
                  // Efficiency line
                  LineChartBarData(
                    spots: const [
                      FlSpot(0, 68),
                      FlSpot(1, 72),
                      FlSpot(2, 75),
                      FlSpot(3, 73),
                      FlSpot(4, 78),
                      FlSpot(5, 82),
                      FlSpot(6, 78),
                    ],
                    isCurved: true,
                    color: Colors.blue,
                    barWidth: 3,
                    dotData: FlDotData(show: true),
                  ),
                  // Satisfaction line
                  LineChartBarData(
                    spots: const [
                      FlSpot(0, 85),
                      FlSpot(1, 87),
                      FlSpot(2, 89),
                      FlSpot(3, 88),
                      FlSpot(4, 91),
                      FlSpot(5, 94),
                      FlSpot(6, 92),
                    ],
                    isCurved: true,
                    color: Colors.purple,
                    barWidth: 3,
                    dotData: FlDotData(show: true),
                  ),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildPerformanceInsightsParagraph(ColorScheme colorScheme) {
    return Container(
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        gradient: LinearGradient(
          begin: Alignment.topLeft,
          end: Alignment.bottomRight,
          colors: [
            colorScheme.primaryContainer.withValues(alpha: 0.3),
            colorScheme.secondaryContainer.withValues(alpha: 0.3),
          ],
        ),
        borderRadius: BorderRadius.circular(12),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              Icon(Icons.insights, color: colorScheme.primary),
              const SizedBox(width: 8),
              Text(
                'Performance Insights & Analysis',
                style: Theme.of(context).textTheme.titleMedium?.copyWith(
                  fontWeight: FontWeight.bold,
                  color: colorScheme.primary,
                ),
              ),
            ],
          ),
          const SizedBox(height: 12),
          Text(
            'This week\'s performance analysis reveals significant improvements across multiple key indicators. Revenue performance has shown consistent growth with a 13% increase compared to last week, driven primarily by enhanced customer service and optimized menu pricing strategies. The green revenue trend line demonstrates strong momentum with peak performance on Friday (88%) and sustained high levels throughout the weekend.',
            style: Theme.of(context).textTheme.bodyMedium?.copyWith(
              height: 1.6,
              color: colorScheme.onSurface.withValues(alpha: 0.9),
            ),
          ),
          const SizedBox(height: 12),
          Text(
            'Operational efficiency metrics (blue line) show steady improvement from 68% on Monday to 78% by Sunday, indicating successful implementation of new kitchen workflows and staff training programs. The 10-point improvement represents significant operational optimization and suggests continued upward trends in the coming weeks.',
            style: Theme.of(context).textTheme.bodyMedium?.copyWith(
              height: 1.6,
              color: colorScheme.onSurface.withValues(alpha: 0.9),
            ),
          ),
          const SizedBox(height: 12),
          Text(
            'Customer satisfaction scores (purple line) maintain exceptionally high levels, consistently above 85% with a peak of 94% on Saturday. This outstanding performance reflects the positive impact of recent service quality initiatives and staff training investments. The correlation between high satisfaction scores and revenue growth validates our customer-centric approach.',
            style: Theme.of(context).textTheme.bodyMedium?.copyWith(
              height: 1.6,
              color: colorScheme.onSurface.withValues(alpha: 0.9),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildWeeklyPerformanceComparison(ColorScheme colorScheme) {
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
            'Weekly Performance Comparison',
            style: Theme.of(
              context,
            ).textTheme.titleMedium?.copyWith(fontWeight: FontWeight.bold),
          ),
          const SizedBox(height: 16),

          Row(
            children: [
              Expanded(
                child: _buildComparisonMetric(
                  'Revenue Growth',
                  '+13%',
                  'vs last week',
                  Colors.green,
                  Icons.trending_up,
                ),
              ),
              const SizedBox(width: 12),
              Expanded(
                child: _buildComparisonMetric(
                  'Cost Efficiency',
                  '+8%',
                  'improvement',
                  Colors.blue,
                  Icons.savings,
                ),
              ),
            ],
          ),
          const SizedBox(height: 12),
          Row(
            children: [
              Expanded(
                child: _buildComparisonMetric(
                  'Customer Rating',
                  '4.8/5',
                  '+0.3 points',
                  Colors.purple,
                  Icons.star,
                ),
              ),
              const SizedBox(width: 12),
              Expanded(
                child: _buildComparisonMetric(
                  'Staff Productivity',
                  '+15%',
                  'increased output',
                  Colors.orange,
                  Icons.people,
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }

  Widget _buildComparisonMetric(
    String title,
    String value,
    String subtitle,
    Color color,
    IconData icon,
  ) {
    return Container(
      padding: const EdgeInsets.all(12),
      decoration: BoxDecoration(
        color: color.withValues(alpha: 0.1),
        borderRadius: BorderRadius.circular(8),
        border: Border.all(color: color.withValues(alpha: 0.3), width: 1),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              Icon(icon, color: color, size: 16),
              const SizedBox(width: 4),
              Expanded(
                child: Text(
                  title,
                  style: Theme.of(context).textTheme.bodySmall?.copyWith(
                    fontWeight: FontWeight.w600,
                    color: color,
                  ),
                ),
              ),
            ],
          ),
          const SizedBox(height: 4),
          Text(
            value,
            style: Theme.of(context).textTheme.titleLarge?.copyWith(
              fontWeight: FontWeight.bold,
              color: color,
            ),
          ),
          Text(
            subtitle,
            style: Theme.of(context).textTheme.bodySmall?.copyWith(
              color: color.withValues(alpha: 0.8),
            ),
          ),
        ],
      ),
    );
  }
}

class _MetricTile {
  final String title;
  final String subtitle;
  final String value;
  final IconData icon;
  final Color color;
  final Widget Function() route;

  _MetricTile({
    required this.title,
    required this.subtitle,
    required this.value,
    required this.icon,
    required this.color,
    required this.route,
  });
}
