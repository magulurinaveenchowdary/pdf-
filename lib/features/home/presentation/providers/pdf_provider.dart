import 'package:riverpod_annotation/riverpod_annotation.dart';
import 'package:smart_pdf/data/repositories/pdf_repository_impl.dart';
import 'package:smart_pdf/domain/entities/pdf_file.dart';
import 'package:smart_pdf/domain/repositories/pdf_repository.dart';

part 'pdf_provider.g.dart';

@riverpod
PdfRepository pdfRepository(PdfRepositoryRef ref) {
  return PdfRepositoryImpl();
}

@riverpod
class PdfList extends _$PdfList {
  @override
  FutureOr<List<PdfFile>> build() async {
    final repo = ref.watch(pdfRepositoryProvider);
    final hasPermission = await repo.requestPermissions();
    if (!hasPermission) {
      return [];
    }
    return repo.getAllPdfs();
  }

  Future<void> refresh() async {
    state = const AsyncValue.loading();
    state = await AsyncValue.guard(() => ref.read(pdfRepositoryProvider).getAllPdfs());
  }
  
  Future<void> deletePdf(String path) async {
    await ref.read(pdfRepositoryProvider).deleteFile(path);
    await refresh();
  }
}

@riverpod
List<PdfFile> recentPdfs(RecentPdfsRef ref) {
  final allPdfs = ref.watch(pdfListProvider).value ?? [];
  // Return top 5 most recent
  return allPdfs.take(5).toList();
}
