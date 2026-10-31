import '../../../../common/constants/app_strings.dart';
import '../../../../common/domain/models/book_summary.dart';
import '../../../../common/utils/open_library_cover_url.dart';

class TrendingBookDto {
  const TrendingBookDto({
    required this.key,
    required this.title,
    this.authorNames = const [],
    this.authorKeys = const [],
    this.coverId,
    this.firstPublishYear,
  });

  final String key;
  final String title;
  final List<String> authorNames;
  final List<String> authorKeys;
  final int? coverId;
  final int? firstPublishYear;

  factory TrendingBookDto.fromJson(Map<String, dynamic> json) {
    return TrendingBookDto(
      key: json['key'] as String? ?? '',
      title: json['title'] as String? ?? AppStrings.exploreUntitledBook,
      authorNames:
          (json['author_name'] as List<dynamic>?)
              ?.whereType<String>()
              .toList() ??
          const [],
      authorKeys:
          (json['author_key'] as List<dynamic>?)
              ?.whereType<String>()
              .toList() ??
          const [],
      coverId: _intValue(json['cover_i']),
      firstPublishYear: _intValue(json['first_publish_year']),
    );
  }

  BookSummary toEntity() {
    final id = key.startsWith('/works/')
        ? key.substring('/works/'.length)
        : key;
    return BookSummary(
      workId: id,
      title: title,
      authorNames: authorNames,
      authorKeys: authorKeys,
      coverUrl: OpenLibraryCoverUrl.fromCoverId(coverId),
      firstPublishYear: firstPublishYear,
    );
  }

  static int? _intValue(Object? value) => value is num ? value.toInt() : null;
}
