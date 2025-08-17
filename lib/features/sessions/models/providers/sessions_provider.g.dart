// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'sessions_provider.dart';

// **************************************************************************
// RiverpodGenerator
// **************************************************************************

String _$localStorageServiceHash() =>
    r'51555f9e6933533fbd16cddff4894a193e46570f';

/// See also [localStorageService].
@ProviderFor(localStorageService)
final localStorageServiceProvider =
    AutoDisposeProvider<LocalStorageService>.internal(
  localStorageService,
  name: r'localStorageServiceProvider',
  debugGetCreateSourceHash: const bool.fromEnvironment('dart.vm.product')
      ? null
      : _$localStorageServiceHash,
  dependencies: null,
  allTransitiveDependencies: null,
);

typedef LocalStorageServiceRef = AutoDisposeProviderRef<LocalStorageService>;
String _$todaySessionsHash() => r'27a6c04fa91f0291e9027cfdd5f98f9892fb28a2';

/// See also [todaySessions].
@ProviderFor(todaySessions)
final todaySessionsProvider = AutoDisposeFutureProvider<List<Session>>.internal(
  todaySessions,
  name: r'todaySessionsProvider',
  debugGetCreateSourceHash: const bool.fromEnvironment('dart.vm.product')
      ? null
      : _$todaySessionsHash,
  dependencies: null,
  allTransitiveDependencies: null,
);

typedef TodaySessionsRef = AutoDisposeFutureProviderRef<List<Session>>;
String _$completedSessionsHash() => r'fec402c86ee552a66f2fce7136d6fc3b0b48107c';

/// See also [completedSessions].
@ProviderFor(completedSessions)
final completedSessionsProvider =
    AutoDisposeFutureProvider<List<Session>>.internal(
  completedSessions,
  name: r'completedSessionsProvider',
  debugGetCreateSourceHash: const bool.fromEnvironment('dart.vm.product')
      ? null
      : _$completedSessionsHash,
  dependencies: null,
  allTransitiveDependencies: null,
);

typedef CompletedSessionsRef = AutoDisposeFutureProviderRef<List<Session>>;
String _$sessionsByCategoryHash() =>
    r'911a245f73cda8fabe03dfc5a4ac7a50a477664f';

/// See also [sessionsByCategory].
@ProviderFor(sessionsByCategory)
final sessionsByCategoryProvider =
    AutoDisposeFutureProvider<Map<String, int>>.internal(
  sessionsByCategory,
  name: r'sessionsByCategoryProvider',
  debugGetCreateSourceHash: const bool.fromEnvironment('dart.vm.product')
      ? null
      : _$sessionsByCategoryHash,
  dependencies: null,
  allTransitiveDependencies: null,
);

typedef SessionsByCategoryRef = AutoDisposeFutureProviderRef<Map<String, int>>;
String _$todayTotalDurationHash() =>
    r'a3a6dfd8cbe2bbce0602f97cd8795024024e82bd';

/// See also [todayTotalDuration].
@ProviderFor(todayTotalDuration)
final todayTotalDurationProvider = AutoDisposeFutureProvider<int>.internal(
  todayTotalDuration,
  name: r'todayTotalDurationProvider',
  debugGetCreateSourceHash: const bool.fromEnvironment('dart.vm.product')
      ? null
      : _$todayTotalDurationHash,
  dependencies: null,
  allTransitiveDependencies: null,
);

typedef TodayTotalDurationRef = AutoDisposeFutureProviderRef<int>;
String _$sessionsHash() => r'dd1a6497b0981cf025e39e21b88145f1b2eb2b9d';

/// See also [Sessions].
@ProviderFor(Sessions)
final sessionsProvider =
    AutoDisposeAsyncNotifierProvider<Sessions, List<Session>>.internal(
  Sessions.new,
  name: r'sessionsProvider',
  debugGetCreateSourceHash:
      const bool.fromEnvironment('dart.vm.product') ? null : _$sessionsHash,
  dependencies: null,
  allTransitiveDependencies: null,
);

typedef _$Sessions = AutoDisposeAsyncNotifier<List<Session>>;
// ignore_for_file: type=lint
// ignore_for_file: subtype_of_sealed_class, invalid_use_of_internal_member, invalid_use_of_visible_for_testing_member
