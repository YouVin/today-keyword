class CategoryModel {
  CategoryModel({
    required this.id,
    required this.code,
    required this.title,
  });
  late final String id;
  late final String code;
  late final String title;

  CategoryModel.fromJson(Map<String, dynamic> json){
    id = json['_id'];
    code = json['code'];
    title = json['title'];
  }

  Map<String, dynamic> toJson() {
    final data = <String, dynamic>{};
    data['_id'] = id;
    data['code'] = code;
    data['title'] = title;
    return data;
  }
}