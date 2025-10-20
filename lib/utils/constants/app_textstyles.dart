import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';

class AppTextStyles{
  AppTextStyles();
  //App title style
  static TextStyle appTitle= GoogleFonts.poppins(
    fontSize: 32,
    fontWeight: FontWeight.bold,
    color:Colors.black,
  );
  //Tagline Style
  static TextStyle subtitle =  GoogleFonts.nunito(
    fontSize: 24,
    color:Colors.grey.shade500,
  );
   static TextStyle heading= GoogleFonts.poppins(
    fontSize: 32,
    fontWeight: FontWeight.bold,
    color:Colors.green.shade200,
   );
   static TextStyle hb =  GoogleFonts.nunito(
    fontSize: 16,
    color:Colors.black,
  );
  
   
}