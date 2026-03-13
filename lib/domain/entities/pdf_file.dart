import 'dart:io';

class PdfFile {
  final String path;
  final String name;
  final int size;
  final DateTime modifiedDate;
  final bool isFavorite;

  PdfFile({
    required this.path,
    required this.name,
    required this.size,
    required this.modifiedDate,
    this.isFavorite = false,
  });

  String get sizeString {
    if (size < 1024) return '$size B';
    if (size < 1024 * 1024) return '${(size / 1024).toStringAsFixed(1)} KB';
    return '${(size / (1024 * 1024)).toStringAsFixed(1)} MB';
  }

  PdfFile copyWith({bool? isFavorite}) {
    return PdfFile(
      path: path,
      name: name,
      size: size,
      modifiedDate: modifiedDate,
      isFavorite: isFavorite ?? this.isFavorite,
    );
  }
}
