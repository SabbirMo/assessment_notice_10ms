// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'provider.dart';

// **************************************************************************
// RiverpodGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint, type=warning

@ProviderFor(noticeMockApi)
final noticeMockApiProvider = NoticeMockApiProvider._();

final class NoticeMockApiProvider
    extends $FunctionalProvider<NoticeMockApi, NoticeMockApi, NoticeMockApi>
    with $Provider<NoticeMockApi> {
  NoticeMockApiProvider._()
    : super(
        from: null,
        argument: null,
        retry: null,
        name: r'noticeMockApiProvider',
        isAutoDispose: false,
        dependencies: null,
        $allTransitiveDependencies: null,
      );

  @override
  String debugGetCreateSourceHash() => _$noticeMockApiHash();

  @$internal
  @override
  $ProviderElement<NoticeMockApi> $createElement($ProviderPointer pointer) =>
      $ProviderElement(pointer);

  @override
  NoticeMockApi create(Ref ref) {
    return noticeMockApi(ref);
  }

  /// {@macro riverpod.override_with_value}
  Override overrideWithValue(NoticeMockApi value) {
    return $ProviderOverride(
      origin: this,
      providerOverride: $SyncValueProvider<NoticeMockApi>(value),
    );
  }
}

String _$noticeMockApiHash() => r'6d0c010aefe3b6bf225d7d54c58dc0ee01f5b58f';

@ProviderFor(noticeRepository)
final noticeRepositoryProvider = NoticeRepositoryProvider._();

final class NoticeRepositoryProvider
    extends
        $FunctionalProvider<
          NoticeRepository,
          NoticeRepository,
          NoticeRepository
        >
    with $Provider<NoticeRepository> {
  NoticeRepositoryProvider._()
    : super(
        from: null,
        argument: null,
        retry: null,
        name: r'noticeRepositoryProvider',
        isAutoDispose: false,
        dependencies: null,
        $allTransitiveDependencies: null,
      );

  @override
  String debugGetCreateSourceHash() => _$noticeRepositoryHash();

  @$internal
  @override
  $ProviderElement<NoticeRepository> $createElement($ProviderPointer pointer) =>
      $ProviderElement(pointer);

  @override
  NoticeRepository create(Ref ref) {
    return noticeRepository(ref);
  }

  /// {@macro riverpod.override_with_value}
  Override overrideWithValue(NoticeRepository value) {
    return $ProviderOverride(
      origin: this,
      providerOverride: $SyncValueProvider<NoticeRepository>(value),
    );
  }
}

String _$noticeRepositoryHash() => r'0a74c011ca6fd322ad1ff0748e05ea58913f9095';

@ProviderFor(NoticeFilterState)
final noticeFilterStateProvider = NoticeFilterStateProvider._();

final class NoticeFilterStateProvider
    extends $NotifierProvider<NoticeFilterState, NoticeFilter> {
  NoticeFilterStateProvider._()
    : super(
        from: null,
        argument: null,
        retry: null,
        name: r'noticeFilterStateProvider',
        isAutoDispose: false,
        dependencies: null,
        $allTransitiveDependencies: null,
      );

  @override
  String debugGetCreateSourceHash() => _$noticeFilterStateHash();

  @$internal
  @override
  NoticeFilterState create() => NoticeFilterState();

  /// {@macro riverpod.override_with_value}
  Override overrideWithValue(NoticeFilter value) {
    return $ProviderOverride(
      origin: this,
      providerOverride: $SyncValueProvider<NoticeFilter>(value),
    );
  }
}

String _$noticeFilterStateHash() => r'dd5d41bf6629d09537f61fd0860cef4914e9802f';

abstract class _$NoticeFilterState extends $Notifier<NoticeFilter> {
  NoticeFilter build();
  @$mustCallSuper
  @override
  WhenComplete runBuild() {
    final ref = this.ref as $Ref<NoticeFilter, NoticeFilter>;
    final element =
        ref.element
            as $ClassProviderElement<
              AnyNotifier<NoticeFilter, NoticeFilter>,
              NoticeFilter,
              Object?,
              Object?
            >;
    return element.handleCreate(ref, build);
  }
}

