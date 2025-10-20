import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:recipe_app/screens/search/recipe-detail.dart';
import 'package:recipe_app/screens/search/search_item.dart';

class ResultCard extends StatelessWidget {
  final SearchItem item;
  const ResultCard({super.key, required this.item});

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: (){
        Navigator.push(context, 
        MaterialPageRoute(
          builder: (_)=> RecipeDetailScreen(item: item),
          ),
          );
      },
      child: Container(
        decoration: BoxDecoration(
          color: Colors.white,
          borderRadius: BorderRadius.circular(14),
          boxShadow: [
            BoxShadow(
              color: Colors.black.withAlpha(8),
              blurRadius: 8,
              offset: Offset(0, 4),
            ),
          ],
        ),
        padding: EdgeInsets.all(8),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Stack(
              children: [
              ClipRRect(
                borderRadius: BorderRadius.circular(10),
                child: Image.asset(
                  item.image,
                width: double.infinity,
                height: 150,
                fit: BoxFit.cover,
                ),
                ),
          ],
                ),
                SizedBox(height:  6),
                Text(item.title,
                maxLines: 1,
                overflow: TextOverflow.ellipsis,
                style: GoogleFonts.poppins(
                  fontSize: 14, 
                  fontWeight: FontWeight.w600),
                ),
                SizedBox(height: 4),
            Column(
              children: [
                Row(
                  children: [
                const Icon(Icons.restaurant, 
                color: Colors.grey, size: 16),
                const SizedBox(width: 4),
                Text(
                  item.rating.toString(),
                  style: GoogleFonts.poppins(fontSize: 12),
                ),
                  ],
                ),
                SizedBox(height: 8),
                Row(
                  children: [
                    const Icon(Icons.schedule, size: 14, color: Colors.grey),
                const SizedBox(width: 2),
                Text(
                  item.time,
                  style: GoogleFonts.poppins(
                    fontSize: 12,
                    color: Colors.grey[600],
                  ),
                ),
              ],
            ),
          ],
        ),
      ],
      ),
      ),
    );
  }
}