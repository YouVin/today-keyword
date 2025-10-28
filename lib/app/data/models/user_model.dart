class UserModel {
  UserModel({
    required this.state,
    required this.bookmarkPosts,
    required this.id,
    required this.service,
    required this.email,
    required this.firebaseId,
  });
  late final String state;
  late List<String> bookmarkPosts;
  late final String id;
  late final String service;
  late final String email;
  late final String? avatar;
  late final String firebaseId;
  late final String name;
  late final String univ;
  late final String nickname;

  UserModel.fromJson(Map<String, dynamic> json){
    state = json['state'];
    bookmarkPosts = List.castFrom(json['bookmarkPosts']);
    id = json['_id'];
    service = json['service'];
    email = json['email'];
    avatar = json['avatar'];
    firebaseId = json['firebaseId'];
    name = json['name'];
    nickname = json['nickname'];
    univ = json['univ'];
  }

  Map<String, dynamic> toJson() {
    final data = <String, dynamic>{};
    data['state'] = state;
    data['bookmarkPosts'] = bookmarkPosts;
    data['avatar'] = avatar;
    data['_id'] = id;
    data['service'] = service;
    data['email'] = email;
    data['firebaseId'] = firebaseId;
    return data;
  }
}