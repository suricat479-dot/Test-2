import 'package:dio/dio.dart';
import 'package:month_4/Test%202/model.dart';


class Repository {
final Dio _dio = Dio();

Future<ImageModel>getImage() async {
final Response response = await _dio.get("https://api.thecatapi.com/v1/images/search");
return ImageModel.fromJson(response.data[0]);
}
}