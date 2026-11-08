part of '../auth_presentation_imports.dart';

class TermsOfUsePage extends LegalDocumentPage {
  const TermsOfUsePage({super.key})
    : super(
        title: TermsOfUsePageStrings.title,
        lastUpdated: TermsOfUsePageStrings.lastUpdated,
        sections: const [
          LegalDocumentSection(
            heading: TermsOfUsePageStrings.agreementHeading,
            body: TermsOfUsePageStrings.agreementBody,
          ),
          LegalDocumentSection(
            heading: TermsOfUsePageStrings.accountHeading,
            body: TermsOfUsePageStrings.accountBody,
          ),
          LegalDocumentSection(
            heading: TermsOfUsePageStrings.serviceHeading,
            body: TermsOfUsePageStrings.serviceBody,
          ),
          LegalDocumentSection(
            heading: TermsOfUsePageStrings.contentHeading,
            body: TermsOfUsePageStrings.contentBody,
          ),
          LegalDocumentSection(
            heading: TermsOfUsePageStrings.acceptableUseHeading,
            body: TermsOfUsePageStrings.acceptableUseBody,
          ),
          LegalDocumentSection(
            heading: TermsOfUsePageStrings.intellectualPropertyHeading,
            body: TermsOfUsePageStrings.intellectualPropertyBody,
          ),
          LegalDocumentSection(
            heading: TermsOfUsePageStrings.thirdPartyHeading,
            body: TermsOfUsePageStrings.thirdPartyBody,
          ),
          LegalDocumentSection(
            heading: TermsOfUsePageStrings.availabilityHeading,
            body: TermsOfUsePageStrings.availabilityBody,
          ),
          LegalDocumentSection(
            heading: TermsOfUsePageStrings.closureHeading,
            body: TermsOfUsePageStrings.closureBody,
          ),
          LegalDocumentSection(
            heading: TermsOfUsePageStrings.contactHeading,
            body: TermsOfUsePageStrings.contactBody,
          ),
        ],
      );
}
