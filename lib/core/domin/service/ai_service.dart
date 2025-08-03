import 'package:dio/dio.dart';
import 'package:hand_made_app/core/domin/model/ai_model/ai_model.dart';
import 'package:hand_made_app/core/domin/model/ai_model/search_model.dart';

import '../model/error_model.dart';

abstract class AiService {
  sofaPillow(AiModel sofa);
  vaseTable(VaseTableModel vase);
  search(PostImageForSearchModel search);
  late String baseUrl = 'http://159.198.75.161:1220/';
}

class AiImpl extends AiService {
  @override
  sofaPillow(sofa) async {
    FormData formData = FormData.fromMap(sofa.toMultipartData());
    Dio dio = Dio();
    try {
      final response = await dio.post(
        'http://159.198.75.161:1220//ml_model/sofaPillowImage/',
        data: formData,
        options: Options(
          headers: {
            "Content-Type": "multipart/form-data",
            "Connection": "keep-alive",
          },
        ),
      );
      if (response.statusCode == 200) {
        print('true 200');
        return response.data;
      } else {
        return ErrorModel(
            message: 'The Status Code is not 200. Please check the endpoint.');
      }
    } on DioException catch (e) {
      print(ErrorModel(message: e.message.toString()));
      return 'false'; // Return error
    }
  }

  @override
  vaseTable(vase) async {
    FormData formData = FormData.fromMap(vase.toMultipartData());
    Dio dio = Dio();
    try {
      final response = await dio.post(
        'http://159.198.75.161:1220//vase_table_sim/simulate/',
        data: formData,
        options: Options(
          headers: {
            "Content-Type": "multipart/form-data",
            "Connection": "keep-alive",
          },
        ),
      );
      if (response.statusCode == 200) {
        print('true 200');
        return response.data;
      } else {
        return ErrorModel(
            message: 'The Status Code is not 200. Please check the endpoint.');
      }
    } on DioException catch (e) {
      print(ErrorModel(message: e.message.toString()));
      return 'false'; // Return error
    }
  }

  @override
  search(PostImageForSearchModel search) async {
    FormData formData = FormData.fromMap(search.toMultipartData());
    Dio dio = Dio();
    try {
      final response = await dio.post(
        'https://smart-search-11.onrender.com/search_by_image/',
        data: formData,
        options: Options(
          headers: {
            "Content-Type": "multipart/form-data",
            "Connection": "keep-alive",
          },
        ),
      );
      if (response.statusCode == 200) {
        print('true 200');
        print(response.data);
        return response.data;
      } else {
        return ErrorModel(
            message: 'The Status Code is not 200. Please check the endpoint.');
      }
    } on DioException catch (e) {
      print(ErrorModel(message: e.message.toString()));
      return 'false'; // Return error
    }
  }
}
