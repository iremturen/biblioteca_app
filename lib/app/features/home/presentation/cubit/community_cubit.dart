import 'dart:async';

import 'package:flutter/widgets.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import '../../../../../core/errors/failure_message.dart';
import '../../../../../core/errors/result.dart';
import '../../../../common/constants/app_sizes.dart';
import '../../../../common/constants/app_strings.dart';
import '../../../library/domain/models/library_book.dart';
import '../../../library/domain/repositories/library_repository.dart';
import '../../../library/presentation/cubit/library_cubit.dart';
import '../../../review/domain/models/book_review_post.dart';
import '../../../review/domain/models/reader_profile_preview.dart';
import '../../../review/domain/repositories/review_repository.dart';
import '../../../profile/presentation/cubit/profile_state.dart';
import 'community_state.dart';

export 'community_state.dart';

enum CommunityFeedErrorView { hidden, visible }

enum CommunityReaderResultsView { empty, list }

enum HomeSocialFeedView { loading, failure, empty, posts }

enum CommunityLoadMoreView { hidden, loading, retry }

class CommunityCubit extends Cubit<CommunityState> {
  CommunityCubit(this._repository, this._libraryRepository, [this.profile])
    : super(const CommunityState()) {
    searchFocusNode.addListener(_onSearchFocusChanged);
  }

  final ReviewRepository _repository;
  final LibraryRepository _libraryRepository;
  final ReaderProfilePreview? profile;
  final TextEditingController searchController = TextEditingController();
  final FocusNode searchFocusNode = FocusNode();
  int _generation = 0;
  int _readerGeneration = 0;
  int _homeFeedGeneration = 0;
  static const _communityPageSize = AppSizes.communityFeedPageSize;
  int _feedOffset = 0;
  bool _hasMore = true;
  StreamSubscription<List<BookReviewPost>>? _homeFeedSubscription;

  void _onSearchFocusChanged() {
    final hasFocus = searchFocusNode.hasFocus;
    if (state.searchHasFocus == hasFocus) return;
    emit(state.copyWith(searchHasFocus: hasFocus));
  }

  HomeSocialFeedView get homeSocialFeedView => switch (state.status) {
    CommunityStatus.initial ||
    CommunityStatus.loading => HomeSocialFeedView.loading,
    CommunityStatus.loadingMore => HomeSocialFeedView.posts,
    CommunityStatus.failure => HomeSocialFeedView.failure,
    CommunityStatus.empty => HomeSocialFeedView.empty,
    CommunityStatus.success => HomeSocialFeedView.posts,
  };

  List<BookReviewPost> get homeSocialFeedPosts =>
      state.posts.take(AppSizes.homeSocialFeedVisiblePostCount).toList();

  String get homeSocialFeedErrorMessage =>
      state.errorMessage ?? AppStrings.communityLoadFailed;

  CommunityFeedErrorView get feedErrorView => state.errorMessage == null
      ? CommunityFeedErrorView.hidden
      : CommunityFeedErrorView.visible;

  String get feedErrorMessage =>
      state.errorMessage ?? AppStrings.communityLoadFailed;

  CommunityLoadMoreView get loadMoreView => switch (state.status) {
    CommunityStatus.loadingMore => CommunityLoadMoreView.loading,
    _ when state.errorMessage != null && state.posts.isNotEmpty =>
      CommunityLoadMoreView.retry,
    _ => CommunityLoadMoreView.hidden,
  };

  String get readerProfileErrorMessage =>
      state.readerErrorMessage ?? AppStrings.communityLoadFailed;

  String readerDisplayName(ReaderProfilePreview reader) =>
      reader.displayName.isEmpty ? '@${reader.username}' : reader.displayName;

  bool readerHasPhoto(ReaderProfilePreview reader) => reader.photoBytes != null;

  ProfileHeaderBioView get readerHeaderBioView => ProfileHeaderBioView.hidden;

