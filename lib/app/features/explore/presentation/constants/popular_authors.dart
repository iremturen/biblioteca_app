part of '../explore_presentation_imports.dart';

class PopularAuthor {
  const PopularAuthor({required this.id, required this.name});

  final String id;
  final String name;
}

const popularAuthors = <PopularAuthor>[
  PopularAuthor(id: 'OL21594A', name: 'Jane Austen'),
  PopularAuthor(id: 'OL118077A', name: 'George Orwell'),
  PopularAuthor(id: 'OL27695A', name: 'Agatha Christie'),
  PopularAuthor(id: 'OL23919A', name: 'J. K. Rowling'),
  PopularAuthor(id: 'OL19981A', name: 'Stephen King'),
  PopularAuthor(id: 'OL19450A', name: 'Virginia Woolf'),
  PopularAuthor(id: 'OL27363A', name: 'Gabriel García Márquez'),
  PopularAuthor(id: 'OL31120A', name: 'Toni Morrison'),
  PopularAuthor(id: 'OL26783A', name: 'Leo Tolstoy'),
  PopularAuthor(id: 'OL79034A', name: 'Frank Herbert'),
];
