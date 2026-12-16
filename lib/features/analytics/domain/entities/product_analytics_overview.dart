/// Top or bottom selling product item.
class ProductPerformanceEntry {
  const ProductPerformanceEntry({
    required this.id,
    required this.metricDisplay,
    required this.isPositive,
  });

  final String id;
  final String metricDisplay;
  final bool isPositive;
}

/// Product category donut slice.
class ProductCategorySlice {
  const ProductCategorySlice({
    required this.id,
    required this.percentage,
    required this.colorKey,
  });

  final String id;
  final int percentage;
  final String colorKey;
}

/// Product contribution treemap tile.
class ProductTreemapTile {
  const ProductTreemapTile({
    required this.title,
    required this.subtitleOrInline,
    required this.flexWeight,
    required this.colorKey,
  });

  final String title;
  final String subtitleOrInline;
  final int flexWeight;
  final String colorKey;
}

/// Complete illustrative Product Analytics snapshot.
class ProductAnalyticsOverview {
  const ProductAnalyticsOverview({
    required this.topProducts,
    required this.bottomProducts,
    required this.categoryCenterLabel,
    required this.categorySlices,
    required this.treemapTopRow,
    required this.treemapBottomRow,
    required this.trendMonths,
    required this.residentialTrend,
    required this.commercialTrend,
    required this.officeTrend,
  });

  final List<ProductPerformanceEntry> topProducts;
  final List<ProductPerformanceEntry> bottomProducts;
  final String categoryCenterLabel;
  final List<ProductCategorySlice> categorySlices;
  final List<ProductTreemapTile> treemapTopRow;
  final List<ProductTreemapTile> treemapBottomRow;
  final List<String> trendMonths;
  final List<double> residentialTrend;
  final List<double> commercialTrend;
  final List<double> officeTrend;
}
