import 'package:todaykeyword/app/data/models/user_model.dart';

class CommentModel {
  CommentModel({
    required this.id,
    required this.owner,
    required this.post,
    this.parentComment,
    required this.childComments,
    required this.comment,
    required this.like,
    required this.isDeleted,
    required this.createdAt,
    required this.updatedAt,
  });

  late final String id;
  late final UserModel owner;
  late final String post;
  late final String? parentComment;
  late final List<CommentModel> childComments;
  late final String comment;
  late List<String> like;
  late final bool isDeleted;
  late final String createdAt;
  late final String updatedAt;

  CommentModel.fromJson(Map<String, dynamic> json){
    id = json['_id'];
    owner = UserModel.fromJson(json['owner']);
    post = json['post'];
    parentComment = json['parentComment'];
    childComments = json['childComments'] == null ? [] : List.from(json['childComments']).map((e)=>CommentModel.fromJson(e)).toList();
    comment = json['comment'];
    like = List.castFrom(json['like']);
    isDeleted = json['isDeleted'];
    createdAt = json['createdAt'];
    updatedAt = json['updatedAt'];
  }

  Map<String, dynamic> toJson() {
    final data = <String, dynamic>{};
    data['_id'] = id;
    data['owner'] = owner;
    data['post'] = post;
    data['parentComment'] = parentComment;
    data['childComments'] = childComments.map((e)=>e.toJson()).toList();
    data['comment'] = comment;
    data['like'] = like;
    data['isDeleted'] = isDeleted;
    data['createdAt'] = createdAt;
    data['updatedAt'] = updatedAt;
    return data;
  }
}