
import 'package:evently_test/ui/model/event_dm.dart';
import 'package:evently_test/ui/screens/add_event/add_event_screen.dart';
import 'package:evently_test/ui/screens/edit_event/edit_event_screen.dart';
import 'package:evently_test/ui/screens/event_details/event_details_screen.dart';
import 'package:evently_test/ui/screens/login/login_screen.dart';
import 'package:evently_test/ui/screens/onBoarding/onboarding_page.dart';
import 'package:evently_test/ui/screens/register/register_screen.dart';
import 'package:flutter/material.dart';

import '../screens/navigation/navigation_screen.dart';

abstract final class AppRoutes {
  static MaterialPageRoute get login{
    return MaterialPageRoute(builder: (_)=>LoginScreen());
}// get function that donot put () and not accept attribute

static MaterialPageRoute register(){
    return MaterialPageRoute(builder: (_)=>RegisterScreen());
}
static MaterialPageRoute navigation(){
    return MaterialPageRoute(builder: (_)=> NavigationScreen());
}
  static MaterialPageRoute onBoarding(){
    return MaterialPageRoute(builder: (_)=> OnboardingPage());
  }
  static MaterialPageRoute addEvent(){
    return MaterialPageRoute(builder: (_)=> AddEventScreen());
  }
  static MaterialPageRoute eventDetails(EventDm event){
    return MaterialPageRoute(builder: (_)=> EventDetailsScreen(event:event ,));
  }
  static MaterialPageRoute editEvent(EventDm event){
    return MaterialPageRoute(builder: (_)=> EditEventScreen(event:event ,));
  }
}