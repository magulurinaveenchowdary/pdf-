import 'package:smart_pdf/domain/entities/pdf_file.dart';

abstract class PdfRepository {
  Future<List<PdfFile>> getAllPdfs();
  Future<bool> requestPermissions();
  Future<void> deleteFile(String path);
  Future<void> renameFile(String path, String newName);
}
