// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'prompter_session_provider.dart';

// **************************************************************************
// RiverpodGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint, type=warning

@ProviderFor(PrompterSession)
final prompterSessionProvider = PrompterSessionProvider._();

final class PrompterSessionProvider
    extends $NotifierProvider<PrompterSession, PrompterState> {
  PrompterSessionProvider._()
    : super(
        from: null,
        argument: null,
        retry: null,
        name: r'prompterSessionProvider',
        isAutoDispose: false,
        dependencies: null,
        $allTransitiveDependencies: null,
      );

  @override
  String debugGetCreateSourceHash() => _$prompterSessionHash();

  @$internal
  @override
  PrompterSession create() => PrompterSession();

  /// {@macro riverpod.override_with_value}
  Override overrideWithValue(PrompterState value) {
    return $ProviderOverride(
      origin: this,
      providerOverride: $SyncValueProvider<PrompterState>(value),
    );
  }
}

String _$prompterSessionHash() => r'bdd044752fdf051b15b5dbcbdd00b8c7cff148bb';

abstract class _$PrompterSession extends $Notifier<PrompterState> {
  PrompterState build();
  @$mustCallSuper
  @override
  WhenComplete runBuild() {
    final ref = this.ref as $Ref<PrompterState, PrompterState>;
    final element =
        ref.element
            as $ClassProviderElement<
              AnyNotifier<PrompterState, PrompterState>,
              PrompterState,
              Object?,
              Object?
            >;
    return element.handleCreate(ref, build);
  }
}
