import 'dart:io';
import 'package:flutter/material.dart';
import 'package:syncfusion_flutter_pdfviewer/pdfviewer.dart';
import 'package:font_awesome_flutter/font_awesome_flutter.dart';

class PdfViewerPage extends StatefulWidget {
  final String filePath;
  final String fileName;

  const PdfViewerPage({
    super.key,
    required this.filePath,
    required this.fileName,
  });

  @override
  State<PdfViewerPage> createState() => _PdfViewerPageState();
}

class _PdfViewerPageState extends State<PdfViewerPage> {
  final PdfViewerController _pdfViewerController = PdfViewerController();
  final GlobalKey<SfPdfViewerState> _pdfViewerKey = GlobalKey();
  
  bool _isSearchVisible = false;
  PdfTextSearchResult _searchResult = PdfTextSearchResult();

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: _isSearchVisible 
          ? TextField(
              autofocus: true,
              decoration: const InputDecoration(
                hintText: 'Search text...',
                border: InputBorder.none,
              ),
              onSubmitted: (value) async {
                _searchResult = await _pdfViewerController.searchText(value);
                setState(() {});
              },
            )
          : Text(widget.fileName),
        actions: [
          if (_isSearchVisible) ...[
            IconButton(
              icon: const Icon(Icons.keyboard_arrow_up),
              onPressed: () => _searchResult.previousInstance(),
            ),
            IconButton(
              icon: const Icon(Icons.keyboard_arrow_down),
              onPressed: () => _searchResult.nextInstance(),
            ),
            IconButton(
              icon: const Icon(Icons.close),
              onPressed: () {
                setState(() {
                  _isSearchVisible = false;
                  _searchResult.clear();
                });
              },
            ),
          ] else ...[
            IconButton(
              icon: const Icon(FontAwesomeIcons.magnifyingGlass, size: 18),
              onPressed: () => setState(() => _isSearchVisible = true),
            ),
            IconButton(
              icon: const Icon(FontAwesomeIcons.bookmark, size: 18),
              onPressed: () => _pdfViewerKey.currentState?.openBookmarkView(),
            ),
          ]
        ],
      ),
      body: SfPdfViewer.file(
        File(widget.filePath),
        key: _pdfViewerKey,
        controller: _pdfViewerController,
        enableDoubleTapZooming: true,
        enableTextSelection: true,
        onTextSelectionChanged: (PdfTextSelectionChangedDetails details) {
          if (details.selectedText != null) {
            _showSelectionToolbar(context, details);
          }
        },
      ),
      bottomNavigationBar: BottomAppBar(
        child: Row(
          mainAxisAlignment: MainAxisAlignment.spaceAround,
          children: [
            IconButton(
              icon: const Icon(Icons.highlight),
              onPressed: () {},
              tooltip: 'Highlight',
            ),
            IconButton(
              icon: const Icon(Icons.draw),
              onPressed: () {},
              tooltip: 'Draw',
            ),
            IconButton(
              icon: const Icon(Icons.text_fields),
              onPressed: () {},
              tooltip: 'Text Note',
            ),
            IconButton(
              icon: const Icon(Icons.save),
              onPressed: () {},
              tooltip: 'Save',
            ),
          ],
        ),
      ),
    );
  }

  void _showSelectionToolbar(BuildContext context, PdfTextSelectionChangedDetails details) {
    // Implement custom toolbar for highlights/notes if needed
  }
}
