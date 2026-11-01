import 'package:biblioteca/app/features/author_detail/data/dto/author_dto.dart';
import 'package:flutter_test/flutter_test.dart';

void main() {
  test('normalizes an object bio and indicates an available photo', () {
    final author = AuthorDto.fromResponse('OL1A', {
      'name': 'Ursula K. Le Guin',
      'bio': {'type': '/type/text', 'value': 'American author.'},
      'birth_date': 'October 21, 1929',
      'photos': [0, 42],
    }).toEntity();

    expect(author.authorId, 'OL1A');
    expect(author.bio, 'American author.');
    expect(author.birthDate, 'October 21, 1929');
    expect(author.photoUrl, contains('/a/olid/OL1A-M.jpg'));
  });

  test('accepts a plain bio and leaves a missing photo unset', () {
    final author = AuthorDto.fromResponse('OL1A', {
      'name': 'Ursula K. Le Guin',
      'bio': 'American author.',
    }).toEntity();

    expect(author.bio, 'American author.');
    expect(author.photoUrl, isNull);
  });
}
