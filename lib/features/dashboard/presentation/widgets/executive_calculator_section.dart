import 'package:material_ui/material_ui.dart';
import 'package:remas_land_executive_insights/core/utils/extensions.dart';
import 'package:remas_land_executive_insights/features/dashboard/domain/entities/executive_overview.dart';
import 'package:remas_land_executive_insights/features/dashboard/presentation/controllers/dashboard_controller.dart';
import 'package:remas_land_executive_insights/themes/app_colors.dart';
import 'package:remas_land_executive_insights/themes/app_typography.dart';

/// Executive Calculation & Financial Tools (2x2 ratios + interactive 4-mode calculator).
class ExecutiveCalculatorSection extends StatefulWidget {
  const ExecutiveCalculatorSection({
    required this.controller,
    super.key,
  });

  final DashboardController controller;

  @override
  State<ExecutiveCalculatorSection> createState() =>
      _ExecutiveCalculatorSectionState();
}

class _ExecutiveCalculatorSectionState
    extends State<ExecutiveCalculatorSection> {
  late final TextEditingController _inputAController;
  late final TextEditingController _inputBController;

  @override
  void initState() {
    super.initState();
    _inputAController = TextEditingController(
      text: widget.controller.defaultTextA(),
    );
    _inputBController = TextEditingController(
      text: widget.controller.defaultTextB(),
    );
  }

  @override
  void dispose() {
    _inputAController.dispose();
    _inputBController.dispose();
    super.dispose();
  }

  void _onModeSelected(ExecutiveCalculatorMode mode) {
    widget.controller.switchCalculatorMode(mode);
    _inputAController.text = widget.controller.defaultTextA();
    _inputBController.text = widget.controller.defaultTextB();
  }

  @override
  Widget build(BuildContext context) {
    final l10n = context.l10n;
    final semantic = context.semanticColors;
    final colorScheme = context.colorScheme;
    final textTheme = context.textTheme;
    final isDark = context.theme.brightness == Brightness.dark;
    final overview = widget.controller.overview;

    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            Expanded(
              child: Text(
                l10n.calcSectionTitle,
                style: textTheme.titleMedium?.copyWith(
                  fontSize: 18,
                  fontWeight: FontWeight.w700,
                  color: colorScheme.onSurface,
                ),
              ),
            ),
            Icon(
              Icons.calculate_outlined,
              size: 22,
              color: semantic.dashboardPrimaryText,
            ),
          ],
        ),
        const SizedBox(height: 12),
        Row(
          children: [
            Expanded(
              child: _RatioTile(
                label: l10n.ratioMargin,
                value: overview.netProfitMarginDisplay,
                valueColor: semantic.success,
              ),
            ),
            const SizedBox(width: 12),
            Expanded(
              child: _RatioTile(
                label: l10n.ratioBranchAvg,
                value: overview.avgBranchRevenueDisplay,
                valueColor: colorScheme.onSurface,
              ),
            ),
          ],
        ),
        const SizedBox(height: 12),
        Row(
          children: [
            Expanded(
              child: _RatioTile(
                label: l10n.ratioRoi,
                value: overview.expenseReturnDisplay,
                valueColor: AppColors.primaryBlue,
              ),
            ),
            const SizedBox(width: 12),
            Expanded(
              child: _RatioTile(
                label: l10n.ratioRunRate,
                value: overview.annualRunRateDisplay,
                valueColor: colorScheme.onSurface,
              ),
            ),
          ],
        ),
        const SizedBox(height: 12),
        Container(
          padding: const EdgeInsets.all(16),
          decoration: BoxDecoration(
            color: semantic.dashboardCard,
            borderRadius: BorderRadius.circular(20),
            border: Border.all(color: semantic.dashboardBorder),
            boxShadow: [
              BoxShadow(
                color: AppColors.deepNavyDark
                    .withValues(alpha: isDark ? 0.25 : 0.04),
                blurRadius: 8,
                offset: const Offset(0, 2),
              ),
            ],
          ),
          child: AnimatedBuilder(
            animation: widget.controller,
            builder: (context, _) {
              final mode = widget.controller.calculatorMode;
              final (res1, res2) = widget.controller.computeResults();
              final (labelA, labelB, resLabel1, resLabel2) = switch (mode) {
                ExecutiveCalculatorMode.margin => (
                    l10n.calcInRevenue,
                    l10n.calcInCosts,
                    l10n.calcResProfit,
                    l10n.calcResMargin,
                  ),
                ExecutiveCalculatorMode.vat => (
                    l10n.calcInBaseAmount,
                    l10n.calcInVatRate,
                    l10n.calcResVatAmount,
                    l10n.calcResTotalVat,
                  ),
                ExecutiveCalculatorMode.breakeven => (
                    l10n.calcInFixedCosts,
                    l10n.calcInUnitMargin,
                    l10n.calcResBreakOrders,
                    l10n.calcResBreakRev,
                  ),
                ExecutiveCalculatorMode.growth => (
                    l10n.calcInCurrentRev,
                    l10n.calcInGrowthRate,
                    l10n.calcResProjMonthly,
                    l10n.calcResProjAnnual,
                  ),
              };

              final tabs = <(ExecutiveCalculatorMode, String)>[
                (ExecutiveCalculatorMode.margin, l10n.calcTabMargin),
                (ExecutiveCalculatorMode.vat, l10n.calcTabVat),
                (ExecutiveCalculatorMode.breakeven, l10n.calcTabBreak),
                (ExecutiveCalculatorMode.growth, l10n.calcTabGrowth),
              ];

              return Column(
                crossAxisAlignment: CrossAxisAlignment.stretch,
                children: [
                  SingleChildScrollView(
                    scrollDirection: Axis.horizontal,
                    child: Row(
                      children: [
                        for (var i = 0; i < tabs.length; i++) ...[
                          if (i > 0) const SizedBox(width: 6),
                          Builder(
                            builder: (context) {
                              final (tabMode, tabLabel) = tabs[i];
                              final isActive = tabMode == mode;
                              return Material(
                                color: isActive
                                    ? AppColors.primaryBlue
                                    : (isDark
                                        ? semantic.dashboardSurfaceHigh
                                        : semantic.dashboardSurfaceLow),
                                borderRadius: BorderRadius.circular(999),
                                child: InkWell(
                                  key: Key('calc_tab_${tabMode.name}'),
                                  borderRadius: BorderRadius.circular(999),
                                  onTap: () => _onModeSelected(tabMode),
                                  child: Padding(
                                    padding: const EdgeInsets.symmetric(
                                      horizontal: 12,
                                      vertical: 6,
                                    ),
                                    child: Text(
                                      tabLabel,
                                      style: textTheme.labelSmall?.copyWith(
                                        fontWeight: FontWeight.w600,
                                        color: isActive
                                            ? const Color(0xFFE9EEFF)
                                            : colorScheme.onSurfaceVariant,
                                      ),
                                    ),
                                  ),
                                ),
                              );
                            },
                          ),
                        ],
                      ],
                    ),
                  ),
                  const SizedBox(height: 14),
                  Row(
                    children: [
                      Expanded(
                        child: _CalcInputBox(
                          fieldKey: const Key('calc_input_a'),
                          label: labelA,
                          controller: _inputAController,
                          onChanged: (v) =>
                              widget.controller.updateInputs(rawA: v),
                        ),
                      ),
                      const SizedBox(width: 12),
                      Expanded(
                        child: _CalcInputBox(
                          fieldKey: const Key('calc_input_b'),
                          label: labelB,
                          controller: _inputBController,
                          onChanged: (v) =>
                              widget.controller.updateInputs(rawB: v),
                        ),
                      ),
                    ],
                  ),
                  const SizedBox(height: 14),
                  Container(
                    padding: const EdgeInsets.all(12),
                    decoration: BoxDecoration(
                      color: isDark
                          ? semantic.dashboardSurfaceHigh
                          : semantic.dashboardSurfaceLow,
                      borderRadius: BorderRadius.circular(16),
                    ),
                    child: Row(
                      children: [
                        Expanded(
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Text(
                                resLabel1,
                                style: textTheme.labelSmall?.copyWith(
                                  color: colorScheme.onSurfaceVariant,
                                ),
                              ),
                              const SizedBox(height: 2),
                              Text(
                                res1,
                                key: const Key('calc_result_1'),
                                style: AppTypography.kpiStyle(
                                  context,
                                  fontSize: 18,
                                  fontWeight: FontWeight.w700,
                                  color: colorScheme.onSurface,
                                ),
                              ),
                            ],
                          ),
                        ),
                        const SizedBox(width: 12),
                        Expanded(
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Text(
                                resLabel2,
                                style: textTheme.labelSmall?.copyWith(
                                  color: colorScheme.onSurfaceVariant,
                                ),
                              ),
                              const SizedBox(height: 2),
                              Text(
                                res2,
                                key: const Key('calc_result_2'),
                                style: AppTypography.kpiStyle(
                                  context,
                                  fontSize: 18,
                                  fontWeight: FontWeight.w700,
                                  color: semantic.success,
                                ),
                              ),
                            ],
                          ),
                        ),
                      ],
                    ),
                  ),
                ],
              );
            },
          ),
        ),
      ],
    );
  }
}

