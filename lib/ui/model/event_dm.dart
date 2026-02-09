import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:flutter/material.dart';

class EventDm {
  String id;
  String ownerId;
  CategoryDM categoryDM;
  String title;
  String description;
  DateTime dateTime;

  EventDm({
    required this.id,
    required this.ownerId,
    required this.categoryDM,
    required this.title,
    required this.description,
    required this.dateTime,
  });

  static EventDm fromJson(Map<String,dynamic> json){
    Timestamp timeStamp=json["dateTime"];
    return EventDm(
        id:json['id'],
        ownerId: json['ownerId'],
        categoryDM: CategoryDM.fromJson(json["categoryDM"]),
        title: json["title"],
        description: json["description"],
        dateTime: timeStamp.toDate()
    );
  }

  Map<String,dynamic> toJson(){
    return {
      "id":id,
      "ownerId":ownerId,
      "categoryDM":categoryDM.toJson(),
      "title":title,
      "description":description,
      "dateTime":dateTime
    };
  }
}
class CategoryDM{
  String name;
  String imagePath;
  IconData icon;
  CategoryDM({required this.name,required this.imagePath,required this.icon});

 static CategoryDM fromJson(Map<String,dynamic> json){
   int codePoint=json["icon"];
   return CategoryDM(name: json["name"], imagePath: json['imagePath'], icon:IconData(codePoint) );
 }

  toJson(){
    return{
      "name":name,
      "imagePath":imagePath,
      "icon":icon.codePoint,
    };
  }
}