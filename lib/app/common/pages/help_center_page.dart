import '../constants/help_center_page_strings.dart';
import 'information_page.dart';

class HelpCenterPage extends InformationPage {
  const HelpCenterPage({super.key})
    : super(
        title: HelpCenterPageStrings.title,
        sections: const [
          InformationSection(
            heading: HelpCenterPageStrings.booksHeading,
            body: HelpCenterPageStrings.booksBody,
          ),
          InformationSection(
            heading: HelpCenterPageStrings.progressHeading,
            body: HelpCenterPageStrings.progressBody,
          ),
          InformationSection(
            heading: HelpCenterPageStrings.reviewsHeading,
            body: HelpCenterPageStrings.reviewsBody,
          ),
          InformationSection(
            heading: HelpCenterPageStrings.profileHeading,
            body: HelpCenterPageStrings.profileBody,
          ),
          InformationSection(
            heading: HelpCenterPageStrings.accountHeading,
            body: HelpCenterPageStrings.accountBody,
          ),
        ],
      );
}