class _RatioTile extends StatelessWidget {
  const _RatioTile({
    required this.label,
    required this.value,
    required this.valueColor,
  });

  final String label;
  final String value;
  final Color valueColor;

  @override
  Widget build(BuildContext context) {
    final semantic = context.semanticColors;
    final colorScheme = context.colorScheme;

    return Container(
      padding: const EdgeInsets.all(12),
      decoration: BoxDecoration(
        color: semantic.dashboardCard,
        borderRadius: BorderRadius.circular(16),
        border: Border.all(color: semantic.dashboardBorder),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            label,
            style: context.textTheme.labelSmall?.copyWith(
              color: colorScheme.onSurfaceVariant,
            ),
            maxLines: 1,
            overflow: TextOverflow.ellipsis,
          ),
          const SizedBox(height: 4),
          Text(
            value,
            style: AppTypography.kpiStyle(
              context,
              fontSize: 18,
              fontWeight: FontWeight.w700,
              color: valueColor,
            ),
          ),
        ],
      ),
    );
  }
}

class _CalcInputBox extends StatelessWidget {
  const _CalcInputBox({
    required this.fieldKey,
    required this.label,
    required this.controller,
    required this.onChanged,
  });

  final Key fieldKey;
  final String label;
  final TextEditingController controller;
  final ValueChanged<String> onChanged;

