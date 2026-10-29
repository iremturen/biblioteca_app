abstract final class ExploreSearchConfig {
  ExploreSearchConfig._();

  static const debounceDuration = Duration(milliseconds: 400);
  static const minimumQueryLength = 2;
  static const pageSize = 20;
}
