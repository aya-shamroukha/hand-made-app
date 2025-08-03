import 'dart:io';

import 'package:dio/dio.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:hand_made_app/core/domin/model/ai_model/search_model.dart';
import '../../../../core/domin/service/ai_service.dart';
import 'search_ai_event.dart';
import 'search_ai_state.dart';

class SearchAiBloc extends Bloc<SearchAiEvent, SearchAiState> {
  SearchAiBloc() : super(SearchAiInitial()) {
    on<SearchByImageRequested>((event, emit) async {
      emit(SearchAiLoadingState());
      try {
        print('---------------------------------------------------------');
        print('before search');
        final searchModel = PostImageForSearchModel(file: await MultipartFile.fromFile(event.image.path,
            filename: event.image.path.split('/').last));
        final res = await AiImpl().search(searchModel);
        final List<dynamic> results = res['results'];
        final List<SearchModel> searchResults =
            results.map((item) => SearchModel.fromJson(item)).toList();
        print('---------------------------------------------------------');
        print(res);

        emit(SearchAiSuccessState(searchModel: searchResults));
      } catch (e) {
        emit(SearchAiErrorState(message: e.toString()));
      }
    });
  }
}
