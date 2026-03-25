import 'package:flutter_bloc/flutter_bloc.dart';

import '../../domain/entities/compatibility_result.dart';
import '../../domain/repositories/compatibility_repository.dart';

part 'compatibility_state.dart';

class CompatibilityCubit extends Cubit<CompatibilityState> {
  CompatibilityCubit(this._repo) : super(const CompatibilityState.initial());

  final CompatibilityRepository _repo;

  Future<void> calculate({
    required DateTime userBirthDate,
    required DateTime otherBirthDate,
  }) async {
    emit(const CompatibilityState.loading());
    try {
      final result = await _repo.getCompatibility(
        userBirthDate: userBirthDate,
        otherBirthDate: otherBirthDate,
      );
      emit(CompatibilityState.loaded(result));
    } catch (e) {
      emit(CompatibilityState.failure(e.toString()));
    }
  }
}
