import 'dart:io';
import 'dart:typed_data';
import 'package:syncfusion_flutter_pdf/pdf.dart';
import 'package:path_provider/path_provider.dart';
import 'package:path/path.dart' as p;

class PdfService {
  Future<String> mergePdfs(List<String> filePaths) async {
    final PdfDocument document = PdfDocument();
    
    for (final path in filePaths) {
      final List<int> bytes = await File(path).readAsBytes();
      final PdfDocument sourceDocument = PdfDocument(inputBytes: bytes);
      
      PdfDocument.merge(document, sourceDocument);
      sourceDocument.dispose();
    }
    
    final List<int> bytes = await document.save();
    document.dispose();
    
    return await _saveFile(bytes, 'merged_pdf.pdf');
  }

  Future<List<String>> splitPdf(String filePath) async {
    final List<int> bytes = await File(filePath).readAsBytes();
    final PdfDocument sourceDocument = PdfDocument(inputBytes: bytes);
    final List<String> outputPaths = [];
    
    for (int i = 0; i < sourceDocument.pages.count; i++) {
      final PdfDocument document = PdfDocument();
      document.pages.add().graphics.drawPdfPage(
        sourceDocument.pages[i],
        const Rect.fromLTWH(0, 0, 0, 0),
      );
      
      final List<int> pageBytes = await document.save();
      document.dispose();
      
      final path = await _saveFile(pageBytes, 'split_page_${i + 1}.pdf');
      outputPaths.add(path);
    }
    
    sourceDocument.dispose();
    return outputPaths;
  }

  Future<String> compressPdf(String filePath) async {
    final List<int> bytes = await File(filePath).readAsBytes();
    final PdfDocument document = PdfDocument(inputBytes: bytes);
    
    // Syncfusion PDF compression
    document.compressionLevel = PdfCompressionLevel.best;
    
    final List<int> compressedBytes = await document.save();
    document.dispose();
    
    return await _saveFile(compressedBytes, 'compressed_pdf.pdf');
  }

  Future<String> imagesToPdf(List<String> imagePaths) async {
    final PdfDocument document = PdfDocument();
    
    for (final path in imagePaths) {
      final List<int> bytes = await File(path).readAsBytes();
      final PdfBitmap image = PdfBitmap(bytes);
      
      final PdfPage page = document.pages.add();
      page.graphics.drawImage(
        image,
        Rect.fromLTWH(0, 0, page.getClientSize().width, page.getClientSize().height),
      );
    }
    
    final List<int> bytes = await document.save();
    document.dispose();
    
    return await _saveFile(bytes, 'images_to_pdf.pdf');
  }

  Future<String> _saveFile(List<int> bytes, String fileName) async {
    final directory = await getApplicationDocumentsDirectory();
    final timestamp = DateTime.now().millisecondsSinceEpoch;
    final path = p.join(directory.path, '${timestamp}_$fileName');
    final file = File(path);
    await file.writeAsBytes(bytes);
    return path;
  }
}
