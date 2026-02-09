import 'package:evently_test/ui/model/event_dm.dart';
import 'package:evently_test/ui/model/user_dm.dart';
import 'package:evently_test/ui/utils/app_assets.dart';
import 'package:evently_test/ui/utils/app_colors.dart';
import 'package:evently_test/ui/utils/app_routes.dart';
import 'package:evently_test/ui/utils/app_styles.dart';
import 'package:evently_test/ui/utils/constants.dart';
import 'package:evently_test/ui/widgets/categories_tab_bar.dart';
import 'package:evently_test/ui/widgets/event_widget.dart';
import 'package:flutter/material.dart';
import 'package:flutter_svg/svg.dart';

import '../../../../../firebase_utils/firestore_utility.dart';

class HomeTab extends StatefulWidget {
  const HomeTab({super.key});

  @override
  State<HomeTab> createState() => _HomeTabState();
}

class _HomeTabState extends State<HomeTab> {
  List<EventDm> events=[];
  @override
  void initState() {
    // TODO: implement initState
    super.initState();
    loadEvents();
  }
  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 16.0,vertical: 12),
      child: Column(
        children: [buildHeader(),
        buildCategoriesTabBar(),
        buildEventsList(),],
      ),
    );
  }

  buildHeader(){
    final user = UserDm.currentUser;

    if (user == null) {
      return const SizedBox();
    }
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
          Text("Welcome back",style: AppStyles.grey14Regular,),
          Spacer(),
          SvgPicture.asset("assets/images/sun.svg"),
          SizedBox(width: 8,),
          Container(
            decoration:BoxDecoration(
                color: AppColors.blue,
                borderRadius: BorderRadius.circular(8)
            ),
            child: Padding(
              padding: const EdgeInsets.symmetric(vertical: 6,horizontal: 8),
              child: Text("EN",style: AppStyles.white16SemiBold,),
            ),),


        ],),
        Text(UserDm.currentUser!.name,style: AppStyles.black20SemiBold,)
      ],
    );
  }

  buildCategoriesTabBar(){
    return CategoriesTabBar(
      categories:AppConstants.allCategories,
      onChanged:(category){
        print(category.name);
      } ,
    );
  }

  buildEventsList(){
    return Expanded(
      child: ListView.builder(
          itemCount: events.length,
          itemBuilder: (context,Index){
        return InkWell(
          onTap: (){
            Navigator.push(context, AppRoutes.eventDetails(events[Index]));
          },
          child: Padding(
            padding: const EdgeInsets.symmetric(vertical: 8),
            child: EventWidget(eventDm: events[Index]),
          ),
        );

      }),
    );
  }
  loadEvents()async{
    events=await getEventsFromFirestore();
    setState(() {
    });
  }
}
