// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'post_view_model.dart';

// **************************************************************************
// RiverpodGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint, type=warning

@ProviderFor(AsyncPostsGenNotifier)
final asyncPostsGenProvider = AsyncPostsGenNotifierProvider._();

final class AsyncPostsGenNotifierProvider
    extends $AsyncNotifierProvider<AsyncPostsGenNotifier, List<PostModel>> {
  AsyncPostsGenNotifierProvider._()
    : super(
        from: null,
        argument: null,
        retry: null,
        name: r'asyncPostsGenProvider',
        isAutoDispose: true,
        dependencies: null,
        $allTransitiveDependencies: null,
      );

  @override
  String debugGetCreateSourceHash() => _$asyncPostsGenNotifierHash();

  @$internal
  @override
  AsyncPostsGenNotifier create() => AsyncPostsGenNotifier();
}

String _$asyncPostsGenNotifierHash() =>
    r'2ddb123b174cde053762084112a37c8995fff988';

abstract class _$AsyncPostsGenNotifier extends $AsyncNotifier<List<PostModel>> {
  FutureOr<List<PostModel>> build();
  @$mustCallSuper
  @override
  WhenComplete runBuild() {
    final ref = this.ref as $Ref<AsyncValue<List<PostModel>>, List<PostModel>>;
    final element =
        ref.element
            as $ClassProviderElement<
              AnyNotifier<AsyncValue<List<PostModel>>, List<PostModel>>,
              AsyncValue<List<PostModel>>,
              Object?,
              Object?
            >;
    return element.handleCreate(ref, build);
  }
}
