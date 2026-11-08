import 'legal_document_page.dart';

class TermsOfUsePage extends LegalDocumentPage {
  const TermsOfUsePage({super.key})
    : super(
        title: 'Terms of Use',
        lastUpdated: 'Last updated: 8 November 2026',
        sections: const [
          LegalDocumentSection(
            heading: '1. Agreement and eligibility',
            body:
                'These Terms apply when you access or use Biblioteca. By creating an account or continuing to use the app, you agree to them. You must be able to form a binding agreement under the laws that apply to you. If you use Biblioteca for someone else, you must have authority to do so.',
          ),
          LegalDocumentSection(
            heading: '2. Your account',
            body:
                'Keep your sign-in details secure and provide information that is accurate and current. You are responsible for activity carried out through your account. Tell us promptly if you believe that someone has accessed it without permission. We may restrict access when needed to protect users, the service, or the law.',
          ),
          LegalDocumentSection(
            heading: '3. The service',
            body:
                'Biblioteca lets you discover books, manage reading shelves and progress, set reading goals, and create ratings and notes. Book descriptions, covers, author details, and other catalog information may come from Open Library or other third-party sources. Catalog information can be incomplete, outdated, or inaccurate, and availability may change.',
          ),
          LegalDocumentSection(
            heading: '4. Your content and public activity',
            body:
                'You keep ownership of the content you submit. You give us permission to store, process, and display it as needed to operate Biblioteca. Reader profiles, shelves, ratings, and review notes may be visible to other users through community and profile features. Do not submit content that you do not have the right to share, that violates another person’s rights, or that is unlawful, abusive, misleading, or harmful.',
          ),
          LegalDocumentSection(
            heading: '5. Acceptable use',
            body:
                'Do not interfere with the app, attempt to access another person’s account or data, misuse search or community features, upload malicious material, or use Biblioteca in a way that breaks applicable law. We may remove content or limit accounts when reasonably necessary to enforce these Terms or protect the service and its users.',
          ),
          LegalDocumentSection(
            heading: '6. Intellectual property',
            body:
                'The Biblioteca app, its design, and its original materials are protected by intellectual property laws. These Terms give you a personal, limited, non-transferable right to use the app for its intended purpose. Book catalog content and other third-party materials remain subject to their respective owners’ terms and licenses.',
          ),
          LegalDocumentSection(
            heading: '7. Third-party services',
            body:
                'Biblioteca relies on services and catalog sources operated by others, including Firebase services and Open Library. Those services may have separate terms and privacy practices. We do not control third-party services and cannot guarantee their availability or the accuracy of their content.',
          ),
          LegalDocumentSection(
            heading: '8. Availability and liability',
            body:
                'We work to keep Biblioteca available and reliable, but the app may be interrupted, changed, or temporarily unavailable. To the extent allowed by applicable law, Biblioteca is provided without guarantees that every feature will be uninterrupted or error-free. Nothing in these Terms limits rights or remedies that cannot legally be limited.',
          ),
          LegalDocumentSection(
            heading: '9. Account closure and changes',
            body:
                'You can request account deletion from Settings. Deletion removes account information and associated library data handled by the app, subject to technical delays and any retention required by law. We may update these Terms as the service changes. The latest version will be available in the app; continued use after an update means the updated Terms apply to future use.',
          ),
          LegalDocumentSection(
            heading: '10. Contact',
            body:
                'For questions about these Terms, use the support contact published with the Biblioteca app listing.',
          ),
        ],
      );
}
