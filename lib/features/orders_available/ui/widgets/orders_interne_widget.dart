import 'package:delivio_delivery_man/core/helpers/extensions.dart';
import 'package:delivio_delivery_man/core/routing/routes.dart';
import 'package:delivio_delivery_man/core/widgets/app_restaurant_card.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

import '../../../../core/helpers/spacing.dart';
import '../../../../core/theming/styles.dart';
import '../../logic/orders_cubit.dart';
import '../../logic/orders_state.dart';
import 'orders_shimmer.dart';

class OrdersInterneWidget extends StatefulWidget {
  const OrdersInterneWidget({ Key? key }) : super(key: key);

  @override
  _OrdersInterneWidgetState createState() => _OrdersInterneWidgetState();
}

class _OrdersInterneWidgetState extends State<OrdersInterneWidget> {


 @override
  void initState() {
    super.initState();
    context.read<OrdersCubit>().getAvailableOrders();
  }

  Future<void> _refreshOrders() async {
    await context.read<OrdersCubit>().getAvailableOrders();
  }

  @override
   Widget build(BuildContext context) {
    return RefreshIndicator(
      onRefresh: _refreshOrders,
      child: SingleChildScrollView(
        physics: const AlwaysScrollableScrollPhysics(),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            verticalSpace(30),
            BlocBuilder<OrdersCubit, OrdersState>(
              builder: (context, state) {
                return state.when(
                  initial: () => const SizedBox.shrink(),
                  loading: () => Column(
                    children: List.generate(
                      5,
                      (index) => Padding(
                        padding: EdgeInsets.only(bottom: 15.h),
                        child: const RestaurantCardShimmer(),
                      ),
                    ),
                  ),
                  error: (message) => Center(
                    child: Padding(
                      padding: const EdgeInsets.all(20.0),
                      child: Column(
                        mainAxisSize: MainAxisSize.min,
                        children: [
                          Text(
                            "Erreur de connexion",
                            style: TextStyles.specialiteRestaurant.copyWith(
                              fontWeight: FontWeight.bold,
                              fontSize: 16,
                            ),
                          ),
                          const SizedBox(height: 8),
                          Text(
                            "Impossible de récupérer les commandes disponibles",
                            textAlign: TextAlign.center,
                            style: TextStyles.specialiteRestaurant,
                          ),
                          const SizedBox(height: 16),
                          ElevatedButton(
                            onPressed: _refreshOrders,
                            child: const Text("Réessayer"),
                          ),
                        ],
                      ),
                    ),
                  ),
                  empty: () => Center(
                    child: Padding(
                      padding: const EdgeInsets.all(20.0),
                      child: Text(
                        "Aucune commande disponible pour le moment",
                        style: TextStyles.specialiteRestaurant,
                      ),
                    ),
                  ),
                  success: (ordersResponse) {
                    return ListView.separated(
                      shrinkWrap: true,
                      physics: const NeverScrollableScrollPhysics(),
                      itemCount: ordersResponse.data.length,
                      separatorBuilder: (_, __) => verticalSpace(15.h),
                      itemBuilder: (context, index) {
                        final order = ordersResponse.data[index];
                        final restaurant = order.restaurant;

                        return RestaurantCard(
                          interne: true,
                          imageUrl: restaurant.restaurantLogo ?? '',
                          name:
                              restaurant.restaurantName ?? 'Nom non disponible',
                          address: order.address,
                          deliveryTime:
                              '${restaurant.approximateDeliveryTime ?? 0} min',
                          price: context
                              .read<OrdersCubit>()
                              .formatTime(order.createdAt),
                          onPressed: () {
                            print("Order ID: ${order.createdAt}");
                           context.pushNamed(Routes.orderDetailsScreen) ;
                          },
                        );
                      },
                    );
                  },
                );
              },
            ),
          ],
        ),
      ),
    );
  }
}