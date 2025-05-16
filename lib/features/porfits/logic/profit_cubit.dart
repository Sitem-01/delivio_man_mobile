import 'package:delivio_delivery_man/features/porfits/logic/profit_state.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import '../data/repo/profits_repo.dart';

class ProfitCubit extends Cubit<ProfitState> {
  final ProfitsRepo _profitProvider;

  ProfitCubit(this._profitProvider) : super(const ProfitState.initial());

  double totalProfit = 0.0;

  /// Fetches the profits from the repository, calculates the total profit, and emits the appropriate state.
  void fetchProfits() async {
    emit(const ProfitState.loading());

    try {
      final profitItems = await _profitProvider.fetchProfits();

      if (profitItems.isEmpty) {
        emit(const ProfitState.empty());
      } else {
        // Calculate the total profit
        totalProfit = profitItems.fold(0.0, (sum, item) => sum + item.profit);

        emit(ProfitState.success(profitList: profitItems));
      }
    } catch (error) {
      emit(ProfitState.error(error: error.toString()));
    }
  }
  /// Returns the total profit.
  double getTotalProfit() {
    return totalProfit;
  }
}



