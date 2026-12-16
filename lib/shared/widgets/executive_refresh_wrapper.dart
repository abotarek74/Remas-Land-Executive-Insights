import 'package:material_ui/material_ui.dart';
import 'package:remas_land_executive_insights/themes/app_colors.dart';

/// Pull-to-refresh wrapper that pairs a themed [RefreshIndicator] with a smooth
/// slide, scale, and opacity pulse animation while refreshing.
class ExecutiveRefreshWrapper extends StatefulWidget {
  const ExecutiveRefreshWrapper({
    required this.child,
    super.key,
    this.onRefresh,
  });

  final Widget child;
  final Future<void> Function()? onRefresh;

  @override
  State<ExecutiveRefreshWrapper> createState() =>
      _ExecutiveRefreshWrapperState();
}

class _ExecutiveRefreshWrapperState extends State<ExecutiveRefreshWrapper> {
  bool _isRefreshing = false;

  Future<void> _handleRefresh() async {
    if (_isRefreshing) {
      return;
    }
    setState(() => _isRefreshing = true);
    try {
      await Future.wait([
        Future<void>.delayed(const Duration(milliseconds: 650)),
        if (widget.onRefresh != null) widget.onRefresh!(),
      ]);
    } finally {
      if (mounted) {
        setState(() => _isRefreshing = false);
      }
    }
  }

  @override
  Widget build(BuildContext context) {
    final isDark = Theme.of(context).brightness == Brightness.dark;
    return RefreshIndicator(
      onRefresh: _handleRefresh,
      color: isDark ? AppColors.darkPrimaryToken : AppColors.primaryBlue,
      backgroundColor:
          isDark ? AppColors.darkSurfaceContainerHigh : AppColors.white,
      strokeWidth: 2.6,
      displacement: 36,
      child: AnimatedSlide(
        offset: _isRefreshing ? const Offset(0, 0.015) : Offset.zero,
        duration: const Duration(milliseconds: 260),
        curve: Curves.easeOutCubic,
        child: AnimatedScale(
          scale: _isRefreshing ? 0.98 : 1.0,
          duration: const Duration(milliseconds: 260),
          curve: Curves.easeOutCubic,
          child: AnimatedOpacity(
            opacity: _isRefreshing ? 0.84 : 1.0,
            duration: const Duration(milliseconds: 240),
            curve: Curves.easeOut,
            child: widget.child,
          ),
        ),
      ),
    );
  }
}
