import 'package:evently_test/ui/utils/app_colors.dart';
import 'package:evently_test/ui/utils/app_routes.dart';
import 'package:evently_test/ui/utils/app_styles.dart';
import 'package:evently_test/ui/widgets/evently_button.dart';
import 'package:flutter/material.dart';

import 'onboarding_items.dart';

class OnboardingPage extends StatefulWidget {
  const OnboardingPage({super.key});

  @override
  State<OnboardingPage> createState() => _OnboardingPageState();
}

class _OnboardingPageState extends State<OnboardingPage> {
  final PageController _pageController=PageController();
  int currentIndex=0;
  @override
  Widget build(BuildContext context) {
    return SafeArea(
      child: Scaffold(
        backgroundColor: AppColors.offWhite,
        body: Stack(
          children: [
              PageView(
                controller: _pageController,
                onPageChanged: (index){
                  setState(() {
                    currentIndex=index;
                  });

                },
                children: [
                  OnboardingItem(pageController:_pageController,currentIndex:currentIndex,image: "assets/images/hot-trending.png",title: "Find Events That Inspire You",description: "Dive into a world of events crafted to fit your unique interests. Whether you're into live music, art workshops, professional networking, or simply discovering new experiences, we have something for everyone. Our curated recommendations will help you explore, connect, and make the most of every opportunity around you.",),
                  OnboardingItem(pageController:_pageController,currentIndex:currentIndex,image: "assets/images/manager-desk.png",title: "Effortless Event Planning",description: "Take the hassle out of organizing events with our all-in-one planning tools. From setting up invites and managing RSVPs to scheduling reminders and coordinating details, we’ve got you covered. Plan with ease and focus on what matters – creating an unforgettable experience for you and your guests.",),
                  OnboardingItem(pageController:_pageController,currentIndex:currentIndex,image: "assets/images/social-media.png",title: "Connect with Friends & Share Moments",description: "Make every event memorable by sharing the experience with others. Our platform lets you invite friends, keep everyone in the loop, and celebrate moments together. Capture and share the excitement with your network, so you can relive the highlights and cherish the memories.",),
                ],
              ),
            Positioned(
              bottom: 12,
              left: 12,
              right: 12,
              child: EventlyButton(text: currentIndex==2?"Get started":"Next",backgroundColor: AppColors.blue,textStyle: AppStyles.white18Medium,
                onPress: (){
                if(currentIndex<2){
                  _pageController.nextPage(duration: Duration(microseconds: 300), curve: Curves.easeInOut);
                }
                else{
                  Navigator.pushReplacement(context, AppRoutes.navigation());
                }
              },),
            )
          ],
        ),
      ),
    );
  }
}
