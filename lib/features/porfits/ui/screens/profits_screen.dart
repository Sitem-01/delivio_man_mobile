import 'package:delivio_delivery_man/core/theming/colors.dart';
import 'package:delivio_delivery_man/core/theming/styles.dart';
import 'package:delivio_delivery_man/core/widgets/app_main_button.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import '../../../../core/helpers/spacing.dart';
import '../../logic/profit_cubit.dart';
import '../../logic/profit_state.dart';
import '../widgets/profits_card.dart';

class ProfitsScreen extends StatelessWidget {
  const ProfitsScreen({super.key});

  @override
  Widget build(BuildContext context) {
    context.read<ProfitCubit>().fetchProfits();
    return Scaffold(
      backgroundColor: Colors.grey[100],
      body: Column(
        mainAxisAlignment: MainAxisAlignment.start,
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          /// TODO: Replace with the actual custom AppBar widget
          Container(
            height: 150,
            color: ColorsManager.primaryColor,
            child: const Center(
              child: Text(
                'Custom AppBar Placeholder',
                style: TextStyle(color: Colors.white, fontSize: 20),
              ),
            ),
          ),
          /// ends here
          Padding(
            padding: const EdgeInsets.all(16),
            child: Text(
              "Mes gains de livraisons :",
              style: TextStyles.titleLogin,
            ),
          ),
          verticalSpace(10),
          Expanded(
            child: CustomScrollView(
              slivers: [
                BlocBuilder<ProfitCubit, ProfitState>(
                  builder: (context, state) {
                    return state.when(
                      initial: () => const SliverToBoxAdapter(
                        child: Center(child: Text("Aucun gain disponible")),
                      ),
                      loading: () => const SliverToBoxAdapter(
                        child: Center(child: CircularProgressIndicator()),
                      ),
                      success: (profitList) => SliverList(
                        delegate: SliverChildBuilderDelegate(
                              (context, index) {
                            final profit = profitList[index];
                            return ProfitsCard(
                              commandId: profit.orderId.toString(),
                              date: profit.createdAt.toString(),
                              profitAmount: "${profit.profit}€",
                            );
                          },
                          childCount: profitList.length,
                        ),
                      ),
                      empty: () => const SliverToBoxAdapter(
                        child: Center(child: Text("Aucun gain disponible")),
                      ),
                      error: (error) => const SliverToBoxAdapter(
                        child: Center(child: Text("Erreur: ")),
                      ),
                    );
                  },
                ),
              ],
            ),
          ),
         Padding(
            padding: const EdgeInsets.symmetric(vertical: 4, horizontal: 12),
            child: WithdrawButton(
              iconAsset: "assets/images/png/moneybag.png",
              buttonText: "${context.read<ProfitCubit>().getTotalProfit()}€",
              onPressed: () {},
            ),
          ),
          Padding(
            padding: const EdgeInsets.all(12),
            child: AppMainButton(buttonText: "Retirer Maintenant", onPressed: () {}),
          ),
          verticalSpace(10)
        ],
      ),
    );
  }
}