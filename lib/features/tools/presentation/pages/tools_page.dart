import 'dart:io';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:font_awesome_flutter/font_awesome_flutter.dart';
import 'package:file_picker/file_picker.dart';
import 'package:go_router/go_router.dart';
import 'package:smart_pdf/core/theme/app_theme.dart';
import 'package:smart_pdf/features/tools/domain/services/pdf_service_provider.dart';
import 'package:path/path.dart' as p;

class ToolsPage extends ConsumerStatefulWidget {
  const ToolsPage({super.key});

  @override
  ConsumerState<ToolsPage> createState() => _ToolsPageState();
}

class _ToolsPageState extends ConsumerState<ToolsPage> {
  bool _isLoading = false;

  void _setLoading(bool value) {
    setState(() {
      _isLoading = value;
    });
  }

  Future<void> _handleToolAction(String toolName) async {
    final pdfService = ref.read(pdfServiceProvider);
    
    try {
      switch (toolName) {
        case 'Merge PDF':
          final result = await FilePicker.platform.pickFiles(
            type: FileType.custom,
            allowedExtensions: ['pdf'],
            allowMultiple: true,
          );
          if (result != null && result.paths.length > 1) {
            _setLoading(true);
            final mergedPath = await pdfService.mergePdfs(result.paths.whereType<String>().toList());
            _openPdf(mergedPath);
          }
          break;

        case 'Split PDF':
          final result = await FilePicker.platform.pickFiles(
            type: FileType.custom,
            allowedExtensions: ['pdf'],
          );
          if (result != null && result.files.single.path != null) {
            _setLoading(true);
            final splitPaths = await pdfService.splitPdf(result.files.single.path!);
            _setLoading(false);
            if (mounted) {
              ScaffoldMessenger.of(context).showSnackBar(
                SnackBar(content: Text('Split into ${splitPaths.length} pages. First page opening...')),
              );
              _openPdf(splitPaths.first);
            }
          }
          break;

        case 'Compress PDF':
          final result = await FilePicker.platform.pickFiles(
            type: FileType.custom,
            allowedExtensions: ['pdf'],
          );
          if (result != null && result.files.single.path != null) {
            _setLoading(true);
            final compressedPath = await pdfService.compressPdf(result.files.single.path!);
            _openPdf(compressedPath);
          }
          break;

        case 'Image to PDF':
          final result = await FilePicker.platform.pickFiles(
            type: FileType.image,
            allowMultiple: true,
          );
          if (result != null && result.paths.isNotEmpty) {
            _setLoading(true);
            final pdfPath = await pdfService.imagesToPdf(result.paths.whereType<String>().toList());
            _openPdf(pdfPath);
          }
          break;

        case 'Security':
          _showComingSoon('PDF Encryption/Security');
          break;

        case 'All files':
          context.go('/');
          break;

        default:
          _showComingSoon(toolName);
      }
    } catch (e) {
      _setLoading(false);
      if (mounted) {
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(content: Text('Error: ${e.toString()}'), backgroundColor: Colors.red),
        );
      }
    } finally {
      if (mounted) _setLoading(false);
    }
  }

  void _openPdf(String path) {
    if (!mounted) return;
    context.pushNamed(
      'pdf_viewer',
      extra: {
        'filePath': path,
        'fileName': p.basename(path),
      },
    );
  }

  void _showComingSoon(String tool) {
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        content: Text('$tool feature is coming soon!'),
        behavior: SnackBarBehavior.floating,
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Stack(
      children: [
        Scaffold(
          backgroundColor: Colors.white,
          appBar: AppBar(
            title: Row(
              children: [
                const Text(
                  'All PDF ',
                  style: TextStyle(
                    color: Colors.black87,
                    fontWeight: FontWeight.bold,
                    fontSize: 22,
                  ),
                ),
                const Text(
                  'Reader',
                  style: TextStyle(
                    color: AppTheme.primaryColor,
                    fontWeight: FontWeight.bold,
                    fontSize: 22,
                  ),
                ),
              ],
            ),
            actions: [
              IconButton(
                onPressed: () => _showComingSoon('Premium'),
                icon: const Icon(Icons.workspace_premium, color: Color(0xFFFFD700)),
              ),
              IconButton(
                onPressed: () => _showComingSoon('Search'),
                icon: const Icon(Icons.search, color: Colors.black87),
              ),
              const SizedBox(width: 8),
            ],
            centerTitle: false,
          ),
          body: SingleChildScrollView(
            padding: const EdgeInsets.symmetric(horizontal: 16),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                const SizedBox(height: 16),
                _buildSection('Convert', [
                  _ToolItem(
                    title: 'Image to PDF',
                    icon: Icons.image,
                    iconColor: Colors.redAccent,
                    onTap: () => _handleToolAction('Image to PDF'),
                  ),
                  _ToolItem(
                    title: 'Scan to PDF',
                    icon: Icons.document_scanner_outlined,
                    iconColor: Colors.cyan,
                    onTap: () => _handleToolAction('Scan to PDF'),
                  ),
                  _ToolItem(
                    title: 'ID card',
                    icon: Icons.badge_outlined,
                    iconColor: Colors.orange,
                    onTap: () => _handleToolAction('ID card'),
                  ),
                  _ToolItem(
                    title: 'Word to PDF',
                    icon: FontAwesomeIcons.fileWord,
                    iconColor: Colors.blue,
                    onTap: () => _handleToolAction('Word to PDF'),
                  ),
                  _ToolItem(
                    title: 'PDF to Word',
                    icon: Icons.article_outlined,
                    iconColor: Colors.indigo,
                    onTap: () => _handleToolAction('PDF to Word'),
                  ),
                  _ToolItem(
                    title: 'PDF to Image',
                    icon: Icons.picture_as_pdf_outlined,
                    iconColor: Colors.red,
                    onTap: () => _handleToolAction('PDF to Image'),
                  ),
                  _ToolItem(
                    title: 'PDF to Long Image',
                    icon: Icons.view_day_outlined,
                    iconColor: Colors.orangeAccent,
                    onTap: () => _handleToolAction('PDF to Long Image'),
                  ),
                  _ToolItem(
                    title: 'Image to Text',
                    icon: Icons.text_snippet_outlined,
                    iconColor: Colors.teal,
                    hasAd: true,
                    onTap: () => _handleToolAction('Image to Text'),
                  ),
                ]),
                const SizedBox(height: 24),
                _buildSection('Edit', [
                  _ToolItem(
                    title: 'Edit Text',
                    icon: Icons.text_fields,
                    iconColor: Colors.blue,
                    onTap: () => _handleToolAction('Edit Text'),
                  ),
                  _ToolItem(
                    title: 'Annotate',
                    icon: Icons.edit_note,
                    iconColor: Colors.deepPurple,
                    onTap: () => _handleToolAction('Annotate'),
                  ),
                  _ToolItem(
                    title: 'Sign',
                    icon: Icons.draw_outlined,
                    iconColor: Colors.green,
                    onTap: () => _handleToolAction('Sign'),
                  ),
                  _ToolItem(
                    title: 'Merge PDF',
                    icon: Icons.merge_type,
                    iconColor: Colors.orange,
                    onTap: () => _handleToolAction('Merge PDF'),
                  ),
                  _ToolItem(
                    title: 'Split PDF',
                    icon: Icons.call_split,
                    iconColor: Colors.red,
                    onTap: () => _handleToolAction('Split PDF'),
                  ),
                  _ToolItem(
                    title: 'Compress PDF',
                    icon: Icons.compress,
                    iconColor: Colors.cyan,
                    onTap: () => _handleToolAction('Compress PDF'),
                  ),
                  _ToolItem(
                    title: 'Add Text',
                    icon: Icons.add_box_outlined,
                    iconColor: Colors.blue,
                    onTap: () => _handleToolAction('Add Text'),
                  ),
                  _ToolItem(
                    title: 'Add Watermark',
                    icon: Icons.water_drop_outlined,
                    iconColor: Colors.purple,
                    onTap: () => _handleToolAction('Add Watermark'),
                  ),
                ]),
                const SizedBox(height: 24),
                _buildSection('Manage', [
                  _ToolItem(
                    title: 'All files',
                    icon: Icons.folder,
                    iconColor: Colors.blue,
                    onTap: () => _handleToolAction('All files'),
                  ),
                  _ToolItem(
                    title: 'Add New',
                    icon: Icons.create_new_folder,
                    iconColor: Colors.redAccent,
                    onTap: () => _handleToolAction('Add New'),
                  ),
                  _ToolItem(
                    title: 'Print',
                    icon: Icons.print,
                    iconColor: Colors.orange,
                    onTap: () => _handleToolAction('Print'),
                  ),
                  _ToolItem(
                    title: 'Security',
                    icon: Icons.lock_person_outlined,
                    iconColor: Colors.cyan,
                    onTap: () => _handleToolAction('Security'),
                  ),
                ]),
                const SizedBox(height: 32),
              ],
            ),
          ),
        ),
        if (_isLoading)
          Container(
            color: Colors.black26,
            child: const Center(
              child: CircularProgressIndicator(),
            ),
          ),
      ],
    );
  }

  Widget _buildSection(String title, List<Widget> items) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          title,
          style: const TextStyle(
            fontSize: 18,
            fontWeight: FontWeight.bold,
            color: Colors.black87,
          ),
        ),
        const SizedBox(height: 16),
        GridView.builder(
          shrinkWrap: true,
          physics: const NeverScrollableScrollPhysics(),
          gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
            crossAxisCount: 4,
            childAspectRatio: 0.8,
            crossAxisSpacing: 8,
            mainAxisSpacing: 16,
          ),
          itemCount: items.length,
          itemBuilder: (context, index) => items[index],
        ),
      ],
    );
  }
}

