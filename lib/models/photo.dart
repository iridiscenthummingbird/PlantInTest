class Photo {
  final String id;
  final String author;
  final int width;
  final int height;

  Photo({
    required this.id,
    required this.author,
    required this.width,
    required this.height,
  });
}

class NetworkPhoto extends Photo {
  final String url;
  final String downloadUrl;

  NetworkPhoto({
    required super.id,
    required super.author,
    required super.width,
    required super.height,
    required this.url,
    required this.downloadUrl,
  });

  factory NetworkPhoto.fromJson(Map<String, dynamic> json) {
    return NetworkPhoto(
      id: json['id'] as String,
      author: json['author'] as String,
      width: json['width'] as int,
      height: json['height'] as int,
      url: json['url'] as String,
      downloadUrl: json['download_url'] as String,
    );
  }
}

class LocalPhoto extends Photo {
  final String filePath;

  LocalPhoto({
    required super.id,
    required super.author,
    required super.width,
    required super.height,
    required this.filePath,
  });
}
