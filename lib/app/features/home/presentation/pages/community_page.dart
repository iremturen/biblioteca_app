part of '../home_presentation_imports.dart';

class CommunityPage extends StatefulWidget {
  const CommunityPage({super.key});

  @override
  State<CommunityPage> createState() => _CommunityPageState();
}

class _CommunityPageState extends State<CommunityPage> {
  late Future<List<BookReviewPost>> _posts;
  String _query = '';

  @override
  void initState() {
    super.initState();
    _posts = context.read<ReviewCubit>().loadReviewFeed();
  }

  Future<void> _refresh() async {
    setState(() {
      _posts = context.read<ReviewCubit>().loadReviewFeed();
    });
    await _posts;
  }

  @override
  Widget build(BuildContext context) => CustomScaffold(
    constrainBody: true,
    appBar: const CustomAppBar(
      model: CustomAppBarModel(
        title: AppStrings.communityTitle,
        centerTitle: true,
        showBackButton: true,
        showDivider: true,
      ),
    ),
    body: SafeArea(
      top: false,
      child: FutureBuilder<List<BookReviewPost>>(
        future: _posts,
        builder: (context, snapshot) {
          final posts = snapshot.data ?? const <BookReviewPost>[];
          final query = _query.trim().toLowerCase().replaceFirst('@', '');
          final readers = <String, List<BookReviewPost>>{};
          for (final post in posts) {
            if (post.username.isEmpty) continue;
            readers.putIfAbsent(post.username, () => []).add(post);
          }
          final matchingReaders = readers.entries
              .where((entry) => entry.key.toLowerCase().contains(query))
              .toList(growable: false);
          final visiblePosts = query.isEmpty
              ? posts
              : posts
                    .where(
                      (post) => post.username.toLowerCase().contains(query),
                    )
                    .toList(growable: false);

          if (snapshot.connectionState != ConnectionState.done) {
            return const Center(
              child: CircularProgressIndicator(color: AppColors.primary),
            );
          }

          return Column(
            children: [
              Padding(
                padding: EdgeInsets.fromLTRB(
                  AppSpacing.large.value,
                  AppSpacing.medium.value,
                  AppSpacing.large.value,
                  AppSpacing.small.value,
                ),
                child: CustomSearchBar(
                  hintText: AppStrings.communitySearchUsers,
                  onChanged: (value) => setState(() => _query = value),
                ),
              ),
              Expanded(
                child: RefreshIndicator(
                  onRefresh: _refresh,
                  color: AppColors.primary,
                  child: ListView(
                    physics: const AlwaysScrollableScrollPhysics(),
                    padding: EdgeInsets.fromLTRB(
                      AppSpacing.large.value,
                      0,
                      AppSpacing.large.value,
                      AppSizes.navBarContentClearance +
                          MediaQuery.viewPaddingOf(context).bottom,
                    ),
                    children: [
                      if (query.isNotEmpty) ...[
                        CustomText(
                          model: CustomTextModel(
                            text: AppStrings.communityReaders,
                            fontSize: AppFontSize.medium.value,
                            fontWeight: FontWeight.bold,
                          ),
                        ),
                        SizedBox(height: AppSpacing.small.value),
                        if (matchingReaders.isEmpty)
                          const CustomText(
                            model: CustomTextModel(
                              text: AppStrings.communityNoUsers,
                              color: AppColors.warmGray,
                            ),
                          )
                        else
                          for (final entry in matchingReaders)
                            _ReaderSearchResult(
                              username: entry.key,
                              reviews: entry.value,
                              onTap: () => context.push(
                                AppRoutes.readerProfile.replaceFirst(
                                  ':username',
                                  Uri.encodeComponent(entry.key),
                                ),
                                extra: ReaderProfilePreview(
                                  username: entry.key,
                                  displayName: entry.value.first.displayName,
                                  photoBytes: entry.value.first.photoBytes,
                                  reviews: entry.value,
                                ),
                              ),
                            ),
                        SizedBox(height: AppSpacing.medium.value),
                      ],
                      for (final post in visiblePosts) ...[
                        BookReviewCard(
                          book: LibraryBook(
                            book: post.book,
                            shelf: LibraryShelfStatus.finished,
                            rating: post.rating,
                            note: post.note,
                          ),
                          username: post.username,
                          displayName: post.displayName,
                          photoBytes: post.photoBytes,
                        ),
                        SizedBox(height: AppSpacing.compact.value),
                      ],
                    ],
                  ),
                ),
              ),
            ],
          );
        },
      ),
    ),
  );
}

class _ReaderSearchResult extends StatelessWidget {
  const _ReaderSearchResult({
    required this.username,
    required this.reviews,
    required this.onTap,
  });

  final String username;
  final List<BookReviewPost> reviews;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    final post = reviews.first;
    return ListTile(
      contentPadding: EdgeInsets.zero,
      leading: CircleAvatar(
        backgroundColor: AppColors.softSage,
        foregroundImage: post.photoBytes == null
            ? null
            : MemoryImage(post.photoBytes!),
        child: post.photoBytes == null ? const Icon(Icons.person) : null,
      ),
      title: Text(post.displayName.isEmpty ? '@$username' : post.displayName),
      subtitle: Text('@$username'),
      trailing: const Icon(Icons.chevron_right),
      onTap: onTap,
    );
  }
}

