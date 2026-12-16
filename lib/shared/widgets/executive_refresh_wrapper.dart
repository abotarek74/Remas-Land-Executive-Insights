import 'package:material_ui/material_ui.dart';

/// Pull-to-refresh wrapper that pairs [RefreshIndicator] with a smooth
/// scale/opacity pulse animation while refreshing.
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
        Future<void>.delayed(const Duration(milliseconds: 550)),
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
    return RefreshIndicator(
      onRefresh: _handleRefresh,
      child: AnimatedScale(
        scale: _isRefreshing ? 0.985 : 1.0,
        duration: const Duration(milliseconds: 220),
        curve: Curves.easeOutCubic,
        child: AnimatedOpacity(
          opacity: _isRefreshing ? 0.86 : 1.0,
          duration: const Duration(milliseconds: 220),
          curve: Curves.easeOut,
          child: widget.child,
        ),
      ),
    );
  }
}
