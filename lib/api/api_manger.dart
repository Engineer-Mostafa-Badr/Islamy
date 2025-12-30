import 'dart:convert';

import 'package:intl/intl.dart';

import 'package:http/http.dart' as http;
import 'package:islamy_app/api/response/pray_time_response.dart';
import 'package:islamy_app/api/response/radio_response_model.dart';
import 'package:islamy_app/api/response/receiters_response_model.dart';
import 'package:islamy_app/model/radio_receiter_model.dart';

class ApiManger {
  Future<RadioResponseModel> getRadioData() async {
    Uri uri = Uri.parse('https://mp3quran.net/api/v3/radios?language=ar');
    final response = await http.get(uri);
    final json = jsonDecode(response.body);

    return RadioResponseModel.fromJson(json);
  }

  Future<ReceitersResponseModel> getReceitersData() async {
    Uri uri = Uri.parse('https://www.mp3quran.net/api/v3/reciters?language=ar');
    final response = await http.get(uri);
    final json = jsonDecode(response.body);

    return ReceitersResponseModel.fromJson(json);
  }

  Future<RadioReceiterModel> getAllData() async {
    final result = await Future.wait([getRadioData(), getReceitersData()]);

    return RadioReceiterModel(
      radioResponseModel: result[0] as RadioResponseModel,
      receitersResponseModel: result[1] as ReceitersResponseModel,
    );
  }

  Future<PrayTimeResponse> getPrayTime() async {
    final date = DateFormat('dd-MM-yyy').format(DateTime.now());
    final uri = Uri.parse(
      'https://api.aladhan.com/v1/timingsByCity/$date?city=alexandria&country=egypt',
    );
    final response = await http.get(uri);
    final json = jsonDecode(response.body);

    return PrayTimeResponse.fromJson(json);
  }
}
