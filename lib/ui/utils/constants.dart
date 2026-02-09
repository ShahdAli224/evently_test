import 'package:evently_test/ui/model/event_dm.dart';
import 'package:flutter/material.dart';

import 'app_assets.dart';

abstract final class AppConstants{
  static  CategoryDM all=CategoryDM(name: "all", imagePath: "", icon: Icons.border_all_outlined);
  static  CategoryDM sport=CategoryDM(name: "Sport", imagePath: AppAssets.sport1, icon: Icons.bike_scooter);
  static  CategoryDM bookingClub=CategoryDM(name: "BookingClub", imagePath: AppAssets.bookClub1, icon: Icons.menu_book);
  static  CategoryDM birthday=CategoryDM(name: "Birthday", imagePath: AppAssets.birthday1, icon: Icons.cake);
  static  CategoryDM meeting=CategoryDM(name: "Meeting", imagePath: AppAssets.meeting1, icon: Icons.meeting_room);
  static  CategoryDM exhibition=CategoryDM(name: "Exhibition", imagePath: AppAssets.exhibition1, icon: Icons.access_time_filled_rounded);
static List<CategoryDM> allCategories=[all,sport,bookingClub,birthday,meeting,exhibition];
  static List<CategoryDM> customeCategories=[sport,bookingClub,birthday,meeting,exhibition];
}