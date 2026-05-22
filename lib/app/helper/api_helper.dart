import 'dart:convert';

import 'package:anime_explore/app/config/app_config.dart';
import 'package:anime_explore/app/helper/api_constants.dart';
import 'package:anime_explore/app/modal/anime_modal.dart';
import 'package:http/http.dart' as http;

class ApiHelper {

  final String baseUrl = AppConfig.apiBaseUrl;

  Future<AnimeModal> getTopAnime() async{
    final response = await http.get(
      Uri.parse(
        "$baseUrl${ApiConstants.topAnime}"
      )
    );

    final data = jsonDecode(response.body);
    return AnimeModal.fromJson(data);
  }

  Future<AnimeModal> getTrendingAnime() async{
    final response = await http.get(
      Uri.parse(
        "$baseUrl${ApiConstants.trending}"
      )
    );

    final data = jsonDecode(response.body);
    return AnimeModal.fromJson(data);
  }

}