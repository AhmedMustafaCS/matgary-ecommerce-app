import 'package:cached_network_image/cached_network_image.dart';
import 'package:material_ui/material_ui.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:iconsax_flutter/iconsax_flutter.dart';
import 'package:matgary/models/product_item_model.dart';
import 'package:matgary/utils/app_colors.dart';
import 'package:matgary/view_models/cart_cubit/cart_cubit.dart' show CartCubit;
import 'package:matgary/view_models/product_details_cubit/product_details_cubit.dart';
import 'package:matgary/views/widgets/counter_widget.dart';

class ProductDetailsPage extends StatelessWidget {
  final String productId;
  const ProductDetailsPage({super.key, required this.productId});

  @override
  Widget build(BuildContext context) {
    final size = MediaQuery.sizeOf(context);
    final cubit = BlocProvider.of<ProductDetailsCubit>(context);
    return BlocBuilder<ProductDetailsCubit, ProductDetailsState>(
      bloc: cubit,
      buildWhen: (previous, current) => current is ProdcutDetailsLoading || current is ProductDetailsLoaded || current is ProductDetailsError,
      builder: (context, state) {
        if (state is ProdcutDetailsLoading) {
          return const Scaffold(
            body: Center(
              child: CircularProgressIndicator.adaptive(),
            ),
          );
        } else if (state is ProductDetailsError) {
          return Scaffold(
            body: Center(
              child: Text(state.message),
            ),
          );
        } else if (state is ProductDetailsLoaded) {
          final product = state.product;
          return Scaffold(
            extendBodyBehindAppBar: true,
            appBar: AppBar(
              backgroundColor: Colors.transparent,
              elevation: 0,
              centerTitle: true,
              title: const Text('Product Details'),
              actions: [
                IconButton(
                  icon: const Icon(Icons.favorite_border),
                  onPressed: () {},
                )
              ],
            ),
            body: Stack(
              children: [
                Container(
                  height: size.height * 0.52,
                  width: double.infinity,
                  decoration: BoxDecoration(
                    color: AppColors.grey200,
                  ),
                  child: Column(
                    children: [
                      SizedBox(
                        height: size.height * 0.1,
                      ),
                      CachedNetworkImage(
                        imageUrl: product.imgUrl,
                        height: size.height * 0.4,
                      ),
                    ],
                  ),
                ),
                Padding(
                  padding: EdgeInsets.only(top: size.height * 0.47),
                  child: Container(
                    width: double.infinity,
                    decoration: const BoxDecoration(
                      color: AppColors.white,
                      borderRadius: BorderRadius.only(
                        topLeft: Radius.circular(50),
                        topRight: Radius.circular(50),
                      ),
                    ),
                    child: Padding(
                      padding: const EdgeInsets.all(36.0),
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Row(
                            mainAxisAlignment: MainAxisAlignment.spaceBetween,
                            children: [
                              Column(
                                crossAxisAlignment: CrossAxisAlignment.start,
                                children: [
                                  Text(
                                    product.name,
                                    style: Theme.of(context).textTheme.titleLarge!.copyWith(fontWeight: FontWeight.bold),
                                  ),
                                  SizedBox(
                                    height: 6.0,
                                  ),
                                  Row(
                                    children: [
                                      Icon(
                                        Icons.star,
                                        color: AppColors.yellow,
                                        size: 25,
                                      ),
                                      const SizedBox(
                                        width: 5.0,
                                      ),
                                      Text(
                                        '${product.averageRate}',
                                        style: Theme.of(context).textTheme.titleMedium,
                                      ),
                                    ],
                                  ),
                                ],
                              ),
                              BlocBuilder<ProductDetailsCubit, ProductDetailsState>(
                                bloc: cubit,
                                buildWhen: (previous, current) => current is QuantityCounterLoaded || current is ProductDetailsLoaded,
                                builder: (context, counterState) {
                                  final currentValue = (counterState is QuantityCounterLoaded) ? counterState.value : 1;
                                  return CounterWidget(
                                    value: currentValue,
                                    onIncrement: () => cubit.incrementCounter(product.id),
                                    onDecrement: () => cubit.decrementCounter(product.id),
                                  );
                                },
                              ),
                            ],
                          ),
                          const SizedBox(
                            height: 16,
                          ),
                          Text(
                            'Size',
                            style: Theme.of(context).textTheme.titleMedium!.copyWith(fontWeight: FontWeight.bold),
                          ),
                          BlocBuilder<ProductDetailsCubit, ProductDetailsState>(
                            bloc: cubit,
                            buildWhen: (previous, current) => current is SizeSelected || current is ProductDetailsLoaded,
                            builder: (context, state) {
                              return Row(
                                children: ProductSize.values
                                    .map(
                                      (size) => Padding(
                                        padding: const EdgeInsets.only(top: 6.0, right: 8.0),
                                        child: InkWell(
                                          onTap: () => cubit.selectSize(size),
                                          child: DecoratedBox(
                                            decoration: BoxDecoration(
                                              shape: BoxShape.circle,
                                              color: state is SizeSelected && state.size == size ? AppColors.primary : AppColors.grey200,
                                            ),
                                            child: Padding(
                                              padding: const EdgeInsets.all(12.0),
                                              child: Text(size.name, style: Theme.of(context).textTheme.labelMedium!.copyWith(color: state is SizeSelected && state.size == size ? AppColors.white : AppColors.black)),
                                            ),
                                          ),
                                        ),
                                      ),
                                    )
                                    .toList(),
                              );
                            },
                          ),
                          const SizedBox(
                            height: 16,
                          ),
                          Text(
                            'Description',
                            style: Theme.of(context).textTheme.titleMedium!.copyWith(fontWeight: FontWeight.bold),
                          ),
                          const SizedBox(
                            height: 8.0,
                          ),
                          Text(
                            product.description,
                            style: Theme.of(context).textTheme.labelMedium!.copyWith(color: AppColors.black45),
                          ),
                          const Spacer(),
                          Row(
                            mainAxisAlignment: MainAxisAlignment.spaceBetween,
                            children: [
                              Text.rich(
                                TextSpan(
                                  text: '\$',
                                  style: Theme.of(context).textTheme.headlineMedium!.copyWith(fontWeight: FontWeight.bold, color: AppColors.primary),
                                  children: [
                                    TextSpan(
                                      text: product.price.toString(),
                                      style: Theme.of(context).textTheme.headlineMedium!.copyWith(fontWeight: FontWeight.bold),
                                    ),
                                  ],
                                ),
                              ),
                              BlocConsumer<ProductDetailsCubit, ProductDetailsState>(
                                bloc: cubit,
                                listenWhen: (previous, current) => current is ProductAddedToCart,
                                listener: (context, state) {
                                  if (state is ProductAddedToCart) {
                                    context.read<CartCubit>().getCartItems();
                                  }
                                },
                                buildWhen: (previous, current) => current is ProductAddedToCart || current is ProductAddingToCart,
                                builder: (context, state) {
                                  if (state is ProductAddingToCart) {
                                    return ElevatedButton(
                                      onPressed: null,
                                      style: ElevatedButton.styleFrom(
                                        fixedSize: const Size(190, 60),
                                      ),
                                      child: const CircularProgressIndicator.adaptive(),
                                    );
                                  } else if (state is ProductAddedToCart) {
                                    return ElevatedButton(
                                      onPressed: null,
                                      style: ElevatedButton.styleFrom(
                                        fixedSize: const Size(190, 60),
                                      ),
                                      child: const Text('Added To Cart'),
                                    );
                                  }
                                  return ElevatedButton.icon(
                                    onPressed: () {
                                      if (cubit.selectedSize != null) {
                                        cubit.addToCart(product.id);
                                      } else {
                                        ScaffoldMessenger.of(context).showSnackBar(
                                          const SnackBar(
                                            content: Text('Please select size'),
                                          ),
                                        );
                                      }
                                    },
                                    style: ElevatedButton.styleFrom(
                                      backgroundColor: AppColors.primary,
                                      foregroundColor: AppColors.white,
                                      fixedSize: const Size(190, 60),
                                    ),
                                    label: Text(
                                      'Add to Cart',
                                    ),
                                    icon: Icon(Iconsax.shopping_bag_copy, size: 25),
                                  );
                                },
                              )
                            ],
                          ),
                        ],
                      ),
                    ),
                  ),
                ),
              ],
            ),
          );
        } else {
          return const Scaffold(
            body: Center(
              child: Text('Something Went Wrong!'),
            ),
          );
        }
      },
    );
  }
}
