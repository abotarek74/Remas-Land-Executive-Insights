import 'dart:math' as math;

import 'package:material_ui/material_ui.dart';
import 'package:remas_land_executive_insights/features/dashboard/domain/entities/executive_overview.dart';
import 'package:remas_land_executive_insights/features/dashboard/domain/usecases/get_executive_overview_usecase.dart';

/// Manages Executive Overview state: selected period, overview data, and calculator tools.
class DashboardController extends ChangeNotifier {
  DashboardController({
    required this.getExecutiveOverview,
  }) {
    _overview = getExecutiveOverview(_selectedPeriod);
    _applyCalculatorDefaults(_calculatorMode);
  }

  final GetExecutiveOverviewUseCase getExecutiveOverview;

  DashboardPeriod _selectedPeriod = DashboardPeriod.month;
  late ExecutiveOverview _overview;
  ExecutiveCalculatorMode _calculatorMode = ExecutiveCalculatorMode.margin;

  double _inputA = 4820;
  double _inputB = 3640;

  DashboardPeriod get selectedPeriod => _selectedPeriod;
  ExecutiveOverview get overview => _overview;
  ExecutiveCalculatorMode get calculatorMode => _calculatorMode;
  double get inputA => _inputA;
  double get inputB => _inputB;

  void selectPeriod(DashboardPeriod period) {
    if (_selectedPeriod == period) {
      return;
    }
    _selectedPeriod = period;
    _overview = getExecutiveOverview(period);
    notifyListeners();
  }

  void switchCalculatorMode(ExecutiveCalculatorMode mode) {
    _calculatorMode = mode;
    _applyCalculatorDefaults(mode);
    notifyListeners();
  }

  void updateInputs({String? rawA, String? rawB}) {
    if (rawA != null) {
      _inputA = double.tryParse(rawA.trim()) ?? 0;
    }
    if (rawB != null) {
      _inputB = double.tryParse(rawB.trim()) ?? 0;
    }
    notifyListeners();
  }

  void _applyCalculatorDefaults(ExecutiveCalculatorMode mode) {
    switch (mode) {
      case ExecutiveCalculatorMode.margin:
        _inputA = 4820;
        _inputB = 3640;
      case ExecutiveCalculatorMode.vat:
        _inputA = 1000;
        _inputB = 15;
      case ExecutiveCalculatorMode.breakeven:
        _inputA = 960;
        _inputB = 85;
      case ExecutiveCalculatorMode.growth:
        _inputA = 4820;
        _inputB = 15;
    }
  }

  String defaultTextA() => _formatInput(_inputA);
  String defaultTextB() => _formatInput(_inputB);

  String _formatInput(double value) {
    if (value == value.roundToDouble()) {
      return value.toInt().toString();
    }
    return value.toString();
  }

  /// Returns the two formatted result strings `(result1, result2)` matching the Stitch calculator.
  (String, String) computeResults() {
    switch (_calculatorMode) {
      case ExecutiveCalculatorMode.margin:
        final profit = _inputA - _inputB;
        final pct = _inputA > 0 ? (profit / _inputA) * 100 : 0.0;
        return ('${_formatCompactThousands(profit)}K', '${pct.toStringAsFixed(1)}%');
      case ExecutiveCalculatorMode.vat:
        final vat = _inputA * (_inputB / 100);
        final total = _inputA + vat;
        return ('${vat.toStringAsFixed(1)}K', '${total.toStringAsFixed(1)}K');
      case ExecutiveCalculatorMode.breakeven:
        final orders = _inputB > 0 ? ((_inputA * 1000) / _inputB).ceil() : 0;
        final rev = (orders * 261.7 / 1000).round();
        return (_formatIntegerWithCommas(orders), '${rev}K');
      case ExecutiveCalculatorMode.growth:
        final monthly = _inputA * (1 + _inputB / 100);
        final annual = (monthly * 12) / 1000;
        return ('${monthly.round()}K', '${annual.toStringAsFixed(1)}M');
    }
  }

  String _formatCompactThousands(double value) {
    final rounded = value.round();
    if ((value - rounded).abs() < 0.05) {
      return _formatIntegerWithCommas(rounded);
    }
    return value.toStringAsFixed(1);
  }

  String _formatIntegerWithCommas(int number) {
    final isNegative = number < 0;
    final digits = math.max(0, number.abs()).toString();
    final buffer = StringBuffer();
    for (var i = 0; i < digits.length; i++) {
      final remaining = digits.length - i;
      buffer.write(digits[i]);
      if (remaining > 1 && remaining % 3 == 1) {
        buffer.write(',');
      }
    }
    return isNegative ? '-$buffer' : buffer.toString();
  }
}
