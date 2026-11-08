import 'legal_document_page.dart';

class PrivacyPolicyPage extends LegalDocumentPage {
  const PrivacyPolicyPage({super.key})
    : super(
        title: 'Privacy Policy',
        lastUpdated: 'Last updated: 8 November 2026',
        sections: const [
          LegalDocumentSection(
            heading: '1. Who is responsible for your information',
            body:
                'The operator of the Biblioteca app is responsible for personal information processed through the service. For privacy questions or requests, use the support contact published with the Biblioteca app listing. This in-app policy describes the data flows currently used by Biblioteca.',
          ),
          LegalDocumentSection(
            heading: '2. Information we process',
            body:
                'When you create and use an account, the app processes your account identifier, email address, and email-verification status. Your profile may include your first and last name, username, biography, and profile photo. Your library can include book details, shelf status, reading progress, annual goal, ratings, and notes. We also process information you provide when contacting support. Firebase may process service, device, network, and security information to provide authentication and database services.',
          ),
          LegalDocumentSection(
            heading: '3. Public profiles, shelves, and reviews',
            body:
                'Biblioteca includes reader profiles, community feeds, and public review features. Your username, display name, profile photo, biography, shelves, ratings, and review notes may be shown to other users through those features. A note saved through the review feature is copied to the community review feed and is visible to other readers. Do not add information to a profile, shelf, rating, or review note that you do not want other users to see.',
          ),
          LegalDocumentSection(
            heading: '4. How we use information',
            body:
                'We use information to create and secure accounts, display and update profiles, maintain reading lists and progress, calculate reading-goal progress, show community content, respond to support requests, and protect the service from misuse. We do not use your library notes to make book recommendations through automated profiling.',
          ),
          LegalDocumentSection(
            heading: '5. Service providers and catalog sources',
            body:
                'Biblioteca uses Firebase Authentication and Cloud Firestore provided by Google to authenticate users and store account, profile, library, and review information. Google may process service data to provide, secure, and support Firebase. The app also requests public book and author catalog information from Open Library. Those requests can disclose ordinary network information to the relevant provider; Biblioteca does not intentionally send your password or private account credentials to Open Library. Provider processing is also subject to each provider’s own privacy terms.',
          ),
          LegalDocumentSection(
            heading: '6. Storage, security, and retention',
            body:
                'Profile information is cached on your device to make profile loading faster. Account and library data are stored in Firebase services. We use the security controls provided by those services and limit data use to operating the app, but no method of storage or transmission can be guaranteed to be completely secure. We keep information while it is needed to provide the service and handle account, safety, or legal obligations. Public reviews may remain in the community after account deletion unless they are removed separately; you can delete reviews from the app before requesting account deletion.',
          ),
          LegalDocumentSection(
            heading: '7. Your choices and requests',
            body:
                'You can edit profile information, update your shelves and reading progress, remove reviews, and request account deletion from the app. Under applicable privacy laws, including Türkiye’s Personal Data Protection Law where it applies, you may have rights to ask whether information is processed, obtain information about that processing, request correction or deletion, and exercise other applicable rights. Send a request using the support contact published with the Biblioteca app listing. We may need to verify your identity before responding.',
          ),
          LegalDocumentSection(
            heading: '8. Children',
            body:
                'Biblioteca is not designed for children who are not permitted to create an account under the laws that apply to them. If you believe a child has provided personal information inappropriately, contact us through the support contact published with the app listing.',
          ),
          LegalDocumentSection(
            heading: '9. Changes to this policy',
            body:
                'We may update this policy when the app or its data practices change. The revised version and its effective date will be available in the app. If a change materially affects how information is used, we will provide any notice required by applicable law.',
          ),
        ],
      );
}
