import 'dart:async';

import 'package:anime_explore/app/bloc/home_screen_cubit.dart';
import 'package:anime_explore/app/helper/app_color.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import '../modal/anime_modal.dart';

class HomeScreen extends StatelessWidget {
  const HomeScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return const _BaseScreen(
        title: 'ANIME EXPLORE'
    );
  }
}

class _BaseScreen extends StatefulWidget {
  const _BaseScreen({required this.title});

  final String title;

  @override
  State<_BaseScreen> createState() => _BaseScreenState();
}

class _BaseScreenState extends State<_BaseScreen> {
  final HomeScreenCubit _cubit = HomeScreenCubit();
  final PageController _pageController = PageController();
  Timer? _timer;
  int _currentPage = 0;

  void _startAutoScroll() {

    _timer = Timer.periodic(
      const Duration(seconds: 3),

          (timer) {

        final animeList =
            _cubit.state
                .trendingAnime
                ?.data ??
                [];

        if (animeList.isEmpty) {
          return;
        }

        if (_currentPage <
            animeList.take(3).length - 1) {

          _currentPage++;

        } else {

          _currentPage = 0;
        }

        _pageController.animateToPage(
          _currentPage,

          duration:
          const Duration(
              milliseconds: 500),

          curve: Curves.easeInOut,
        );
      },
    );
  }

  @override
  void initState() {
    super.initState();
    _cubit.getTopAnime();
    _cubit.getTrendingAnime();
    _startAutoScroll();
  }

  Widget _screenHeader(){
    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      children: [
        Text(widget.title,style: TextStyle(color: AppColor.white),),
        Row(
          spacing: 10,
          children: [
            Container(
              padding: const EdgeInsets.all(7),
              decoration: BoxDecoration(color: AppColor.primary_100,shape: BoxShape.circle),
              child: Icon(Icons.search,color: AppColor.white,),
            ),
            Container(
              padding: const EdgeInsets.all(7),
              decoration: BoxDecoration(color: AppColor.primary_100,shape: BoxShape.circle),
              child: Icon(Icons.notifications_none,color: AppColor.white,),
            ),
            Container(
              padding: const EdgeInsets.all(7),
              decoration: BoxDecoration(color: AppColor.primary_100,shape: BoxShape.circle),
              child: Icon(Icons.person_2_outlined,color: AppColor.white,),
            )
          ],
        )
      ],
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColor.primary,
      appBar: AppBar(title: _screenHeader(),backgroundColor: AppColor.primary,),
      body: SingleChildScrollView(
        child: Padding(
          padding: const EdgeInsets.symmetric(horizontal: 20),
          child: Column(
            children: [
              BlocBuilder<HomeScreenCubit, HomeScreenState>(
                bloc: _cubit,
                builder: (context, state) {
                  return SizedBox(
                    height: 450,
                    child: PageView(
                      controller: _pageController,
                      children:
                      (state.trendingAnime?.data ?? [])
                          .take(3)
                          .toList()
                          .asMap()
                          .entries
                          .map((entry) {

                        final index = entry.key;
                        final anime = entry.value;

                        return HeaderCard(
                          imageUrl: anime.images?.jpg?.largeImageUrl,
                          trending: (index + 1),
                          year: anime.year,
                          episodes: anime.episodes,
                          title: anime.titleEnglish ?? anime.titleJapanese,
                          desc: anime.synopsis,
                          col: anime.genres?.take(3).map((gener) {
                            return gener.name ?? "";
                          }).toList(),
                        );
                      }).toList(),
                    ),
                  );
                }
              ),
              SizedBox(height: 20,),
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                crossAxisAlignment: CrossAxisAlignment.end,
                children: [
                  Text("Trending Now", style: TextStyle(fontSize: 20, fontWeight: FontWeight.w900, color: AppColor.white),),
                  Text("See All", style: TextStyle(color: AppColor.secondary),)
                ],
              ),
              SizedBox(height: 20,),
              BlocBuilder<HomeScreenCubit, HomeScreenState>(
                  bloc: _cubit,
                  builder: (context, state) {
                    return SingleChildScrollView(
                      scrollDirection: Axis.horizontal,
                      child: Row(
                        spacing: 10,
                        children: (state.trendingAnime?.data ?? []).skip(3).map((anime){
                          return InfoCards(
                            title: anime.titles?.firstWhere((t) => t.type?.toLowerCase() == "english", orElse: () => anime.titles?.firstWhere((t) => t.type?.toLowerCase() == "japanese", orElse: () => Titles(),) ?? Titles(),).title,
                            desc: anime.genres?.map((g)=>g.name).join(', '),
                            imageUrl: anime.images?.jpg?.largeImageUrl,
                            rating: anime.score,
                          );
                        }).toList(),
                      ),
                    );
                  }
              ),
              SizedBox(height: 20,),
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                crossAxisAlignment: CrossAxisAlignment.end,
                children: [
                  Text("Top Rated", style: TextStyle(fontSize: 20, fontWeight: FontWeight.w900, color: AppColor.white),),
                  Text("See All", style: TextStyle(color: AppColor.secondary),)
                ],
              ),
              SizedBox(height: 20,),
              BlocBuilder<HomeScreenCubit, HomeScreenState>(
                bloc: _cubit,
                builder: (context, state) {
                  return SingleChildScrollView(
                    scrollDirection: Axis.horizontal,
                    child: Row(
                      spacing: 10,
                      children: (state.topAnime?.data ?? []).map((anime){
                        return InfoCards(
                          title: anime.titles?.firstWhere((t) => t.type?.toLowerCase() == "english", orElse: () => anime.titles?.firstWhere((t) => t.type?.toLowerCase() == "japanese", orElse: () => Titles(),) ?? Titles(),).title,
                          desc: anime.genres?.map((g)=>g.name).join(', '),
                          imageUrl: anime.images?.jpg?.largeImageUrl,
                          rating: anime.score,
                        );
                      }).toList(),
                    ),
                  );
                }
              ),
              SizedBox(height: 20,),
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                crossAxisAlignment: CrossAxisAlignment.end,
                children: [
                  Text("Recommended for you", style: TextStyle(fontSize: 20, fontWeight: FontWeight.w900, color: AppColor.white),),
                  Text("See All", style: TextStyle(color: AppColor.secondary),)
                ],
              ),
              SizedBox(height: 20,),
              SingleChildScrollView(
                scrollDirection: Axis.horizontal,
                child: Row(
                  spacing: 10,
                  children: [
                    InfoCards(),
                    InfoCards(),
                    InfoCards(),
                    InfoCards(),
                    InfoCards(),
                  ],
                ),
              ),
            ],
          ),
        ),
      )
    );
  }
}

