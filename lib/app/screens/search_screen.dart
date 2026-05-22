import 'package:anime_explore/app/helper/app_color.dart';
import 'package:flutter/material.dart';

class SearchScreen extends StatelessWidget {
  const SearchScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return _BaseScreen(title: SearchBar());
  }
}

class _BaseScreen extends StatelessWidget {
  const _BaseScreen({required this.title});

  final Widget title;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColor.primary,
      appBar: AppBar(title: title,backgroundColor: AppColor.primary,),
      body: Center(
        child: Text(
          "title",
          style: Theme.of(context).textTheme.headlineMedium,
        ),
      ),
    );
  }
}

class SearchBar extends StatefulWidget{
  const SearchBar({super.key});

  @override
  State<SearchBar> createState() => _SearchBarState();
}

class _SearchBarState extends State<SearchBar> {
  final TextEditingController _searchController = TextEditingController();

  @override
  Widget build(BuildContext context) {
    return Expanded(
      child: TextFormField(
        controller: _searchController,
        onChanged: (_){
          setState(() {});
        },
        style: TextStyle(color: AppColor.white),
        decoration: InputDecoration(
          filled: true,
          fillColor: AppColor.white.withOpacity(0.06),
          enabledBorder: OutlineInputBorder(borderSide: BorderSide(color: AppColor.primary),borderRadius: BorderRadius.all(Radius.circular(18))),
          focusedBorder: OutlineInputBorder(borderSide: BorderSide(color: AppColor.secondary,width: 2),borderRadius: BorderRadius.all(Radius.circular(18))),
          border: OutlineInputBorder(
            borderSide: BorderSide(color: AppColor.primary),
            borderRadius: BorderRadius.all(Radius.circular(18))
          ),
          prefixIcon: Icon(Icons.search, color: AppColor.white.withOpacity(0.5),),
          prefixIconConstraints: BoxConstraints(minWidth: 60),
          suffixIcon: _searchController.text.isNotEmpty ? Icon(Icons.close, color: AppColor.white.withOpacity(0.5),) : null,
          suffixIconConstraints: BoxConstraints(minWidth: 60),
          hintText: "Search anime...",
          hintStyle: TextStyle(color: AppColor.white.withOpacity(0.5))
        ),
      )
    );
  }
}

