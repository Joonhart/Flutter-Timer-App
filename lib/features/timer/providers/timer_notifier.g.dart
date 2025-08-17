// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'timer_notifier.dart';

// **************************************************************************
// RiverpodGenerator
// **************************************************************************

String _$timerPresetsHash() => r'2547b4ad5977eb7ebf88bd2282aac3931d3f2ac1';

/// See also [timerPresets].
@ProviderFor(timerPresets)
final timerPresetsProvider = AutoDisposeProvider<Map<String, int>>.internal(
  timerPresets,
  name: r'timerPresetsProvider',
  debugGetCreateSourceHash:
      const bool.fromEnvironment('dart.vm.product') ? null : _$timerPresetsHash,
  dependencies: null,
  allTransitiveDependencies: null,
);

typedef TimerPresetsRef = AutoDisposeProviderRef<Map<String, int>>;
String _$timerNotifierHash() => r'60a6f236034e242bc6fdaaa22075ea8078ee3657';

/// See also [TimerNotifier].
@ProviderFor(TimerNotifier)
final timerNotifierProvider =
    AutoDisposeNotifierProvider<TimerNotifier, TimerState>.internal(
  TimerNotifier.new,
  name: r'timerNotifierProvider',
  debugGetCreateSourceHash: const bool.fromEnvironment('dart.vm.product')
      ? null
      : _$timerNotifierHash,
  dependencies: null,
  allTransitiveDependencies: null,
);

typedef _$TimerNotifier = AutoDisposeNotifier<TimerState>;
// ignore_for_file: type=lint
// ignore_for_file: subtype_of_sealed_class, invalid_use_of_internal_member, invalid_use_of_visible_for_testing_member
