import 'package:flutter/material.dart';
import 'package:image_picker/image_picker.dart';

import '../../../core/injector/injector.dart';
import '../../../models/photo.dart';
import '../../../services/auth_service.dart';
import '../../../services/photo_service.dart';

class MainController extends ChangeNotifier {
  final _authService = injector<AuthService>();
  final _photoService = injector<PhotoService>();

  final ScrollController scrollController = ScrollController();
  final List<Photo> photos = [];

  int _currentPage = 0;
  bool _isLoading = false;
  bool _hasMore = true;
  String? _error;
  final int _limit = 20;

  bool get isLoading => _isLoading;
  bool get hasMore => _hasMore;
  String? get error => _error;

  MainController() {
    scrollController.addListener(_onScroll);
    loadMorePhotos();
  }

  void _onScroll() {
    if (scrollController.position.pixels >=
        scrollController.position.maxScrollExtent - 200) {
      loadMorePhotos();
    }
  }

  Future<void> loadMorePhotos() async {
    if (_isLoading || !_hasMore) return;

    _isLoading = true;
    _error = null;
    notifyListeners();

    try {
      final newPhotos = await _photoService.getPhotos(_currentPage, _limit);

      photos.addAll(newPhotos);
      _currentPage++;
      _hasMore = newPhotos.length == _limit;
      _isLoading = false;
      notifyListeners();
    } catch (e) {
      _error = e.toString();
      _isLoading = false;
      notifyListeners();
    }
  }

  Future<void> refresh() async {
    photos.clear();
    _currentPage = 0;
    _hasMore = true;
    _error = null;
    notifyListeners();
    await loadMorePhotos();
  }

  Future<void> logout() async {
    _authService.logout();
  }

  @override
  void dispose() {
    scrollController.dispose();
    super.dispose();
  }

  Future<void> uploadPhoto() async {
    final imageFile =
        await ImagePicker().pickImage(source: ImageSource.gallery);
    if (imageFile != null) {
      final decodedImage =
          await decodeImageFromList(await imageFile.readAsBytes());
      final height = decodedImage.height;
      final width = decodedImage.width;
      final localPhoto = LocalPhoto(
        id: DateTime.now().millisecondsSinceEpoch.toString(),
        author: 'Local User',
        width: width,
        height: height,
        filePath: imageFile.path,
      );
      photos.insert(0, localPhoto);
      notifyListeners();
    }
  }
}
