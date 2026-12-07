import 'dart:async';
import 'dart:convert';

import 'package:http/http.dart' as http;
import 'package:image_picker/image_picker.dart';

import '../core/app_config.dart';
import '../models/digit_prediction.dart';

class ApiException implements Exception {
  final String message;

  const ApiException(this.message);

  @override
  String toString() => message;
}

class MnistApiService {
  Future<DigitPrediction> predict(XFile image) async {
    try {
      final request = http.MultipartRequest(
        'POST',
        Uri.parse('${AppConfig.baseUrl}/predict'),
      );

      request.files.add(
        http.MultipartFile.fromBytes(
          'image',
          await image.readAsBytes(),
          filename: image.name,
        ),
      );

      final streamedResponse = await request.send().timeout(
        AppConfig.requestTimeout,
      );

      final response = await http.Response.fromStream(streamedResponse);
      final decoded = jsonDecode(utf8.decode(response.bodyBytes));

      if (decoded is! Map) {
        throw const ApiException('استجابة غير متوقعة من السيرفر.');
      }

      final data = Map<String, dynamic>.from(decoded);

      if (response.statusCode != 200) {
        throw ApiException(
          data['error']?.toString() ?? 'حدث خطأ أثناء تحليل الصورة.',
        );
      }

      return DigitPrediction.fromJson(data);
    } on TimeoutException {
      throw const ApiException('السيرفر استغرق وقتًا طويلًا في الرد.');
    } on http.ClientException {
      throw const ApiException('تعذر الاتصال بالسيرفر. تأكد أنه يعمل.');
    } on FormatException {
      throw const ApiException('السيرفر أرسل استجابة غير مفهومة.');
    }
  }
}
