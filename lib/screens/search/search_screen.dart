import 'dart:async';
import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:recipe_app/screens/search/dummy_recipes.dart';
import 'package:recipe_app/screens/search/result_card.dart';
import 'package:recipe_app/screens/search/search_item.dart';

class SearchScreen extends StatefulWidget {
  const SearchScreen({super.key});

  @override
  State<SearchScreen> createState() => _SearchScreenState();
}

class _SearchScreenState extends State<SearchScreen> {
  final TextEditingController _controller = TextEditingController();
  Timer? _debounce;
  bool _isLoading = false;
  List<SearchItem> _results = [];
  String _query = '';
  @override
  void initState(){
    super.initState();
  }
  @override
  void dispose(){
    _controller.dispose();
    _debounce?.cancel();
    super.dispose();
  }
void _onSearchChanged(String q){
  _debounce?.cancel();
  _debounce = Timer(const Duration(milliseconds: 400), (){
    final trimmed = q.trim();
    if(trimmed.isEmpty){
      setState(() {
        _query = '';
        _results = [];
        _isLoading = false;
      });
    } else {
      setState(() {
        _query = trimmed;
        _isLoading = true;
      });
      final filtered = dummyRecipes.where((item)=>
      item.title.toLowerCase().contains(trimmed.toLowerCase()) ||
      item.category.toLowerCase().contains(
        trimmed.toLowerCase())).toList();
     setState(() {
       _results = filtered;
       _isLoading = false;
     }); 
    }
  });
}
  Widget buildSearchBar(){
    return Padding(
      padding: EdgeInsets.symmetric(horizontal: 16, vertical: 8),
      child: Container(
        height: 46,
        decoration: BoxDecoration(
          borderRadius: BorderRadius.circular(12),
          boxShadow: [
            BoxShadow(
              color: Colors.black.withAlpha(8),
              offset: Offset(0, 2),
              blurRadius: 6,
            ),
          ],
        ),
        child: TextField(
          controller: _controller,
          onChanged: _onSearchChanged,
          textInputAction: TextInputAction.search,
          onSubmitted: (value) => _onSearchChanged(value),
          decoration: InputDecoration(
            hintText: 'Search recipes...',
            prefixIcon: Icon(Icons.search),
            suffixIcon: _query.isNotEmpty?
            IconButton(
              icon: Icon(Icons.close),
              onPressed: (){
              _controller.clear();
              _onSearchChanged('');
            }, 
            ) : null,
            border: InputBorder.none,
            contentPadding: EdgeInsets.symmetric(vertical: 14),
          ),
        ),
      ),
    );
  }

  Widget _emptyState(){
    return Center(
      child: SingleChildScrollView(
        physics: BouncingScrollPhysics(),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Image.asset(
              'assets/images/search.png',
              width: 220,
              height: 220,
              fit: BoxFit.contain,
            ),
            SizedBox(height: 18),
            Text('What are you searching for?',
            style: GoogleFonts.poppins(
              fontSize: 18,
              fontWeight: FontWeight.w600,
            ),
            ),
            SizedBox(height: 8),
            Text('Search for your favorite recipe or find \nsimilar results in this area',
            textAlign: TextAlign.center,
            style: GoogleFonts.poppins(
              fontSize: 13,
              color: Colors.grey[600]),
            ),
          ],
            ),
      ),
        
        );
  }
  
  Widget _noResultState() {
  return SingleChildScrollView(
    child: Column(
      mainAxisAlignment: MainAxisAlignment.center,
      children: [
        SizedBox(height: 36),
        Padding(
          padding: EdgeInsets.symmetric(horizontal: 16),
          child: ClipRRect(
            borderRadius: BorderRadius.circular(12),
            child: Container(
              height: 260,
              width: double.infinity,
              color: Colors.grey.shade50,
              child: Center(
                child: Image.asset(
                  'assets/images/search.png',
                  width: 160,
                  height: 160,
                  fit: BoxFit.contain,
                ),
              ),
            ),
          ),
        ),
        const SizedBox(height: 20),
        Padding(
          padding: const EdgeInsets.symmetric(horizontal: 16.0),
          child: Column(
            children: [
              Text(
                'No result found',
                style: GoogleFonts.poppins(
                  fontSize: 16,
                  fontWeight: FontWeight.w600,
                ),
              ),
              const SizedBox(height: 12),
              Text(
                'Search again or explore our categories',
                style: GoogleFonts.poppins(
                  fontSize: 13,
                  color: Colors.grey[600],
                ),
                textAlign: TextAlign.center,
              ),
            ],
          ),
        ),
        const SizedBox(height: 36),
      ],
    ),
  );
}

  Widget _resultsGrid(){
    return Padding(
      padding: EdgeInsets.symmetric(horizontal: 16, vertical: 8),
      child: GridView.builder(
        shrinkWrap: true,
        physics: BouncingScrollPhysics(),
        gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
        crossAxisCount: 2,
        mainAxisExtent: 300,
        crossAxisSpacing: 12,
        mainAxisSpacing: 12),
        itemCount: _results.length,
         itemBuilder: (context, index){
          final item = _results[index];
          return ResultCard(item: item);
         },
         ),
      );
  }
  Widget _body(){
    if (_query.isEmpty){
      return _emptyState();
    } else if (!_isLoading && _results.isEmpty){
      return _noResultState();
    } else if (_isLoading){
      return Center(
        child: CircularProgressIndicator());
    } else {
      return _resultsGrid();
    }
    }
    @override
    Widget build(BuildContext context){
      return Scaffold(
        backgroundColor: Colors.grey[100],
        appBar: AppBar(
          backgroundColor: Colors.grey[100],
          elevation: 0,
          title: Text(''),
          automaticallyImplyLeading: false,
        ),
        body: SafeArea(
          child: Column(
            children: [
              buildSearchBar(),
              Expanded(
                child: _body()),
           
            ],
            ),
        ),
      );
    }
  }