class HeaderCard extends StatelessWidget {
  final int? trending;
  final int? year;
  final int? episodes;
  final String? title;
  final String? desc;
  final String? imageUrl;
  final List<String>? col;
  const HeaderCard({
    super.key, this.imageUrl, this.trending, this.year, this.episodes, this.title, this.desc, this.col,
  });

  @override
  Widget build(BuildContext context) {
    return Stack(
      children: [
        Container(
          height: 450,
          width: double.infinity,
          decoration: BoxDecoration(
              color: AppColor.white,
              borderRadius: BorderRadius.all(Radius.circular(20))
          ),
          child: ClipRRect(
            borderRadius: BorderRadius.all(Radius.circular(15)),
            child: imageUrl != null
                ? Image.network(
              imageUrl!,
              height: 190,
              width: 140,
              fit: BoxFit.fill,
              errorBuilder: (_, __, ___) => Container(
                height: 190,
                width: 140,
                color: AppColor.white,
              ),
            )
                : Container(
              height: 190,
              width: 140,
              color: AppColor.white,
            ),
          ),
        ),
        Positioned(
          bottom: 25,
          left: 0,
          right: 0,
          child: Padding(
            padding: const EdgeInsets.symmetric(horizontal: 25),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              spacing: 10,
              children: [
                Row(
                  spacing: 10,
                  children: [
                    Container(
                      width: 110,
                      height: 25,
                      decoration: BoxDecoration(color: AppColor.red_100,borderRadius: BorderRadius.all(Radius.circular(15))),
                      child: Center(child: Text("#$trending Trending", style: TextStyle(color: AppColor.white,fontWeight: FontWeight.w900),)),
                    ),
                    Text((year ?? 0).toString(), style: TextStyle(color: AppColor.white),),
                    Container(
                      width: 5,
                      height: 5,
                      decoration: BoxDecoration(shape: BoxShape.circle, color: AppColor.grey_100),
                    ),
                    Text("$episodes Episodes", style: TextStyle(color: AppColor.white),)
                  ],
                ),
                Text(title ?? "",style: TextStyle(color: AppColor.white,fontWeight: FontWeight.w700,fontSize: 35),maxLines: 2,),
                Text(desc ?? "", style: TextStyle(color: AppColor.white,fontWeight: FontWeight.w700,fontSize: 15),maxLines: 2,),
                Row(
                  spacing: 7,
                  children: col?.map((name) {
                    return Container(
                      decoration: BoxDecoration(color: AppColor.white.withOpacity(0.2),borderRadius: BorderRadius.all(Radius.circular(12))),
                      child: Padding(
                        padding: const EdgeInsets.symmetric(horizontal: 8.0),
                        child: Text(name, style: TextStyle(color: AppColor.white),),
                      ),
                    );
                  }).toList() ?? [],
                ),
                Row(
                  spacing: 10,
                  children: [
                    CustomButton(icon: Icons.play_arrow,title: "Watch Now",buttonColor: AppColor.white,textColor: AppColor.black,),
                    CustomButton(icon: Icons.info_outline,title: "More Info",buttonColor: AppColor.black,textColor: AppColor.white,)
                  ],
                )
              ],
            ),
          ),
        )
      ],
    );
  }
}

