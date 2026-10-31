abstract final class ExploreSearchConfig {
  ExploreSearchConfig._();

  static const debounceDuration = Duration(milliseconds: 400);
  static const initialGeneration = 0;
  static const initialPage = 0;
  static const firstPage = 1;
  static const emptyTotalCount = 0;
  static const minimumQueryLength = 3;
  static const pageSize = 20;
  static const subjectPageSize = 12;
}
