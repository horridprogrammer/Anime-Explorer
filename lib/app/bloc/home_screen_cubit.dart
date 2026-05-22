import 'package:anime_explore/app/helper/enum_helper.dart';
import 'package:anime_explore/app/modal/anime_modal.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import '../helper/api_helper.dart';

class HomeScreenState {

  AnimeModal? topAnime;
  AnimeModal? trendingAnime;
  AnimeReqState topAnimeReqState;
  AnimeReqState trendingAnimeReqState;

  String errorMsg;

  HomeScreenState({
    this.topAnime,
    this.trendingAnime,
    this.topAnimeReqState = AnimeReqState.none,
    this.trendingAnimeReqState = AnimeReqState.none,
    this.errorMsg = '',
  });

  HomeScreenState copyWith({
    AnimeModal? topAnime,
    AnimeModal? trendingAnime,
    AnimeReqState? topAnimeReqState,
    AnimeReqState? trendingAnimeReqState,
    String? errorMsg,
  }) {

    return HomeScreenState(
      topAnime: topAnime ?? this.topAnime,
      trendingAnime: trendingAnime ?? this.trendingAnime,
      topAnimeReqState: topAnimeReqState ?? this.topAnimeReqState,
      trendingAnimeReqState: trendingAnimeReqState ?? this.trendingAnimeReqState,
      errorMsg: errorMsg ?? this.errorMsg,
    );
  }
}

class HomeScreenCubit
    extends Cubit<HomeScreenState> {

  HomeScreenCubit()
      : super(HomeScreenState());

  final ApiHelper _apiHelper = ApiHelper();

  Future<void> getTopAnime() async {
    try {
      emit(state.copyWith(topAnimeReqState: AnimeReqState.loading,),);
      final response = await _apiHelper.getTopAnime();
      emit(state.copyWith(topAnime: response, topAnimeReqState: AnimeReqState.success,),);
    } catch (e) {
      emit(state.copyWith(topAnimeReqState: AnimeReqState.failed, errorMsg: e.toString(),),);
    }
  }

  Future<void> getTrendingAnime() async{
    try{
      emit(state.copyWith(trendingAnimeReqState: AnimeReqState.loading, ),);
      final response = await _apiHelper.getTrendingAnime();
      emit(state.copyWith(trendingAnime: response, trendingAnimeReqState: AnimeReqState.success));
    }catch(e){
      emit(state.copyWith(topAnimeReqState: AnimeReqState.failed, errorMsg: e.toString()));
    }
  }
}