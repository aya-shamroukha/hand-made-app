import 'dart:io';

abstract class SearchAiEvent {
  const SearchAiEvent();
}

class SearchByImageRequested extends SearchAiEvent {
  final File image;

  const SearchByImageRequested({required this.image});
}
