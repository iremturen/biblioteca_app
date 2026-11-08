import '../constants/contact_page_strings.dart';
import '../constants/information_page_strings.dart';
import 'information_page.dart';

class ContactPage extends InformationPage {
  const ContactPage({super.key})
    : super(
        title: ContactPageStrings.title,
        sections: const [
          InformationSection(
            heading: ContactPageStrings.supportHeading,
            body: ContactPageStrings.supportBody,
          ),
          InformationSection(
            heading: ContactPageStrings.contactDetailsHeading,
            body: InformationPageStrings.supportDetailsBody,
          ),
          InformationSection(
            heading: ContactPageStrings.accountHeading,
            body: ContactPageStrings.accountBody,
          ),
          InformationSection(
            heading: ContactPageStrings.catalogHeading,
            body: ContactPageStrings.catalogBody,
          ),
        ],
      );
}
