import 'package:evently_test/ui/screens/onBoarding/onboarding_dots.dart';
import 'package:evently_test/ui/utils/app_colors.dart';
import 'package:evently_test/ui/utils/app_routes.dart';
import 'package:evently_test/ui/utils/app_styles.dart';
import 'package:flutter/material.dart';

class OnboardingItem extends StatelessWidget {
final String image, title, description;
final int currentIndex;
final PageController pageController;
  const OnboardingItem({super.key,required this.pageController, required this.image,required this.title,required this.description,required this.currentIndex});

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 12,vertical: 8),
      child: Column(
        //mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [

              currentIndex!=0?InkWell(
                onTap: (){
                  pageController.previousPage(duration: Duration(microseconds: 300), curve: Curves.easeInOut);
                },
                child: Container(
                  decoration: BoxDecoration(
                    color: AppColors.white,
                    borderRadius: BorderRadius.circular(8),

                  ),
                  child: Padding(
                    padding: const EdgeInsets.all(8.0),
                    child: Icon(Icons.arrow_back_ios_rounded,color: AppColors.blue,),
                  ),),
              ):SizedBox(width: 20,),
              Image.asset("assets/images/Evently.png",width: 142,height: 27,),

              InkWell(
                onTap: (){
                  if(currentIndex<2)
                  Navigator.push(context, AppRoutes.navigation());
                },
                child: Container(
                    decoration: BoxDecoration(
                      color: AppColors.white,
                      borderRadius: BorderRadius.circular(8)
                    ),
                    child: Padding(
                      padding: const EdgeInsets.all(8.0),
                      child: Text(currentIndex==2?"":"Skip",style: AppStyles.blue14SemiBold,),
                    )),
              )
            ],
          ),
          SizedBox(height: 40,),
          Image.asset("$image"),
          SizedBox(height: 30,),
          onboarding_dots_buttons(pageController: pageController,index: currentIndex,),
          SizedBox(height: 30,),
          Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text("$title",style: AppStyles.black20SemiBold,),

              Text("$description",style: AppStyles.grey16Regular,)
            ],
          ),

        ],
      ),
    );
  }
}
