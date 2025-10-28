import 'package:todaykeyword/app/data/models/post_model.dart';
import 'package:todaykeyword/app/data/models/user_model.dart';

class NotificationModel {
  NotificationModel({
    required this.id,
    required this.sender,
    required this.receiver,
    required this.message,
    required this.post,
    required this.type,
    required this.read,
    required this.createdAt,
    required this.updateAt,
  });

  late final String id;
  late final UserModel sender;
  late final UserModel receiver;
  late final String message;
  late final PostModel post;
  late final String type;
  late final bool read;
  late final String createdAt;
  late final String updateAt;

  NotificationModel.fromJson(Map<String, dynamic> json){
    id = json['_id'];
    sender = UserModel.fromJson(json['sender']);
    receiver = UserModel.fromJson(json['receiver']);
    message = json['message'];
    post = PostModel.fromJson(json['post']);
    type = convertType(json['type']);
    read = json['read'];
    createdAt = json['createdAt'];
    updateAt = json['updatedAt'];
  }

  Map<String, dynamic> toJson() {
    final data = <String, dynamic>{};
    data['_id'] = id;
    data['sender'] = sender.toJson();
    data['receiver'] = receiver.toJson();
    data['message'] = message;
    data['post'] = post;
    data['type'] = type;
    data['read'] = read;
    data['createdAt'] = createdAt;
    data['updateAt'] = updateAt;
    return data;
  }

  String convertType(String type){
    switch (type) {
      case "review":
        return "리뷰";
      case "comment":
        return "댓글";
    }
    return "";
  }
}
