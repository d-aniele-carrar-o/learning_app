import '../entities/note_type.dart';
import '../entities/card_template.dart';

class DefaultNoteTypes {
  static List<NoteTypeWithTemplates> getDefaults() {
    return [
      _basicNoteType(),
      _clozeNoteType(),
      _japaneseVocabNoteType(),
      _imageOcclusionNoteType(),
    ];
  }

  static NoteTypeWithTemplates _basicNoteType() {
    final noteType = NoteType(
      name: 'Basic',
      fields: ['Front', 'Back'],
    );

    final templates = [
      CardTemplate(
        noteTypeId: 0,
        name: 'Card 1',
        frontTemplate: '{{Front}}',
        backTemplate: '{{FrontSide}}<hr id="answer">{{Back}}',
      ),
    ];

    return NoteTypeWithTemplates(noteType: noteType, templates: templates);
  }

  static NoteTypeWithTemplates _clozeNoteType() {
    final noteType = NoteType(
      name: 'Cloze',
      fields: ['Text', 'Extra'],
    );

    final templates = [
      CardTemplate(
        noteTypeId: 0,
        name: 'Cloze',
        frontTemplate: '{{cloze:Text}}',
        backTemplate: '{{cloze:Text}}<br>{{Extra}}',
      ),
    ];

    return NoteTypeWithTemplates(noteType: noteType, templates: templates);
  }

  static NoteTypeWithTemplates _japaneseVocabNoteType() {
    final noteType = NoteType(
      name: 'Japanese Vocabulary',
      fields: ['Kanji', 'Kana', 'Meaning', 'Example', 'Audio'],
    );

    final templates = [
      CardTemplate(
        noteTypeId: 0,
        name: 'Recognition',
        frontTemplate: '''
<div class="kanji">{{Kanji}}</div>
<div class="kana">{{Kana}}</div>
{{Audio}}
''',
        backTemplate: '''
{{FrontSide}}
<hr id="answer">
<div class="meaning">{{Meaning}}</div>
<div class="example">{{Example}}</div>
''',
      ),
      CardTemplate(
        noteTypeId: 0,
        name: 'Recall',
        frontTemplate: '''
<div class="meaning">{{Meaning}}</div>
<div class="example">{{Example}}</div>
''',
        backTemplate: '''
{{FrontSide}}
<hr id="answer">
<div class="kanji">{{Kanji}}</div>
<div class="kana">{{Kana}}</div>
{{Audio}}
''',
      ),
    ];

    return NoteTypeWithTemplates(noteType: noteType, templates: templates);
  }

  static NoteTypeWithTemplates _imageOcclusionNoteType() {
    final noteType = NoteType(
      name: 'Image Occlusion',
      fields: ['Image', 'Header', 'Back Extra', 'Remarks'],
    );

    final templates = [
      CardTemplate(
        noteTypeId: 0,
        name: 'Image Occlusion',
        frontTemplate: '''
<div id="header">{{Header}}</div>
<div id="image">{{Image}}</div>
''',
        backTemplate: '''
{{FrontSide}}
<hr id="answer">
<div id="back">{{Back Extra}}</div>
<div id="remarks">{{Remarks}}</div>
''',
      ),
    ];

    return NoteTypeWithTemplates(noteType: noteType, templates: templates);
  }
}

class NoteTypeWithTemplates {
  final NoteType noteType;
  final List<CardTemplate> templates;

  const NoteTypeWithTemplates({
    required this.noteType,
    required this.templates,
  });
}