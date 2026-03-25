part of 'compatibility_cubit.dart';

class CompatibilityState {
  const CompatibilityState.initial() : this._(status: CompatibilityStatus.initial, result: null);
  const CompatibilityState.loading() : this._(status: CompatibilityStatus.loading, result: null);
  const CompatibilityState.loaded(CompatibilityResult r) : this._(status: CompatibilityStatus.loaded, result: r);
  const CompatibilityState.failure(String msg) : this._(status: CompatibilityStatus.failure, errorMessage: msg, result: null);

  const CompatibilityState._({
    required this.status,
    this.result,
    this.errorMessage,
  });

  final CompatibilityStatus status;
  final CompatibilityResult? result;
  final String? errorMessage;
}

enum CompatibilityStatus { initial, loading, loaded, failure }
