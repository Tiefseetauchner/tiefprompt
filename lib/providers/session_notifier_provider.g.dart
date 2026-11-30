// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'session_notifier_provider.dart';

// **************************************************************************
// RiverpodGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint, type=warning

@ProviderFor(SessionContainer)
final sessionContainerProvider = SessionContainerProvider._();

final class SessionContainerProvider
    extends $NotifierProvider<SessionContainer, SessionNotifier> {
  SessionContainerProvider._()
    : super(
        from: null,
        argument: null,
        retry: null,
        name: r'sessionContainerProvider',
        isAutoDispose: false,
        dependencies: null,
        $allTransitiveDependencies: null,
      );

  @override
  String debugGetCreateSourceHash() => _$sessionContainerHash();

  @$internal
  @override
  SessionContainer create() => SessionContainer();

  /// {@macro riverpod.override_with_value}
  Override overrideWithValue(SessionNotifier value) {
    return $ProviderOverride(
      origin: this,
      providerOverride: $SyncValueProvider<SessionNotifier>(value),
    );
  }
}

String _$sessionContainerHash() => r'31102f4ac2abbb7ec50f80c76d7e08d0704dab9f';

abstract class _$SessionContainer extends $Notifier<SessionNotifier> {
  SessionNotifier build();
  @$mustCallSuper
  @override
  WhenComplete runBuild() {
    final ref = this.ref as $Ref<SessionNotifier, SessionNotifier>;
    final element =
        ref.element
            as $ClassProviderElement<
              AnyNotifier<SessionNotifier, SessionNotifier>,
              SessionNotifier,
              Object?,
              Object?
            >;
    return element.handleCreate(ref, build);
  }
}
