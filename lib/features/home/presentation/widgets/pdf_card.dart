import 'package:flutter/material.dart';
import 'package:font_awesome_flutter/font_awesome_flutter.dart';
import 'package:go_router/go_router.dart';
import 'package:intl/intl.dart';
import 'package:smart_pdf/domain/entities/pdf_file.dart';

class PdfCard extends StatelessWidget {
  final PdfFile pdf;

  const PdfCard({super.key, required this.pdf});

  @override
  Widget build(BuildContext context) {
    return ListTile(
      contentPadding: const EdgeInsets.symmetric(horizontal: 16, vertical: 4),
      leading: Container(
        width: 50,
        height: 50,
        decoration: BoxDecoration(
          color: Colors.grey.shade100,
          borderRadius: BorderRadius.circular(10),
        ),
        child: Center(
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              Container(
                padding: const EdgeInsets.symmetric(horizontal: 4, vertical: 2),
                decoration: BoxDecoration(
                  color: _getColorForType(pdf.name),
                  borderRadius: BorderRadius.circular(2),
                ),
                child: Text(
                  _getExtension(pdf.name),
                  style: const TextStyle(
                    color: Colors.white,
                    fontSize: 8,
                    fontWeight: FontWeight.bold,
                  ),
                ),
              ),
              const Icon(FontAwesomeIcons.fileLines, color: Colors.grey, size: 16),
            ],
          ),
        ),
      ),
      title: Text(
        pdf.name,
        maxLines: 1,
        overflow: TextOverflow.ellipsis,
        style: const TextStyle(fontWeight: FontWeight.w500, fontSize: 16),
      ),
      subtitle: Text(
        '${DateFormat('MM/dd/yyyy').format(pdf.modifiedDate)} • ${pdf.sizeString}',
        style: TextStyle(color: Colors.grey.shade500, fontSize: 13),
      ),
      trailing: const Icon(Icons.more_vert, color: Colors.grey, size: 20),
      onTap: () {
        context.pushNamed(
          'pdf_viewer',
          extra: {
            'filePath': pdf.path,
            'fileName': pdf.name,
          },
        );
      },
    );
  }

  Color _getColorForType(String fileName) {
    final ext = fileName.split('.').last.toLowerCase();
    switch (ext) {
      case 'pdf': return Colors.red;
      case 'docx':
      case 'doc': return Colors.blue;
      case 'xlsx':
      case 'xls': return Colors.green;
      case 'pptx':
      case 'ppt': return Colors.orange;
      default: return Colors.grey;
    }
  }

  String _getExtension(String fileName) {
    return fileName.split('.').last.toUpperCase();
  }

  void _showOptions(BuildContext context) {
    showModalBottomSheet(
      context: context,
      builder: (context) => Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          ListTile(
            leading: const Icon(Icons.share),
            title: const Text('Share'),
            onTap: () => Navigator.pop(context),
          ),
          ListTile(
            leading: const Icon(Icons.edit),
            title: const Text('Rename'),
            onTap: () => Navigator.pop(context),
          ),
          ListTile(
            leading: const Icon(Icons.favorite_border),
            title: const Text('Add to Favorites'),
            onTap: () => Navigator.pop(context),
          ),
          ListTile(
            leading: const Icon(Icons.delete, color: Colors.red),
            title: const Text('Delete', style: TextStyle(color: Colors.red)),
            onTap: () => Navigator.pop(context),
          ),
        ],
      ),
    );
  }
}
