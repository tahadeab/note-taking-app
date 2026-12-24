import 'package:flutter_test/flutter_test.dart';
import 'package:note_taking_app/models/note.dart';

void main() {
  group('Note model', () {
    test('creates a note with sensible defaults', () {
      final note = Note(title: 'Hello', content: 'World');
      expect(note.id, isNotEmpty);
      expect(note.notebookId, 'default');
      expect(note.tags, isEmpty);
      expect(note.isPinned, isFalse);
      expect(note.isFavorite, isFalse);
    });

    test('copyWith updates only the selected fields', () {
      final note = Note(title: 'Old', content: 'Body');
      final updated = note.copyWith(title: 'New', isPinned: true);
      expect(updated.title, 'New');
      expect(updated.content, 'Body');
      expect(updated.isPinned, isTrue);
      expect(updated.id, note.id);
    });

    test('round-trips through JSON', () {
      final note = Note(
        id: 'note-1',
        title: 'Title',
        content: 'Content',
        tags: ['work', 'ideas'],
        color: '#123456',
        isFavorite: true,
      );
      final restored = Note.fromJson(note.toJson());
      expect(restored.id, note.id);
      expect(restored.title, note.title);
      expect(restored.content, note.content);
      expect(restored.tags, note.tags);
      expect(restored.color, note.color);
      expect(restored.isFavorite, isTrue);
    });
  });
}