  ProfileAvatarImageView get readerAvatarImageView =>
      profile?.photoBytes != null && profile!.photoBytes!.isNotEmpty
      ? ProfileAvatarImageView.photo
      : ProfileAvatarImageView.placeholder;

  ProfileAvatarDecorationView get readerAvatarDecorationView =>
      ProfileAvatarDecorationView.none;

  ProfileAvatarTapView get readerAvatarTapView => ProfileAvatarTapView.disabled;

  void watchHomeFeed() {
    final generation = ++_homeFeedGeneration;
    unawaited(_homeFeedSubscription?.cancel());
    emit(state.copyWith(status: CommunityStatus.loading, errorMessage: null));
    _homeFeedSubscription = _repository.watchReviewFeed().listen(
      (posts) {
        if (isClosed || generation != _homeFeedGeneration) return;
        emit(
          state.copyWith(
            status: posts.isEmpty
                ? CommunityStatus.empty
                : CommunityStatus.success,
            posts: posts,
            errorMessage: null,
          ),
        );
      },
      onError: (Object error) {
        if (isClosed || generation != _homeFeedGeneration) return;
        emit(
          state.copyWith(
            status: CommunityStatus.failure,
            errorMessage: error.toString(),
          ),
        );
      },
    );
  }

  LibraryState get readerLibraryState => LibraryState(
    status: state.readerBooks.isEmpty
        ? LibraryLoadStatus.empty
        : LibraryLoadStatus.success,
    books: state.readerBooks,
  );

  ProfileLibraryView get readerProfileLibraryView =>
      LibraryCubit.profileLibraryViewFor(readerLibraryState);

  List<ProfileLibraryShelfPresentation> get readerProfileShelves =>
      LibraryCubit.profileShelfPresentationsFor(readerLibraryState);

  List<LibraryBook> get readerReviewBooks => state.readerReviews
      .map(
        (post) => LibraryBook(
          book: post.book,
          shelf: LibraryShelfStatus.finished,
          rating: post.rating,
          note: post.note,
        ),
      )
      .toList(growable: false);

  ProfileReviewsView get readerProfileReviewsView => readerReviewBooks.isEmpty
      ? ProfileReviewsView.empty
      : ProfileReviewsView.reviews;

  int get readerFinishedThisYear =>
      readerLibraryState.finishedBooksInYear(readerCurrentYear);

  int get readerCurrentYear => DateTime.now().year;

  bool get isSearchQueryEmpty => state.query.trim().isEmpty;

  CommunityReaderResultsView get readerSearchResultsView =>
      matchingReaders.isEmpty
      ? CommunityReaderResultsView.empty
      : CommunityReaderResultsView.list;

  String get readerFirstName =>
      profile!.displayName.trim().split(' ').firstOrNull ?? '';

  String get readerLastName {
    final parts = profile!.displayName.trim().split(' ');
    return parts.length > 1 ? parts.skip(1).join(' ') : '';
  }

  List<ReaderProfilePreview> get matchingReaders {
    final query = state.query.trim().toLowerCase().replaceFirst('@', '');
    if (query.isEmpty) return const [];

    final postsByUsername = <String, List<BookReviewPost>>{};
    for (final post in state.posts) {
      if (post.username.isEmpty) continue;
      postsByUsername.putIfAbsent(post.username, () => []).add(post);
    }

    return [
      for (final entry in postsByUsername.entries)
        if (entry.key.toLowerCase().contains(query))
          ReaderProfilePreview(
            username: entry.key,
            displayName: entry.value.first.displayName,
            photoBytes: entry.value.first.photoBytes,
            reviews: entry.value,
          ),
    ];
  }

  List<BookReviewPost> get visiblePosts {
    final query = state.query.trim().toLowerCase().replaceFirst('@', '');
    if (query.isEmpty) return state.posts;
    return state.posts
        .where((post) => post.username.toLowerCase().contains(query))
        .toList(growable: false);
  }

