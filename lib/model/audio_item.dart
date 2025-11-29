import 'package:equatable/equatable.dart';

class AudioItem extends Equatable
{
  final String? assetPath;
  final String? title;
  final String? artist;
  final String? imagePath;
  final int? id;

  @override
  List<Object?> get props => [assetPath, title, artist, imagePath, id];

  const AudioItem({this.assetPath, this.title, this.artist, this.imagePath, this.id});

  factory AudioItem.fromMap(Map<String, dynamic> map)
  {
    return AudioItem
      (
        id: map['id'],
        assetPath: map['assetPath'],
        title: map['title'],
        artist: map['artist'],
        imagePath: map['imagePath']
    );
  }

  Map<String, dynamic> toMap()
  {
    return
      {
        'id': id,
        'assetPath': assetPath,
        'title': title,
        'artist': artist,
        'imagePath': imagePath
      };
  }

  AudioItem copyWith
      (
      final String? assetPath,
      final String? title,
      final String? artist,
      final String? imagePath,
      final int? id,
      )
  {
    return AudioItem
      (
      id: id ?? this.id,
      assetPath: assetPath ?? this.assetPath,
      title: title ?? this.title,
      artist: artist ?? this.artist,
      imagePath: imagePath ?? this.imagePath,
    );
  }

  @override
  String toString()
  {
    return 'AudioItem{assetPath: $assetPath, title: $title, artist: $artist, imagePath: $imagePath, id: $id}';
  }
}