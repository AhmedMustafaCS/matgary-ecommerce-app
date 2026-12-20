import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:material_ui/material_ui.dart';
import 'package:matgary/utils/app_router.dart';
import 'package:matgary/view_models/cart_cubit/cart_cubit.dart';
import 'package:matgary/views/pages/custom_bottom_navbar.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocProvider(
      create: (context) => CartCubit()..getCartItems(),
      child: MaterialApp(
        debugShowCheckedModeBanner: false,
        title: 'Matgary',
        theme: ThemeData(
          colorScheme: ColorScheme.fromSeed(seedColor: Colors.deepPurple),
          useMaterial3: true,
        ),
        home: const CustomBottomNavbar(),
        onGenerateRoute: AppRouter.onGenerateRoute,
      ),
    );
  }
}
