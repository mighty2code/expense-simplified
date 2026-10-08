import 'package:fl_chart/fl_chart.dart';
import 'package:flutter/material.dart';
import 'package:expense_simplified/core/constants/strings.dart';
import 'package:expense_simplified/core/theme/app_colors.dart';
import 'package:expense_simplified/core/theme/app_text_theme.dart';
import 'package:expense_simplified/core/theme/app_theme.dart';
import 'package:expense_simplified/core/utils/extensions.dart';
import 'package:expense_simplified/core/widgets/custom_dropdown.dart';

class CustomLineGraph extends StatefulWidget {
  final List<String> filters;
  final String selectedFilter;
  final ValueChanged<String?>? onFilterChanged;
  final List<String> xLabels;
  final List<LineData> linesData; // multiple curves
  final double intervalY;
  final double? minY;
  final double? maxY;
  final double? aspectRatio;
  final String? title;

  const CustomLineGraph({
    super.key,
    this.filters = const [],
    this.selectedFilter = '',
    this.onFilterChanged,
    required this.xLabels,
    required this.linesData,
    this.intervalY = 10,
    this.minY,
    this.maxY,
    this.aspectRatio,
    this.title,
  });

  @override
  State<CustomLineGraph> createState() => _CustomLineGraphState();
}

class _CustomLineGraphState extends State<CustomLineGraph> with SingleTickerProviderStateMixin {
  late AnimationController _controller;
  late Animation<double> _glowAnimation;

  @override
  void initState() {
    super.initState();
    _controller = AnimationController(vsync: this, duration: const Duration(seconds: 2))..repeat(reverse: true);

    _glowAnimation = Tween<double>(begin: 3, end: 14).animate(CurvedAnimation(parent: _controller, curve: Curves.easeInOut));
  }

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final isLightTheme = AppThemes.isLightTheme(context);

    return Column(
      children: [
        // Header + Dropdown
        Container(
          margin: EdgeInsets.only(top: Dimensions.h(20)),
          padding: EdgeInsets.only(
            left: Dimensions.w(20),
            right: Dimensions.w(25),
            top: widget.filters.isEmpty ? Dimensions.h(10) : 0,
            bottom: widget.filters.isEmpty ? Dimensions.h(10) : 0,
          ),
          color: widget.title != null ? null : (isLightTheme ? AppColors.darkBackground.op(0.05) : theme.colorScheme.surface),
          child: Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Text(widget.title ?? AppStrings.graph, style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold)),
              if (widget.filters.isNotEmpty)
                CustomDropdown(selectedValue: widget.selectedFilter, options: widget.filters, onChange: widget.onFilterChanged),
            ],
          ),
        ),
        SizedBox(height: Dimensions.h(15)),

        // Chart
        AnimatedBuilder(
          animation: _glowAnimation,
          builder: (context, _) {
            return Container(
              padding: EdgeInsets.only(top: Dimensions.h(20), bottom: Dimensions.h(20), left: Dimensions.w(20), right: Dimensions.w(25)),
              child: AspectRatio(
                aspectRatio: widget.aspectRatio ?? 1.6,
                child: LineChart(
                  LineChartData(
                    minX: 0,
                    maxX: 6,
                    minY: widget.minY,
                    maxY: widget.maxY,
                    lineTouchData: LineTouchData(
                      enabled: true,
                      touchTooltipData: LineTouchTooltipData(
                        getTooltipItems: (touchedSpots) {
                          return touchedSpots.map((barSpot) {
                            final textStyle = TextStyle(
                              color: AppColors.white, // text color
                              fontWeight: FontWeight.bold,
                            );
                            return LineTooltipItem(
                              '${barSpot.y}', // text you want to show
                              textStyle,
                            );
                          }).toList();
                        },
                      ),
                    ),
                    titlesData: FlTitlesData(
                      leftTitles: AxisTitles(
                        sideTitles: SideTitles(
                          interval: widget.intervalY,
                          showTitles: true,
                          reservedSize: 40,
                          getTitlesWidget: (value, meta) {
                            return Text(
                              value.toK,
                              style: AppTextStyle.afacad(color: theme.colorScheme.onSurface.withAlpha(200), fontSize: 16.sp),
                            );
                          },
                        ),
                      ),
                      bottomTitles: AxisTitles(
                        sideTitles: SideTitles(
                          showTitles: true,
                          interval: 1,
                          getTitlesWidget: (value, meta) {
                            if (value.toInt() >= 0 && value.toInt() < widget.xLabels.length) {
                              return Padding(
                                padding: const EdgeInsets.only(top: 2),
                                child: Text(widget.xLabels[value.toInt()], style: AppTextStyle.afacad(fontSize: 16, color: Colors.grey)),
                              );
                            }
                            return const SizedBox.shrink();
                          },
                        ),
                      ),
                      topTitles: AxisTitles(sideTitles: SideTitles(showTitles: false)),
                      rightTitles: AxisTitles(sideTitles: SideTitles(showTitles: false)),
                    ),

                    lineBarsData: widget.linesData
                        .map(
                          (line) => LineChartBarData(
                            spots: line.spots,
                            gradient: LinearGradient(colors: line.colors),
                            barWidth: 2,
                            isStrokeCapRound: true,
                            dotData: FlDotData(
                              show: true,
                              getDotPainter: (spot, percent, barData, index) {
                                // show only last point
                                if (index == line.spots.length - 1) {
                                  return _GlowDotPainter(
                                    dotColor: line.colors.last,
                                    glowRadius: _glowAnimation.value,
                                    borderColor: Theme.of(context).colorScheme.onSurface,
                                  );
                                }
                                return FlDotCirclePainter(color: Colors.transparent); // hide others
                              },
                            ),
                          ),
                        )
                        .toList(),
                    gridData: FlGridData(
                      drawVerticalLine: false,
                      horizontalInterval: widget.intervalY,
                      getDrawingHorizontalLine: (value) {
                        return FlLine(color: theme.colorScheme.onSurface.withAlpha(20), dashArray: [4]);
                      },
                    ),
                    borderData: FlBorderData(
                      // show: false,
                      border: Border(
                        // top: BorderSide(style: BorderStyle.solid, color: theme.colorScheme.onSurface.withAlpha(20)),
                        bottom: BorderSide(style: BorderStyle.solid, color: theme.colorScheme.onSurface.withAlpha(20)),
                      ),
                    ),
                  ),
                ),
              ),
            );
          },
        ),

        6.verticalGap,

        // Legends
        if (widget.linesData.length > 1)
          Padding(
            padding: EdgeInsets.only(left: Dimensions.w(20), right: Dimensions.w(25)),
            child: Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              spacing: Dimensions.w(8),
              children: widget.linesData.map((line) {
                return Expanded(
                  child: Container(
                    padding: EdgeInsets.all(10.w),
                    decoration: BoxDecoration(
                      border: Border.all(color: Color(0xFF3C4146)),
                      borderRadius: BorderRadius.circular(6),
                    ),
                    child: Row(
                      children: [
                        Container(
                          width: Dimensions.w(22),
                          height: Dimensions.w(22),
                          decoration: BoxDecoration(color: line.colors.last, borderRadius: BorderRadius.circular(6)),
                        ),
                        Flexible(child: 10.horizontalGap),
                        Text(line.label, style: AppTextStyle.afacad(fontSize: 16)),
                      ],
                    ),
                  ),
                );
              }).toList(),
            ),
          ),
      ],
    );
  }
}

