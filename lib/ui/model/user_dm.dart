class UserDm {
  static UserDm? currentUser;
  String id;
  String email;
  String name;
  List<String> favoriteEvents;
  UserDm({
    required this.id,
    required this.name,
    required this.email,
     this.favoriteEvents=const[],
});

  Map<String, dynamic> tojson(){
    return {
      "id":id,
      "name":name,
      "email":email,
      "favoriteEvents":favoriteEvents
    };
  }
  static UserDm fromJson(Map<String,dynamic> json){
    return UserDm(id: json["id"], name: json["name"], email: json["email"]);

  }

}