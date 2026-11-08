
import 'information_page.dart';

export 'information_page.dart' show InformationSection;

typedef LegalDocumentSection = InformationSection;

class LegalDocumentPage extends InformationPage {
  const LegalDocumentPage({
    super.key,
    required super.title,
    required String lastUpdated,
    required super.sections,
  }) : super(subtitle: lastUpdated);
}