class _GlowDotPainter extends FlDotPainter {
  final Color dotColor;
  final Color borderColor;
  final double glowRadius;

  _GlowDotPainter({required this.dotColor, required this.borderColor, this.glowRadius = 9});

  @override
  void draw(Canvas canvas, FlSpot spot, Offset offsetInCanvas) {
    final dotCenter = offsetInCanvas;

    // Sizes
    const innerRadius = 5.0; // 2 px circle
    const borderWidth = 0.8; // <1 px
    final haloRadius = glowRadius; // halo blur radius

    // Halo effect (outermost)
    final haloPaint = Paint()
      ..color = dotColor.op(0.4)
      ..maskFilter = MaskFilter.blur(BlurStyle.normal, haloRadius);
    canvas.drawCircle(dotCenter, innerRadius + haloRadius, haloPaint);

    // White border (thin)
    final borderPaint = Paint()
      ..color = borderColor
      ..style = PaintingStyle.stroke
      ..strokeWidth = borderWidth;
    canvas.drawCircle(dotCenter, innerRadius + borderWidth, borderPaint);

    // Inner circle
    final dotPaint = Paint()..color = dotColor;
    canvas.drawCircle(dotCenter, innerRadius, dotPaint);
  }

  @override
  Size getSize(FlSpot spot) {
    // Return the full size needed for halo + border + dot
    const innerRadius = 5;
    final haloRadius = glowRadius;
    return Size((innerRadius + haloRadius) * 2, (innerRadius + haloRadius) * 2);
  }

  @override
  FlDotPainter lerp(FlDotPainter a, FlDotPainter b, double t) {
    // Simple linear interpolation between two dot painters
    if (a is _GlowDotPainter && b is _GlowDotPainter) {
      final lerpedDotColor = Color.lerp(a.dotColor, b.dotColor, t)!;
      final lerpedBorderColor = Color.lerp(a.borderColor, b.borderColor, t)!;
      return _GlowDotPainter(dotColor: lerpedDotColor, borderColor: lerpedBorderColor);
    }
    return this;
  }

  @override
  Color get mainColor => dotColor;

  @override
  List<Object?> get props => [dotColor, borderColor];
}

class LineData {
  final List<Color> colors;
  final List<FlSpot> spots;
  final String label;

  LineData({required this.colors, required this.spots, required this.label});
}