class _ToolItem extends StatelessWidget {
  final String title;
  final IconData icon;
  final Color iconColor;
  final VoidCallback onTap;
  final bool hasAd;

  const _ToolItem({
    required this.title,
    required this.icon,
    required this.iconColor,
    required this.onTap,
    this.hasAd = false,
  });

  @override
  Widget build(BuildContext context) {
    return InkWell(
      onTap: onTap,
      borderRadius: BorderRadius.circular(12),
      child: Column(
        children: [
          Stack(
            children: [
              Container(
                height: 60,
                width: 60,
                decoration: BoxDecoration(
                  color: Colors.grey.shade50,
                  borderRadius: BorderRadius.circular(12),
                  border: Border.all(color: Colors.grey.shade100, width: 1),
                ),
                child: Center(
                  child: Icon(
                    icon,
                    color: iconColor,
                    size: 28,
                  ),
                ),
              ),
              if (hasAd)
                Positioned(
                  top: 4,
                  right: 4,
                  child: Container(
                    padding: const EdgeInsets.symmetric(horizontal: 4, vertical: 2),
                    decoration: BoxDecoration(
                      color: Colors.grey.shade400,
                      borderRadius: BorderRadius.circular(4),
                    ),
                    child: const Text(
                      'AD',
                      style: TextStyle(
                        color: Colors.white,
                        fontSize: 8,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                  ),
                ),
            ],
          ),
          const SizedBox(height: 8),
          Expanded(
            child: Text(
              title,
              textAlign: TextAlign.center,
              maxLines: 2,
              overflow: TextOverflow.ellipsis,
              style: const TextStyle(
                fontSize: 11,
                fontWeight: FontWeight.w500,
                color: Colors.black54,
                height: 1.1,
              ),
            ),
          ),
        ],
      ),
    );
  }
}
