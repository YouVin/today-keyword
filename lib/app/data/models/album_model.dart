import 'dart:typed_data';

import 'package:photo_manager/photo_manager.dart';

class AlbumModel {
  final Uint8List thumb;
  final String title;
  final int assetCount;
  final AssetPathEntity album;

  AlbumModel({required this.thumb, required this.title, required this.assetCount, required this.album, });
}
