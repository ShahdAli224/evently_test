import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:evently_test/ui/model/event_dm.dart';
import 'package:evently_test/ui/utils/app_colors.dart';
import 'package:evently_test/ui/utils/app_routes.dart';
import 'package:evently_test/ui/utils/constants.dart';
import 'package:evently_test/ui/widgets/app_text_field.dart';
import 'package:evently_test/ui/widgets/categories_tab_bar.dart';
import 'package:evently_test/ui/widgets/evently_button.dart';
import 'package:flutter/material.dart';
import 'package:intl/intl.dart';
import '../../utils/app_styles.dart';

class EditEventScreen extends StatefulWidget {
  final EventDm event;

  const EditEventScreen({super.key,required this.event});

  @override
  State<EditEventScreen> createState() => _AddEventScreenState();
}

class _AddEventScreenState extends State<EditEventScreen> {
  CategoryDM selectedCategory=AppConstants.customeCategories[0];
  DateTime selectedDate=DateTime.now();
  TimeOfDay selectedTime=TimeOfDay.now();
  TextEditingController titleController=TextEditingController();
  TextEditingController descriptionController=TextEditingController();
  @override
  void initState() {
    // TODO: implement initState
    super.initState();
    titleController.text=widget.event.title;
    descriptionController.text=widget.event.description;
    // 2. Date & time
    selectedDate = widget.event.dateTime;
    selectedTime = TimeOfDay(
      hour: widget.event.dateTime.hour,
      minute: widget.event.dateTime.minute,
    );

    // 3. Category
    selectedCategory = widget.event.categoryDM;
  }
  @override
  Widget build(BuildContext context) {
    return SafeArea(
      child: Scaffold(
        backgroundColor: AppColors.offWhite,
        appBar: AppBar(
          title:Text("Edit Event",style: AppStyles.black16Medium,),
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
                      AppTextField(hint: '',controller: titleController
                        ,),
                      SizedBox(height: 16,),
                      Text("Description",style: AppStyles.black16Medium,),
                      SizedBox(height: 8,),
                      AppTextField(hint: '',minLines: 4,controller: descriptionController,),
                      SizedBox(height: 16,),
                      buildChooseDateRow(),
                      SizedBox(height: 16,),
                      buildChooseTimeRow(),
                    ],),
                ),
              ),
              buildUpdateEventButton(),
            ],
          ),
        ),
      ),
    );
  }

  buildUpdateEventButton() => EventlyButton(text: "Update Event", onPress: () async {
    var collection=FirebaseFirestore.instance.collection("events");
    var documentRef=collection.doc(widget.event.id);
    selectedDate=DateTime(selectedDate.year,selectedDate.month,selectedDate.day,selectedTime.hour,selectedTime.minute);
    EventDm eventDm=EventDm(
        id: widget.event.id,
        ownerId: widget.event.ownerId,
        categoryDM: selectedCategory, title: titleController.text,
        description: descriptionController.text, dateTime: selectedDate);
    await collection
        .doc(widget.event.id)
        .update(eventDm.toJson());
   // Navigator.pop(context);
    Navigator.push(context, AppRoutes.navigation());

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
        child: Text(selectedTime.format(context),style: AppStyles.blue14Regular.copyWith(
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
        child: Text( DateFormat('MMMM dd, yyyy').format(selectedDate),style: AppStyles.blue14Regular.copyWith(
            decoration: TextDecoration.underline
        ),),
      ),
    ],);
  }
}
