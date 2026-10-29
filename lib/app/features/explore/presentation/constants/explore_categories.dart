import '../../../../common/constants/app_strings.dart';
import '../../domain/models/explore_category.dart';

const exploreCategories = <ExploreCategory>[
  ExploreCategory(id: 'fiction', subjectKeys: ['fiction']),
  ExploreCategory(id: 'nonfiction', subjectKeys: ['nonfiction']),
  ExploreCategory(id: 'self_help', subjectKeys: ['self_help']),
  ExploreCategory(id: 'classics', subjectKeys: ['classics']),
  ExploreCategory(
    id: 'mystery',
    subjectKeys: ['mystery_and_detective_stories'],
  ),
  ExploreCategory(
    id: 'science_fantasy',
    subjectKeys: ['science_fiction', 'fantasy'],
  ),
  ExploreCategory(id: 'children', subjectKeys: ['juvenile_fiction']),
  ExploreCategory(id: 'young_adult', subjectKeys: ['young_adult_fiction']),
];

String exploreCategoryTitle(String id) => switch (id) {
  'fiction' => AppStrings.exploreCategoryFiction,
  'nonfiction' => AppStrings.exploreCategoryNonfiction,
  'self_help' => AppStrings.exploreCategorySelfHelp,
  'classics' => AppStrings.exploreCategoryClassics,
  'mystery' => AppStrings.exploreCategoryMystery,
  'science_fantasy' => AppStrings.exploreCategoryScienceFantasy,
  'children' => AppStrings.exploreCategoryChildren,
  'young_adult' => AppStrings.exploreCategoryYoungAdult,
  _ => AppStrings.exploreCategoryUnknown,
};