  @override
  Widget build(BuildContext context) {
    final semantic = context.semanticColors;
    final colorScheme = context.colorScheme;

    final border = OutlineInputBorder(
      borderRadius: BorderRadius.circular(12),
      borderSide: BorderSide(color: semantic.dashboardBorder),
    );

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          label,
          style: context.textTheme.labelSmall?.copyWith(
            color: colorScheme.onSurfaceVariant,
          ),
          maxLines: 1,
          overflow: TextOverflow.ellipsis,
        ),
        const SizedBox(height: 4),
        TextField(
          key: fieldKey,
          controller: controller,
          keyboardType: const TextInputType.numberWithOptions(decimal: true),
          textDirection: TextDirection.ltr,
          onChanged: onChanged,
          style: AppTypography.kpiStyle(
            context,
            fontSize: 15,
            fontWeight: FontWeight.w600,
            color: colorScheme.onSurface,
          ),
          decoration: InputDecoration(
            filled: true,
            fillColor: semantic.dashboardSurfaceLow,
            isDense: true,
            contentPadding: const EdgeInsets.symmetric(
              horizontal: 12,
              vertical: 10,
            ),
            border: border,
            enabledBorder: border,
            focusedBorder: border.copyWith(
              borderSide: BorderSide(
                color: semantic.dashboardPrimaryText,
                width: 1.5,
              ),
            ),
          ),
        ),
      ],
    );
  }
}
