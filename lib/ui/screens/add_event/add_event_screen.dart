import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:evently_test/ui/model/event_dm.dart';
import 'package:evently_test/ui/model/user_dm.dart';
import 'package:evently_test/ui/utils/app_colors.dart';
import 'package:evently_test/ui/utils/constants.dart';
import 'package:evently_test/ui/widgets/app_text_field.dart';
import 'package:evently_test/ui/widgets/categories_tab_bar.dart';
import 'package:evently_test/ui/widgets/evently_button.dart';
import 'package:flutter/material.dart';

import '../../utils/app_styles.dart';

class AddEventScreen extends StatefulWidget {

  const AddEventScreen({super.key});

  @override
  State<AddEventScreen> createState() => _AddEventScreenState();
}

class _AddEventScreenState extends State<AddEventScreen> {
  CategoryDM selectedCategory=AppConstants.customeCategories[0];
  DateTime selectedDate=DateTime.now();
  TimeOfDay selectedTime=TimeOfDay.now();
  TextEditingController titleController=TextEditingController();
  TextEditingController descriptionController=TextEditingController();
  @override
  Widget build(BuildContext context) {
    return SafeArea(
      child: Scaffold(
        backgroundColor: AppColors.offWhite,
        appBar: AppBar(
          title:Text("Add Event",style: AppStyles.black16Medium,),
          centerTitle: true,
          backgroundColor: Colors.transparent,
        ),
        body: Padding(
          padding: const EdgeInsets.all(8.0),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              Expanded(
                child: SingleChildScrollView(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.stretch,
                    children: [
                    Image.asset(selectedCategory.imagePath,height: MediaQuery.of(context).size.height*.25,),
                    SizedBox(height: 16,),
                    CategoriesTabBar(categories: AppConstants.customeCategories, onChanged: (selectedCategory){
                      this.selectedCategory=selectedCategory;
                      setState(() {});
                    }),
                    SizedBox(height: 16,),
                    Text("Title",style: AppStyles.black16Medium,),
                    SizedBox(height: 8,),
                    AppTextField(hint: 'Event Title',controller: titleController
                      ,),
                    SizedBox(height: 16,),
                    Text("Description",style: AppStyles.black16Medium,),
                    SizedBox(height: 8,),
                    AppTextField(hint: "Event Description....",minLines: 4,controller: descriptionController,),
                    SizedBox(height: 16,),
                    buildChooseDateRow(),
                    SizedBox(height: 16,),
                    buildChooseTimeRow(),
                  ],),
                ),
              ),
              buildAddEventButton(),
          
          
          
            ],
          ),
        ),
      ),
    );
  }

   buildAddEventButton() => EventlyButton(text: "Add Event", onPress: () async {
   var collection=FirebaseFirestore.instance.collection("events");
   var documentRef=collection.doc();
   selectedDate=DateTime(selectedDate.year,selectedDate.month,selectedDate.day,selectedTime.hour,selectedTime.minute);
   EventDm eventDm=EventDm(
       id: documentRef.id,
       ownerId: UserDm.currentUser!.id,
       categoryDM: selectedCategory, title: titleController.text,
       description: descriptionController.text, dateTime: selectedDate);
   documentRef.set(eventDm.toJson());
   Navigator.pop(context);
   // var documentRef = await collection.add(eventDm.toJson());
   // documentRef.update({"id":documentRef.id});

   });

   buildChooseTimeRow() {
    return Row(children: [
                Icon(Icons.access_time,color: Colors.blue,size: 24,),
                SizedBox(width: 8,),
                Text("Event Time",style: AppStyles.black16Medium,),
                Spacer(),
                InkWell(
                  onTap: ()async{
                    selectedTime=await showTimePicker(
                        context: context,
                        initialTime: TimeOfDay.now()) ??selectedTime;
                    setState(() {});
                  },
                  child: Text("Choose Time",style: AppStyles.blue14Regular.copyWith(
                    decoration: TextDecoration.underline
                  ),),
                ),
              ],);
  }

   buildChooseDateRow() {
    return Row(children: [
                Icon(Icons.date_range,color: Colors.blue,size: 24,),
                SizedBox(width: 8,),
                Text("Event Date",style: AppStyles.black16Medium,),
                Spacer(),
                InkWell(
                  onTap: ()async{
                    selectedDate= await showDatePicker(context: context,
                        firstDate: DateTime.now(),
                        lastDate: DateTime.now().add(Duration(days: 365)),
                      initialDate: selectedDate,
                    )??selectedDate;
                    setState(() {});
                  },
                  child: Text("Choose Date",style: AppStyles.blue14Regular.copyWith(
                    decoration: TextDecoration.underline
                  ),),
                ),
              ],);
  }
}