@ProviderFor(NoticeList)
final noticeListProvider = NoticeListProvider._();

final class NoticeListProvider
    extends $AsyncNotifierProvider<NoticeList, List<Notice>> {
  NoticeListProvider._()
    : super(
        from: null,
        argument: null,
        retry: null,
        name: r'noticeListProvider',
        isAutoDispose: false,
        dependencies: null,
        $allTransitiveDependencies: null,
      );

  @override
  String debugGetCreateSourceHash() => _$noticeListHash();

  @$internal
  @override
  NoticeList create() => NoticeList();
}

String _$noticeListHash() => r'76aea38579270b940d13d358cbf2d72d53f886a4';

abstract class _$NoticeList extends $AsyncNotifier<List<Notice>> {
  FutureOr<List<Notice>> build();
  @$mustCallSuper
  @override
  WhenComplete runBuild() {
    final ref = this.ref as $Ref<AsyncValue<List<Notice>>, List<Notice>>;
    final element =
        ref.element
            as $ClassProviderElement<
              AnyNotifier<AsyncValue<List<Notice>>, List<Notice>>,
              AsyncValue<List<Notice>>,
              Object?,
              Object?
            >;
    return element.handleCreate(ref, build);
  }
}

@ProviderFor(filteredNotices)
final filteredNoticesProvider = FilteredNoticesProvider._();

final class FilteredNoticesProvider
    extends
        $FunctionalProvider<
          AsyncValue<List<Notice>>,
          AsyncValue<List<Notice>>,
          AsyncValue<List<Notice>>
        >
    with $Provider<AsyncValue<List<Notice>>> {
  FilteredNoticesProvider._()
    : super(
        from: null,
        argument: null,
        retry: null,
        name: r'filteredNoticesProvider',
        isAutoDispose: true,
        dependencies: null,
        $allTransitiveDependencies: null,
      );

  @override
  String debugGetCreateSourceHash() => _$filteredNoticesHash();

  @$internal
  @override
  $ProviderElement<AsyncValue<List<Notice>>> $createElement(
    $ProviderPointer pointer,
  ) => $ProviderElement(pointer);

  @override
  AsyncValue<List<Notice>> create(Ref ref) {
    return filteredNotices(ref);
  }

  /// {@macro riverpod.override_with_value}
  Override overrideWithValue(AsyncValue<List<Notice>> value) {
    return $ProviderOverride(
      origin: this,
      providerOverride: $SyncValueProvider<AsyncValue<List<Notice>>>(value),
    );
  }
}

String _$filteredNoticesHash() => r'b96e0bb93588c6160b649493b3b4a26b8fd78fef';

@ProviderFor(unreadCount)
final unreadCountProvider = UnreadCountProvider._();

final class UnreadCountProvider extends $FunctionalProvider<int, int, int>
    with $Provider<int> {
  UnreadCountProvider._()
    : super(
        from: null,
        argument: null,
        retry: null,
        name: r'unreadCountProvider',
        isAutoDispose: true,
        dependencies: null,
        $allTransitiveDependencies: null,
      );

  @override
  String debugGetCreateSourceHash() => _$unreadCountHash();

  @$internal
  @override
  $ProviderElement<int> $createElement($ProviderPointer pointer) =>
      $ProviderElement(pointer);

  @override
  int create(Ref ref) {
    return unreadCount(ref);
  }

  /// {@macro riverpod.override_with_value}
  Override overrideWithValue(int value) {
    return $ProviderOverride(
      origin: this,
      providerOverride: $SyncValueProvider<int>(value),
    );
  }
}

String _$unreadCountHash() => r'b3e98fb45108636be2b4913bbd30b6afee98d008';