  Future<void> load() async {
    final generation = ++_generation;
    _feedOffset = 0;
    emit(
      state.copyWith(
        status: CommunityStatus.loading,
        errorMessage: null,
        posts: const [],
      ),
    );
    _hasMore = true;
    await _loadFeedPage(generation, replace: true);
  }

  Future<void> refresh() async {
    if (state.status == CommunityStatus.initial ||
        state.status == CommunityStatus.loading) {
      await load();
      return;
    }
    final generation = ++_generation;
    _feedOffset = 0;
    emit(state.copyWith(errorMessage: null));
    _hasMore = true;
    await _loadFeedPage(generation, replace: true);
  }

  Future<void> loadReaderProfile() async {
    final reader = profile;
    if (reader == null) return;
    final generation = ++_readerGeneration;
    emit(
      state.copyWith(
        readerStatus: CommunityReaderStatus.loading,
        readerErrorMessage: null,
      ),
    );
    final results = await Future.wait<Object>([
      _libraryRepository.loadBooksForUsername(reader.username),
      _repository.loadUserReviews(reader.username),
    ]);
    if (isClosed || generation != _readerGeneration) return;

    final booksResult = results[0] as Result<List<LibraryBook>>;
    final reviewsResult = results[1] as Result<List<BookReviewPost>>;
    switch ((booksResult, reviewsResult)) {
      case (Success(value: final books), Success(value: final reviews)):
        emit(
          state.copyWith(
            readerStatus: CommunityReaderStatus.success,
            readerBooks: books,
            readerReviews: reviews,
            readerErrorMessage: null,
          ),
        );
      case (Error(failure: final failure), _) ||
          (_, Error(failure: final failure)):
        emit(
          state.copyWith(
            readerStatus: CommunityReaderStatus.failure,
            readerErrorMessage: FailureMessage.of(failure),
          ),
        );
    }
  }

  void onSearchChanged(String query) =>
      emit(state.copyWith(query: query, searchHasText: query.isNotEmpty));

  void clearSearch() {
    searchController.clear();
    onSearchChanged('');
  }

  Future<void> loadMore() async {
    if (state.status == CommunityStatus.loadingMore ||
        !_hasMore ||
        state.status == CommunityStatus.loading) {
      return;
    }
    final generation = _generation;
    emit(
      state.copyWith(status: CommunityStatus.loadingMore, errorMessage: null),
    );
    await _loadFeedPage(generation, replace: false);
  }

  void handleFeedScroll(double remainingExtent) {
    if (remainingExtent < AppSizes.communityLoadMoreThreshold) {
      unawaited(loadMore());
    }
  }

  Future<void> _loadFeedPage(int generation, {required bool replace}) async {
    final offset = replace ? 0 : _feedOffset;
    final result = await _repository.loadReviewFeedPage(
      offset: offset,
      limit: _communityPageSize,
    );
    if (isClosed || generation != _generation) return;

    switch (result) {
      case Success(value: final posts):
        _feedOffset = offset + posts.length;
        _hasMore = posts.length == _communityPageSize;
        final allPosts = replace ? posts : [...state.posts, ...posts];
        emit(
          state.copyWith(
            status: allPosts.isEmpty
                ? CommunityStatus.empty
                : CommunityStatus.success,
            posts: allPosts,
            errorMessage: null,
          ),
        );
      case Error(failure: final failure):
        final hasPosts = state.posts.isNotEmpty;
        emit(
          state.copyWith(
            status: hasPosts
                ? CommunityStatus.success
                : CommunityStatus.failure,
            errorMessage: FailureMessage.of(failure),
          ),
        );
    }
  }

  @override
  Future<void> close() async {
    _homeFeedGeneration++;
    await _homeFeedSubscription?.cancel();
    searchFocusNode
      ..removeListener(_onSearchFocusChanged)
      ..dispose();
    searchController.dispose();
    await super.close();
  }
}
