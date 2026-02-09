import 'package:evently_test/ui/model/event_dm.dart';
import 'package:evently_test/ui/utils/app_colors.dart';
import 'package:evently_test/ui/utils/app_styles.dart';
import 'package:flutter/material.dart';

class EventWidget extends StatelessWidget {
  final EventDm eventDm;
  const EventWidget({super.key,required this.eventDm});

  @override
  Widget build(BuildContext context) {
    return Container(
      height: MediaQuery.of(context).size.height * .26,
      child: Stack(
        children: [
          ClipRRect(
              borderRadius: BorderRadius.circular(8),
              child: Image.asset(eventDm.categoryDM.imagePath)),
          Column(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              buildDateContainer(),
              buildTitleContainer(),
            ],
          ),
        ],
      ),
    );
  }
  buildDateContainer(){
    return Padding(
      padding: const EdgeInsets.all(8.0),
      child: Align(
        alignment: Alignment.topLeft,
        child: Container(
          padding: EdgeInsets.all(8),
          decoration: BoxDecoration(
            borderRadius: BorderRadius.circular(8),
            color: AppColors.offWhite,

          ),
          child: Text("${eventDm.dateTime.day} jan",style: AppStyles.blue14SemiBold,),
        ),
      ),
    );
  }
  buildTitleContainer(){
    return Container(
      margin: EdgeInsets.all(16),
      padding: EdgeInsets.all(6),
      decoration: BoxDecoration(
        color: AppColors.offWhite,
        borderRadius: BorderRadius.circular(8)
      ),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Expanded(child: Text(eventDm.title,overflow: TextOverflow.ellipsis,maxLines: 2,style: AppStyles.black14Medium,)),
          Icon(false?Icons.favorite:Icons.favorite_border_rounded,color: AppColors.blue,)
        ],
      ),
    );
  }
}
