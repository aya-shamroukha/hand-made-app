import 'package:dio/dio.dart';

import '../model/error_model.dart';

abstract class DiscountService {
  getAllDiscount();
  late String baseUrl = 'http://159.198.75.161:1220/';
}

class DiscountImpl extends DiscountService {
  @override
  getAllDiscount() async {
    Dio dio = Dio();
    try {
      Response response = await dio.get('${baseUrl}discount/',
          options: Options(sendTimeout: const Duration(seconds: 60), headers: {
            "Connection": "keep-alive",
            "Authorization":
                 'Token 50c34572991dbff5d4840864515dee1a73209590'
          }));

      if (response.statusCode == 200) {
        print(response.data);

        return response.data; // Return success
      } else {
        return 'false'; // Return error
      }
    } on DioException catch (e) {
      print(ErrorModel(message: e.message.toString()));
      return 'false'; // Return error
    }
  }
}
