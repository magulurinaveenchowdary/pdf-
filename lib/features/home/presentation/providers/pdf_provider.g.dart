// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'pdf_provider.dart';

// **************************************************************************
// RiverpodGenerator
// **************************************************************************

String _$pdfRepositoryHash() => r'48509dedb61ebb067cfa4dadab53b920c97d6cab';

/// See also [pdfRepository].
@ProviderFor(pdfRepository)
final pdfRepositoryProvider = AutoDisposeProvider<PdfRepository>.internal(
  pdfRepository,
  name: r'pdfRepositoryProvider',
  debugGetCreateSourceHash: const bool.fromEnvironment('dart.vm.product')
      ? null
      : _$pdfRepositoryHash,
  dependencies: null,
  allTransitiveDependencies: null,
);

typedef PdfRepositoryRef = AutoDisposeProviderRef<PdfRepository>;
String _$recentPdfsHash() => r'ff42bb6bf1c15534dda539f8c1a38dd00c8a3095';

/// See also [recentPdfs].
@ProviderFor(recentPdfs)
final recentPdfsProvider = AutoDisposeProvider<List<PdfFile>>.internal(
  recentPdfs,
  name: r'recentPdfsProvider',
  debugGetCreateSourceHash:
      const bool.fromEnvironment('dart.vm.product') ? null : _$recentPdfsHash,
  dependencies: null,
  allTransitiveDependencies: null,
);

typedef RecentPdfsRef = AutoDisposeProviderRef<List<PdfFile>>;
String _$pdfListHash() => r'01c96ad9f44e9610a671d98d685b977dc03513fd';

/// See also [PdfList].
@ProviderFor(PdfList)
final pdfListProvider =
    AutoDisposeAsyncNotifierProvider<PdfList, List<PdfFile>>.internal(
  PdfList.new,
  name: r'pdfListProvider',
  debugGetCreateSourceHash:
      const bool.fromEnvironment('dart.vm.product') ? null : _$pdfListHash,
  dependencies: null,
  allTransitiveDependencies: null,
);

typedef _$PdfList = AutoDisposeAsyncNotifier<List<PdfFile>>;
// ignore_for_file: type=lint
// ignore_for_file: subtype_of_sealed_class, invalid_use_of_internal_member, invalid_use_of_visible_for_testing_member
