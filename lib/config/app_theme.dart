import 'package:flutter/material.dart';
import 'app_colors.dart';

ThemeData appTheme = ThemeData(
  primarySwatch: Colors.green, // Memberikan warna dasar hijau
  scaffoldBackgroundColor: AppColors.white,
  
  // Konfigurasi AppBar
  appBarTheme: const AppBarTheme(
    color: AppColors.white,
    elevation: 0,
    iconTheme: IconThemeData(color: AppColors.black),
    titleTextStyle: TextStyle(
      color: AppColors.black,
      fontSize: 20,
      fontWeight: FontWeight.bold,
    ),
  ),
  
  // Konfigurasi Input Field (seperti yang terlihat pada Login/Register)
  inputDecorationTheme: InputDecorationTheme(
    border: OutlineInputBorder(
      borderRadius: BorderRadius.circular(10.0),
      borderSide: const BorderSide(color: AppColors.grey),
    ),
    focusedBorder: OutlineInputBorder(
      borderRadius: BorderRadius.circular(10.0),
      borderSide: const BorderSide(color: AppColors.primaryGreen, width: 2.0),
    ),
    labelStyle: const TextStyle(color: AppColors.grey),
    hintStyle: const TextStyle(color: AppColors.grey),
    contentPadding: const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
  ),

  // Konfigurasi Tombol Utama (Warna Hijau EcoPoin)
  elevatedButtonTheme: ElevatedButtonThemeData(
    style: ElevatedButton.styleFrom(
      backgroundColor: AppColors.primaryGreen,
      foregroundColor: AppColors.white,
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(10),
      ),
      padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 15),
      textStyle: const TextStyle(
        fontSize: 16,
        fontWeight: FontWeight.bold,
      ),
    ),
  ),
  
  // Konfigurasi Teks
  textTheme: const TextTheme(
    bodyMedium: TextStyle(color: AppColors.black),
    titleLarge: TextStyle(color: AppColors.black, fontWeight: FontWeight.bold),
    // Anda bisa menambahkan konfigurasi font spesifik di sini
  ),
  
  useMaterial3: true,
);