class ReaderProfilePage extends StatefulWidget {
  const ReaderProfilePage({super.key, required this.profile});

  final ReaderProfilePreview profile;

  @override
  State<ReaderProfilePage> createState() => _ReaderProfilePageState();
}

class _ReaderProfilePageState extends State<ReaderProfilePage> {
  late Future<List<LibraryBook>> _books;
  late Future<List<BookReviewPost>> _reviews;

  @override
  void initState() {
    super.initState();
    _books = context.read<LibraryCubit>().loadBooksForUsername(
      widget.profile.username,
    );
    _reviews = context.read<ReviewCubit>().loadUserReviews(
      widget.profile.username,
    );
  }

  @override
  Widget build(BuildContext context) {
    return FutureBuilder<List<LibraryBook>>(
      future: _books,
      builder: (context, snapshot) {
        if (snapshot.hasError) {
          return CustomScaffold(
            appBar: const CustomAppBar(
              model: CustomAppBarModel(showBackButton: true, showDivider: true),
            ),
            body: Center(
              child: TextButton(
                onPressed: _reload,
                child: const Text(AppStrings.profileRetry),
              ),
            ),
          );
        }
        if (!snapshot.hasData) {
          return const CustomScaffold(
            body: Center(
              child: CircularProgressIndicator(color: AppColors.primary),
            ),
          );
        }
        final books = snapshot.data!;
        return FutureBuilder<List<BookReviewPost>>(
          future: _reviews,
          builder: (context, reviewSnapshot) {
            if (reviewSnapshot.hasError) {
              return CustomScaffold(
                appBar: const CustomAppBar(
                  model: CustomAppBarModel(
                    showBackButton: true,
                    showDivider: true,
                  ),
                ),
                body: Center(
                  child: TextButton(
                    onPressed: _reload,
                    child: const Text(AppStrings.profileRetry),
                  ),
                ),
              );
            }
            if (!reviewSnapshot.hasData) {
              return const CustomScaffold(
                body: Center(
                  child: CircularProgressIndicator(color: AppColors.primary),
                ),
              );
            }
            final reviewBooks = reviewSnapshot.data!
                .map(
                  (post) => LibraryBook(
                    book: post.book,
                    shelf: LibraryShelfStatus.finished,
                    rating: post.rating,
                    note: post.note,
                  ),
                )
                .toList(growable: false);
            final library = LibraryState(
              status: books.isEmpty
                  ? LibraryLoadStatus.empty
                  : LibraryLoadStatus.success,
              books: books,
            );
            final nameParts = widget.profile.displayName.trim().split(' ');
            final year = DateTime.now().year;
            return DefaultTabController(
              length: 2,
              child: CustomScaffold(
                constrainBody: true,
                appBar: const CustomAppBar(
                  model: CustomAppBarModel(
                    showBackButton: true,
                    showDivider: true,
                  ),
                ),
                body: NestedScrollView(
                  headerSliverBuilder: (context, _) => [
                    SliverOverlapAbsorber(
                      handle: NestedScrollView.sliverOverlapAbsorberHandleFor(
                        context,
                      ),
                      sliver: SliverMainAxisGroup(
                        slivers: [
                          SliverToBoxAdapter(
                            child: Padding(
                              padding: EdgeInsets.all(AppSpacing.large.value),
                              child: ProfileHeader(
                                state: ProfileState(
                                  firstName: nameParts.firstOrNull ?? '',
                                  lastName: nameParts.length > 1
                                      ? nameParts.skip(1).join(' ')
                                      : '',
                                  username: widget.profile.username,
                                  photoBytes: widget.profile.photoBytes,
                                ),
                                reviewCount: reviewBooks.length,
                                bookCount: books.length,
                                goalCount: 0,
                                finishedThisYear: library.finishedBooksInYear(
                                  year,
                                ),
                                year: year,
                                showGoal: false,
                              ),
                            ),
                          ),
                          const SliverAppBar(
                            primary: false,
                            pinned: true,
                            toolbarHeight: 0,
                            automaticallyImplyLeading: false,
                            backgroundColor: AppColors.background,
                            surfaceTintColor: Colors.transparent,
                            scrolledUnderElevation: 0,
                            bottom: ProfileTabBar(),
                          ),
                        ],
                      ),
                    ),
                  ],
                  body: TabBarView(
                    children: [
                      ProfileLibraryTab(state: library),
                      ProfileReviewsTab(
                        books: reviewBooks,
                        username: widget.profile.username,
                        displayName: widget.profile.displayName,
                        photoBytes: widget.profile.photoBytes,
                      ),
                    ],
                  ),
                ),
              ),
            );
          },
        );
      },
    );
  }

  void _reload() {
    setState(() {
      _books = context.read<LibraryCubit>().loadBooksForUsername(
        widget.profile.username,
      );
      _reviews = context.read<ReviewCubit>().loadUserReviews(
        widget.profile.username,
      );
    });
  }
}
