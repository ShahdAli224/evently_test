 import 'package:evently_test/ui/model/event_dm.dart';
import 'package:evently_test/ui/utils/app_colors.dart';
import 'package:evently_test/ui/utils/app_routes.dart';
import 'package:evently_test/ui/utils/app_styles.dart';
import 'package:flutter/material.dart';
import 'package:intl/intl.dart';


class EventDetailsScreen extends StatelessWidget {
  final EventDm event;
  const EventDetailsScreen({super.key,required this.event});

  @override
  Widget build(BuildContext context) {
      String date=DateFormat('d MMMM').format(event.dateTime);
     String time=DateFormat("h:mm a").format(event.dateTime);
    
      return SafeArea(
        child: Scaffold(
          backgroundColor: AppColors.offWhite,
          body: Padding(
            padding: const EdgeInsets.all(20.0),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.stretch,
              children: [
                buildHeader(context),
                SizedBox(height: 20,),
                Image.asset("${event.categoryDM.imagePath}",height: MediaQuery.of(context).size.height*.3),
                Text(event.title,style: AppStyles.black18Medium,),
                SizedBox(height: 10,),
                Container(
                  padding: EdgeInsets.all(16),
                  decoration: BoxDecoration(
                    color: AppColors.white,
                    borderRadius: BorderRadius.circular(16)
                  ),
                  child: Row(
                  children: [
                    Container(
                        padding: EdgeInsets.all(12),
                        decoration: BoxDecoration(
                            color: AppColors.offWhite,
                            borderRadius: BorderRadius.circular(8)
                        ),
                        child: Icon(Icons.date_range_rounded,color: AppColors.blue,)),
                    Padding(
                      padding: const EdgeInsets.symmetric(horizontal: 16),
                      child: Column(
                        children: [
                          Text("$date",style: AppStyles.black16Medium,),
                          Text("$time",style: AppStyles.grey16Medium,)
                         ],
                      ),
                    )
                  ],
                ),),
                SizedBox(height: 10,),
                Text("Description",style: AppStyles.black16Medium,),
                SizedBox(height: 10,),
                Container(
                  padding: EdgeInsets.all(16),
                  decoration:BoxDecoration(
                  color: AppColors.white,
                  borderRadius: BorderRadius.circular(16),
                ),
                child: Text(event.description,style: AppStyles.black14Medium,),
                )

              ],
                    ),
          ),
      ),
    );
  }
  buildHeader(BuildContext context){
    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      children: [
      Container(
        padding: EdgeInsets.all(8),
        decoration: BoxDecoration(
          color: AppColors.white,
          borderRadius: BorderRadius.circular(12),
        ),
        child: Icon(Icons.arrow_back_ios_new_rounded,color: AppColors.blue,),
      ),
      Text("Event Details",style: AppStyles.black16Medium,),
      Row(
        children: [
          InkWell(
              onTap: (){
                Navigator.push(context, AppRoutes.editEvent(event));
              },
              child: Image.asset("assets/images/edit.png")),
          SizedBox(width: 10,),
          Image.asset("assets/images/delete.png")
        ],
      ),

    ],);
  }
}
