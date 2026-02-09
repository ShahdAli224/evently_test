import 'package:flutter/material.dart';
import 'package:smooth_page_indicator/smooth_page_indicator.dart';
import '../../utils/app_colors.dart';

class onboarding_dots_buttons extends StatelessWidget {
  const onboarding_dots_buttons({
    super.key,
    required PageController pageController,
    required this.index,
  }) : _pageController = pageController;

  final PageController _pageController;
  final int index;
  @override
  Widget build(BuildContext context) {
    return Center(
      child: SmoothPageIndicator(
        controller: _pageController,
        count: 3,
        effect: ExpandingDotsEffect(activeDotColor: AppColors.blue,dotHeight: 8,dotColor: AppColors.lightGrey,dotWidth: 7),
      ),
    );
  }
}