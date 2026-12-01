import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:matgary/models/add_to_cart_model.dart';

part 'cart_state.dart';

class CartCubit extends Cubit<CartState> {
  CartCubit() : super(CartInitial());
  void getCartItems() {
    emit(CartLoading());
    emit(CartLoaded(cartItems: dummyCart));
  }

  void incrementCounter(String cartItemId) {
    final index = dummyCart.indexWhere((item) => item.id == cartItemId);
    if (index == -1) return;
    final updatedItem = dummyCart[index].copyWith(quantity: dummyCart[index].quantity + 1);
    dummyCart[index] = updatedItem;
    emit(
      QuantityCounterLoaded(value: updatedItem.quantity, cartItemId: cartItemId),
    );
  }

  void decrementCounter(String cartItemId) {
    final index = dummyCart.indexWhere((item) => item.id == cartItemId);
    if (index == -1) return;
    if (dummyCart[index].quantity <= 1) return;
    final updatedItem = dummyCart[index].copyWith(quantity: dummyCart[index].quantity - 1);
    dummyCart[index] = updatedItem;
    emit(
      QuantityCounterLoaded(value: updatedItem.quantity, cartItemId: cartItemId),
    );
  }
}
