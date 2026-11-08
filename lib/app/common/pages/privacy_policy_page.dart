import '../constants/privacy_policy_page_strings.dart';
import 'legal_document_page.dart';

class PrivacyPolicyPage extends LegalDocumentPage {
  const PrivacyPolicyPage({super.key})
    : super(
        title: PrivacyPolicyPageStrings.title,
        lastUpdated: PrivacyPolicyPageStrings.lastUpdated,
        sections: const [
          LegalDocumentSection(
            heading: PrivacyPolicyPageStrings.responsibilityHeading,
            body: PrivacyPolicyPageStrings.responsibilityBody,
          ),
          LegalDocumentSection(
            heading: PrivacyPolicyPageStrings.informationHeading,
            body: PrivacyPolicyPageStrings.informationBody,
          ),
          LegalDocumentSection(
            heading: PrivacyPolicyPageStrings.publicContentHeading,
            body: PrivacyPolicyPageStrings.publicContentBody,
          ),
          LegalDocumentSection(
            heading: PrivacyPolicyPageStrings.useHeading,
            body: PrivacyPolicyPageStrings.useBody,
          ),
          LegalDocumentSection(
            heading: PrivacyPolicyPageStrings.providersHeading,
            body: PrivacyPolicyPageStrings.providersBody,
          ),
          LegalDocumentSection(
            heading: PrivacyPolicyPageStrings.retentionHeading,
            body: PrivacyPolicyPageStrings.retentionBody,
          ),
          LegalDocumentSection(
            heading: PrivacyPolicyPageStrings.choicesHeading,
            body: PrivacyPolicyPageStrings.choicesBody,
          ),
          LegalDocumentSection(
            heading: PrivacyPolicyPageStrings.childrenHeading,
            body: PrivacyPolicyPageStrings.childrenBody,
          ),
          LegalDocumentSection(
            heading: PrivacyPolicyPageStrings.changesHeading,
            body: PrivacyPolicyPageStrings.changesBody,
          ),
        ],
      );
}
