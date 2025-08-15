import 'package:flutter/material.dart';
import 'summary_card.dart';
import 'summary_card_skeleton.dart';
import 'summary_card_model.dart';

class DashboardSummaryStrip extends StatefulWidget {
  final bool isLoading;

  const DashboardSummaryStrip({super.key, this.isLoading = false});

  @override
  State<DashboardSummaryStrip> createState() => _DashboardSummaryStripState();
}

class _DashboardSummaryStripState extends State<DashboardSummaryStrip> {
  @override
  Widget build(BuildContext context) {
    final screenWidth = MediaQuery.of(context).size.width;

    // Responsive breakpoints
    final isXS = screenWidth < 600;
    final isSM = screenWidth >= 600 && screenWidth < 840;
    final isMD = screenWidth >= 840 && screenWidth < 1200;

    // Horizontal padding based on breakpoint
    final horizontalPadding = isXS
        ? 16.0
        : isSM
        ? 20.0
        : isMD
        ? 24.0
        : 28.0;

    // Card gap
    final cardGap = isXS
        ? 12.0
        : isSM
        ? 14.0
        : isMD
        ? 16.0
        : 20.0;

    return Container(
      padding: EdgeInsets.symmetric(
        horizontal: horizontalPadding,
        vertical: 16,
      ),
      child: widget.isLoading
          ? _buildLoadingState(cardGap, isXS, isSM, isMD)
          : _buildContent(cardGap, isXS, isSM, isMD),
    );
  }

  Widget _buildContent(double cardGap, bool isXS, bool isSM, bool isMD) {
    final summaryData = DashboardSummaryData.getDummyData(context);

    return isXS || isSM
        ? _buildHorizontalScroll(summaryData, cardGap)
        : _buildGrid(summaryData, cardGap, isMD);
  }

  Widget _buildLoadingState(double cardGap, bool isXS, bool isSM, bool isMD) {
    const skeletonCount = 10; // Number of skeleton cards to show

    return isXS || isSM
        ? _buildHorizontalScrollSkeleton(skeletonCount, cardGap)
        : _buildGridSkeleton(skeletonCount, cardGap, isMD);
  }

  Widget _buildHorizontalScroll(List<SummaryCardData> data, double gap) {
    return SizedBox(
      height: 120,
      child: ListView.separated(
        scrollDirection: Axis.horizontal,
        physics: const BouncingScrollPhysics(),
        itemCount: data.length,
        separatorBuilder: (context, index) => SizedBox(width: gap),
        itemBuilder: (context, index) => SizedBox(
          width: 200, // Fixed width for horizontal scroll
          child: SummaryCard(data: data[index]),
        ),
      ),
    );
  }

  Widget _buildHorizontalScrollSkeleton(int count, double gap) {
    return SizedBox(
      height: 120,
      child: ListView.separated(
        scrollDirection: Axis.horizontal,
        physics: const BouncingScrollPhysics(),
        itemCount: count,
        separatorBuilder: (context, index) => SizedBox(width: gap),
        itemBuilder: (context, index) =>
            const SizedBox(width: 200, child: SummaryCardSkeleton()),
      ),
    );
  }

  Widget _buildGrid(List<SummaryCardData> data, double gap, bool isMD) {
    // Two-row grid for MD/LG breakpoints
    final crossAxisCount = isMD ? 5 : 6; // Responsive grid columns
    final childAspectRatio = isMD ? 1.8 : 2.0;

    return GridView.builder(
      shrinkWrap: true,
      physics: const NeverScrollableScrollPhysics(),
      gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
        crossAxisCount: crossAxisCount,
        childAspectRatio: childAspectRatio,
        crossAxisSpacing: gap,
        mainAxisSpacing: gap,
      ),
      itemCount: data.length,
      itemBuilder: (context, index) => SummaryCard(data: data[index]),
    );
  }

  Widget _buildGridSkeleton(int count, double gap, bool isMD) {
    final crossAxisCount = isMD ? 5 : 6;
    final childAspectRatio = isMD ? 1.8 : 2.0;

    return GridView.builder(
      shrinkWrap: true,
      physics: const NeverScrollableScrollPhysics(),
      gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
        crossAxisCount: crossAxisCount,
        childAspectRatio: childAspectRatio,
        crossAxisSpacing: gap,
        mainAxisSpacing: gap,
      ),
      itemCount: count,
      itemBuilder: (context, index) => const SummaryCardSkeleton(),
    );
  }
}
