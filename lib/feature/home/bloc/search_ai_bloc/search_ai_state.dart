 import 'package:hand_made_app/core/domin/model/ai_model/search_model.dart';

class SearchAiState  {
  const SearchAiState();
  
  
}

final class SearchAiInitial extends SearchAiState {}
class SearchAiLoadingState extends SearchAiState{}
class SearchAiSuccessState extends SearchAiState{
  final List< SearchModel> searchModel;

  SearchAiSuccessState({required this.searchModel});
}
class SearchAiErrorState extends SearchAiState{
  final String message;

  SearchAiErrorState({required this.message});
}