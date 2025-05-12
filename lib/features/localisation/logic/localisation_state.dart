import 'package:freezed_annotation/freezed_annotation.dart';

part 'localisation_state.freezed.dart';

@freezed
class LocalisationState with _$LocalisationState {
  const factory LocalisationState.initial() = _Initial;
  const factory LocalisationState.loading() = _Loading;
  const factory LocalisationState.loaded(String address, List<String> suggestions) = _Loaded;
  const factory LocalisationState.error(String message) = _Error;
}
