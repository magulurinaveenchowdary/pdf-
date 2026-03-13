import 'package:smart_pdf/domain/repositories/pdf_repository.dart';
import 'package:smart_pdf/domain/entities/pdf_file.dart';
import 'package:device_info_plus/device_info_plus.dart';
import 'package:permission_handler/permission_handler.dart';
import 'dart:io';

class PdfRepositoryImpl implements PdfRepository {
  @override
  Future<List<PdfFile>> getAllPdfs() async {
    List<PdfFile> pdfs = [];
    
    // In a real app, we might use a plugin like `external_path` or `path_provider` 
    // to get common directories, or use `StorageMapper` on Android.
    // For simplicity, we'll scan common public directories.
    
    final directories = [
      Directory('/storage/emulated/0/Download'),
      Directory('/storage/emulated/0/Documents'),
    ];

    for (var dir in directories) {
      if (await dir.exists()) {
        final List<FileSystemEntity> entities = dir.listSync(recursive: true);
        for (var entity in entities) {
          if (entity is File && entity.path.toLowerCase().endsWith('.pdf')) {
            final stat = await entity.stat();
            pdfs.add(PdfFile(
              path: entity.path,
              name: entity.path.split('/').last,
              size: stat.size,
              modifiedDate: stat.modified,
            ));
          }
        }
      }
    }
    
    // Sort by date descending
    pdfs.sort((a, b) => b.modifiedDate.compareTo(a.modifiedDate));
    return pdfs;
  }

  @override
  Future<bool> requestPermissions() async {
    if (Platform.isAndroid) {
      final deviceInfo = DeviceInfoPlugin();
      final androidInfo = await deviceInfo.androidInfo;
      
      if (androidInfo.version.sdkInt >= 33) {
        // Android 13+ new permissions
        // For PDFs, we might need MANAGE_EXTERNAL_STORAGE for broad scanning
        // or just rely on file picker. But if we want to "scan", we need permissions.
        final status = await Permission.manageExternalStorage.request();
        return status.isGranted;
      } else {
        final status = await Permission.storage.request();
        return status.isGranted;
      }
    }
    return true;
  }

  @override
  Future<void> deleteFile(String path) async {
    final file = File(path);
    if (await file.exists()) {
      await file.delete();
    }
  }

  @override
  Future<void> renameFile(String path, String newName) async {
    final file = File(path);
    if (await file.exists()) {
      final lastSeparator = path.lastIndexOf('/');
      final newPath = '${path.substring(0, lastSeparator + 1)}$newName';
      await file.rename(newPath);
    }
  }
}
