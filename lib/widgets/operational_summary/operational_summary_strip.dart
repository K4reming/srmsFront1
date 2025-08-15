import 'package:flutter/material.dart';
import 'operational_summary_card.dart';
import 'operational_summary_model.dart';

class OperationalSummaryStrip extends StatelessWidget {
  const OperationalSummaryStrip({super.key});

  @override
  Widget build(BuildContext context) {
    final screenWidth = MediaQuery.of(context).size.width;
    final operationalData = OperationalSummaryData.getDummyData(context);

    // Responsive breakpoints
    final isXS = screenWidth < 600;
    final isSM = screenWidth >= 600 && screenWidth < 840;
    final isMD = screenWidth >= 840 && screenWidth < 1200;

    // Horizontal padding based on breakpoint
    final horizontalPadding = isXS
        ? 12.0 // Reduced from 16.0
        : isSM
        ? 16.0 // Reduced from 20.0
        : isMD
        ? 20.0 // Reduced from 24.0
        : 24.0; // Reduced from 28.0

    // Card gap
    final cardGap = isXS
        ? 8.0 // Reduced from 12.0
        : isSM
        ? 10.0 // Reduced from 14.0
        : isMD
        ? 12.0 // Reduced from 16.0
        : 16.0; // Reduced from 20.0

    return Container(
      padding: EdgeInsets.only(
        left: horizontalPadding,
        right: horizontalPadding,
        top: 2, // Further reduced from 4
        bottom: 4, // Further reduced from 8
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          // Section header
          Padding(
            padding: const EdgeInsets.only(bottom: 4), // Further reduced from 8
            child: Text(
              'Operational Summary',
              style: Theme.of(context).textTheme.labelLarge?.copyWith(
                // Changed from titleSmall for smaller text
                fontWeight: FontWeight.w600,
                color: Theme.of(context).colorScheme.onSurface,
              ),
            ),
          ),
          // Cards layout
          isXS || isSM
              ? _buildHorizontalScroll(operationalData, cardGap)
              : _buildGrid(operationalData, cardGap),
        ],
      ),
    );
  }

  Widget _buildHorizontalScroll(List<OperationalCardData> data, double gap) {
    return SizedBox(
      height: 70, // Further reduced from 90
      child: ListView.separated(
        scrollDirection: Axis.horizontal,
        physics: const BouncingScrollPhysics(),
        itemCount: data.length,
        separatorBuilder: (context, index) => SizedBox(width: gap),
        itemBuilder: (context, index) => SizedBox(
          width: 120, // Further reduced from 140
          child: OperationalSummaryCard(data: data[index]),
        ),
      ),
    );
  }

  Widget _buildGrid(List<OperationalCardData> data, double gap) {
    // More flexible grid for tablets - increased aspect ratio for smaller height
    return GridView.builder(
      shrinkWrap: true,
      physics: const NeverScrollableScrollPhysics(),
      gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
        crossAxisCount: 2,
        childAspectRatio:
            4.0, // Further increased from 3.0 for much smaller height
        crossAxisSpacing: gap,
        mainAxisSpacing: gap,
      ),
      itemCount: data.length,
      itemBuilder: (context, index) =>
          OperationalSummaryCard(data: data[index]),
    );
  }
}