class CustomButton extends StatelessWidget {
  final IconData? icon;
  final String? title;
  final Color? buttonColor;
  final Color? textColor;
  const CustomButton({
    super.key, this.icon, this.title, this.buttonColor, this.textColor,
  });

  @override
  Widget build(BuildContext context) {
    return Expanded(
      child: GestureDetector(
        onTap: (){},
        child: Container(
          decoration: BoxDecoration(color: buttonColor, borderRadius: BorderRadius.all(Radius.circular(12))),
          child: Padding(
            padding: const EdgeInsets.all(8.0),
            child: Row(
              mainAxisAlignment: MainAxisAlignment.spaceEvenly,
              children: [
                if(icon != null)
                  Icon(icon, color: textColor,),
                Text(title ?? "", style: TextStyle(color: textColor),)
              ],
            ),
          ),
        ),
      ),
    );
  }
}

class InfoCards extends StatelessWidget {
  final String? title;
  final String? desc;
  final String? imageUrl;
  final double? rating;
  const InfoCards({
    super.key, this.title, this.desc, this.imageUrl, this.rating,
  });

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      width: 140,
      child: Column(
        spacing: 5,
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Stack(
            children: [
              ClipRRect(
                borderRadius: BorderRadius.all(Radius.circular(15)),
                child: imageUrl != null
                    ? Image.network(
                        imageUrl!,
                        height: 190,
                        width: 140,
                        fit: BoxFit.fill,
                        errorBuilder: (_, __, ___) => Container(
                          height: 190,
                          width: 140,
                          color: AppColor.white,
                        ),
                      )
                    : Container(
                        height: 190,
                        width: 140,
                        color: AppColor.white,
                      ),
              ),
              Positioned(
                top:10,
                right: 10,
                child: Container(
                  height: 20,
                  width: 50,
                  decoration: BoxDecoration(color: AppColor.primary,borderRadius: BorderRadius.all(Radius.circular(10))),
                  child: Row(
                    mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                    children: [
                      Icon(Icons.star, color: AppColor.starColor,size: 13,),
                      Text(rating.toString(),style: TextStyle(color: AppColor.white, fontSize: 12,fontWeight: FontWeight.w700),)
                    ],
                  ),
                ),
              )
            ],
          ),
          Text(title ?? "", style: TextStyle(color: AppColor.white),maxLines: 1,),
          Text(desc ?? "", style: TextStyle(color: AppColor.grey_100),maxLines: 1,)
        ],
      ),
    );
  }
}

