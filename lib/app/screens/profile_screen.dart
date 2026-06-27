import 'package:anime_explore/app/helper/app_color.dart';
import 'package:flutter/material.dart';

class ProfileScreen extends StatelessWidget {
  const ProfileScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return const _BaseScreen(title: 'Profile');
  }
}

class _BaseScreen extends StatelessWidget {
  const _BaseScreen({required this.title});

  final String title;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColor.primary,
      body: Padding(
        padding: const EdgeInsets.only(top: 60,left: 30,right: 20),
        child: Column(
          children: [
            Column(
              spacing: 3,
              children: [
                Center(
                  child: Container(
                    decoration: BoxDecoration(shape: BoxShape.circle,color: AppColor.secondary,),
                    child: Padding(
                      padding: const EdgeInsets.all(15),
                      child: Icon(Icons.person_2_outlined,color: AppColor.white,size: 40,),
                    ),
                  ),
                ),
                SizedBox(height: 10,),
                Text("Anime Fan", style: TextStyle(color: AppColor.white,fontSize: 20,fontWeight: FontWeight.w700),),
                Text("animefan@example.com", style: TextStyle(color: AppColor.grey_100,fontSize: 13,fontWeight: FontWeight.w500),)
              ],
            ),
            SizedBox(height: 40,),
            Row(
              spacing: 10,
              children: [
                Expanded(
                  child: Container(
                    height: 70,
                    decoration: BoxDecoration(color: AppColor.primary_100,borderRadius: BorderRadius.circular(12))
                  ),
                ),
                Expanded(
                  child: Container(
                      height: 70,
                      decoration: BoxDecoration(color: AppColor.primary_100,borderRadius: BorderRadius.circular(12))
                  ),
                ),
                Expanded(
                  child: Container(
                      height: 70,
                      decoration: BoxDecoration(color: AppColor.primary_100,borderRadius: BorderRadius.circular(12))
                  ),
                ),
              ],
            )
          ],
        ),
      )
    );
  }
}

