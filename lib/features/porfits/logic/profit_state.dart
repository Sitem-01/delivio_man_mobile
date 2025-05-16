import 'package:freezed_annotation/freezed_annotation.dart';
import '../data/models/profits_response.dart';

part 'profit_state.freezed.dart';

@freezed
class ProfitState with _$ProfitState {
  const factory ProfitState.initial() = _Initial;
  const factory ProfitState.loading() = _Loading;
  const factory ProfitState.empty() = _Empty;
  const factory ProfitState.success({required List<ProfitItem> profitList}) = _Success;
  const factory ProfitState.error({required String error}) = _Error;
}