part of 'common_widgets_imports.dart';

typedef LegalDocumentSection = InformationSection;

class LegalDocumentPage extends InformationPage {
  const LegalDocumentPage({
    super.key,
    required super.title,
    required String lastUpdated,
    required super.sections,
  }) : super(subtitle: lastUpdated);
}
