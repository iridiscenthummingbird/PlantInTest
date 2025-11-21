import 'package:flutter/material.dart';
import 'package:injectable/injectable.dart';

import '../models/photo.dart';
import '../repositories/photo_repository.dart';

@singleton
class PhotoService extends ChangeNotifier {
  final PhotoRepository _repository;

  PhotoService(this._repository);

  Future<List<Photo>> getPhotos(int page, int limit) async {
    return await _repository.getPhotos(page, limit);
  }
}
