import '../entities/card_template.dart';

abstract class ITemplateService {
  List<CardTemplate> getDefaultTemplates();
  String renderTemplate(String template, Map<String, String> fields);
}

class TemplateService implements ITemplateService {
  @override
  List<CardTemplate> getDefaultTemplates() {
    return [
      const CardTemplate(
        noteTypeId: 0, // Will be set when creating
        name: 'Basic',
        frontTemplate: '{{Front}}',
        backTemplate: '{{Back}}',
      ),
      const CardTemplate(
        noteTypeId: 0,
        name: 'Basic (Reversed)',
        frontTemplate: '{{Back}}',
        backTemplate: '{{Front}}',
      ),
      const CardTemplate(
        noteTypeId: 0,
        name: 'Cloze',
        frontTemplate: '{{cloze:Text}}',
        backTemplate: '{{cloze:Text}}<br>{{Extra}}',
      ),
    ];
  }

  @override
  String renderTemplate(String template, Map<String, String> fields) {
    String rendered = template;
    
    // Handle basic field substitution
    fields.forEach((fieldName, content) {
      rendered = rendered.replaceAll('{{$fieldName}}', content);
    });
    
    // Handle cloze deletions (simplified)
    final clozeRegex = RegExp(r'\{\{cloze:(.+?)\}\}');
    rendered = rendered.replaceAllMapped(clozeRegex, (match) {
      final fieldName = match.group(1)!;
      final content = fields[fieldName] ?? '';
      return _processCloze(content);
    });
    
    return rendered;
  }

  String _processCloze(String content) {
    // Simplified cloze processing
    // In production, this would handle {{c1::text::hint}} format
    final clozePattern = RegExp(r'\{\{c\d+::(.+?)(?:::(.+?))?\}\}');
    return content.replaceAllMapped(clozePattern, (match) {
      return '[...]'; // Show as blank during review
    });
  }
}