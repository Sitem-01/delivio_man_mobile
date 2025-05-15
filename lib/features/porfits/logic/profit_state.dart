
import 'package:flutter/foundation.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:freezed_annotation/freezed_annotation.dart';
part 'profit_state.freezed.dart';
@freezed
class ProfitState with _$ProfitState {
  const factory ProfitState.initial() = _Initial;
  const factory ProfitState.loading() = _Loading;
  const factory ProfitState.success({required double profit}) = _Success;
  const factory ProfitState.empty() = _Empty;
  const factory ProfitState.error({required String error}) = _Error;
}