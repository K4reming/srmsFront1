# Dishes Charts Feature Enhancement

## Overview

Enhanced the "Most & Least Ordered Dishes" section to display **two separate charts** instead of a single combined chart for better data visualization and analysis.

## What Changed

### Before

- Single bar chart showing both most and least ordered dishes together
- All data points in one visualization
- Limited visual distinction between high and low performers

### After

- **Two separate charts**:
  1. **Most Ordered Dishes Chart** (Green theme)
  2. **Least Ordered Dishes Chart** (Red theme)

## Features

### Most Ordered Dishes Chart

- **Green color scheme** indicating success/popularity
- **Trending up icon** in the header
- Shows top 4 dishes: Pizza (145), Pasta (132), Burger (98), Salad (87)
- **Data summary section** below the chart with exact order counts
- Scale: 0-150 orders

### Least Ordered Dishes Chart

- **Red color scheme** indicating areas needing attention
- **Trending down icon** in the header
- Shows bottom 4 dishes: Soup (12), Fish (8), Steak (15), Dessert (5)
- **Data summary section** below the chart with exact order counts
- Scale: 0-50 orders

## How to Access

1. Navigate to **General Manager Dashboard**
2. Scroll to the metrics section
3. Click on the **"Most Ordered"** tile (Pizza icon)
4. View both charts with detailed breakdowns

## Benefits

- **Clear visual separation** between high and low performing dishes
- **Better data analysis** with dedicated scales for each chart
- **Immediate insights** from color-coded themes (green = good, red = needs attention)
- **Detailed statistics** with exact order counts
- **Professional presentation** with proper spacing and organization

## Technical Implementation

- Modified `gm_metric_details_screen.dart`
- Added conditional rendering for dishes-specific charts
- Created separate chart building methods:
  - `_buildMostOrderedChart()`
  - `_buildLeastOrderedChart()`
- Added data summary components with `_buildDishStat()` helper method
- Maintained existing functionality for other metrics

## Future Enhancements

- Add date range filtering for dish performance
- Include profit margin data per dish
- Add trend arrows for week-over-week changes
- Implement dish recommendation system based on performance data
