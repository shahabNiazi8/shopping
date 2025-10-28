import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:firebase_core/firebase_core.dart';
import 'firebase_options.dart';
import 'core/theme.dart';
import 'providers/auth_provider.dart';
import 'providers/product_provider.dart';
import 'providers/cart_provider.dart';
import 'providers/order_provider.dart';
import 'routes/app_router.dart';

void main() async {
  WidgetsFlutterBinding.ensureInitialized();

  await Firebase.initializeApp();
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MultiProvider(
      providers: [
        ChangeNotifierProvider(create: (_) => AuthProvider()),
        ChangeNotifierProvider(create: (_) => ProductProvider()),
        ChangeNotifierProvider(create: (_) => CartProvider()),
        ChangeNotifierProvider(create: (_) => OrderProvider()),
      ],
      child: MaterialApp.router(
        title: 'Shopping App',
        debugShowCheckedModeBanner: false,
        theme: AppTheme.lightTheme,
        routerConfig: AppRouter.router,
      ),
    );
  }
}




// import 'package:firebase_core/firebase_core.dart';
// import 'package:flutter/material.dart';
// import 'package:go_router/go_router.dart';
// import 'package:provider/provider.dart';

// void main() async {
  // WidgetsFlutterBinding.ensureInitialized();
  // await Firebase.initializeApp();

//   runApp(const MyApp());
// }

// class MyApp extends StatelessWidget {
//   const MyApp({super.key});

//   @override
//   Widget build(BuildContext context) {
//     return MultiProvider(
//       providers: [
//         // ChangeNotifierProvider(create: (_) => AuthProvider()),
//         // ChangeNotifierProvider(create: (_) => CartProvider()),
//         // ChangeNotifierProvider(create: (_) => LoadingProvider()),
//         // ChangeNotifierProvider(create: (_) => ProductProvider()),
//       ],
//       child: Consumer<AuthProvider>(
//         builder: (context, authProvider, child) {
//           return MaterialApp.router(
//             title: AppConstants.appName,
//             theme: AppTheme.lightTheme(context),
//             // darkTheme: AppTheme.darkTheme(context),
//             themeMode: ThemeMode.system,
//             routerConfig: _router(authProvider),
//             debugShowCheckedModeBanner: false,
//           );
//         },
//       ),
//     );
//   }

//   // GoRouter _router(AuthProvider authProvider) {
//   //   return GoRouter(
//   //     redirect: (context, state) {
//   //       final isLoggedIn = authProvider.isLoggedIn;
//   //       final isAdmin = authProvider.user?.isAdmin ?? false;
//   //       final goingToAdmin = state.matchedLocation.contains('/admin');

//   //       if (goingToAdmin && !isAdmin) {
//   //         return '/';
//   //       }

//   //       // Redirect to home if already logged in and trying to access auth pages
//   //       if (isLoggedIn &&
//   //           (state.matchedLocation == '/login' ||
//   //               state.matchedLocation == '/register')) {
//   //         return '/';
//   //       }

//   //       return null;
//   //     },
//   //     routes: [
//   //       GoRoute(path: '/', builder: (context, state) => const HomeScreen()),
//   //       GoRoute(
//   //         path: '/login',
//   //         builder: (context, state) => const LoginScreen(),
//   //       ),
//   //       GoRoute(
//   //         path: '/register',
//   //         builder: (context, state) => const RegisterScreen(),
//   //       ),
//   //       GoRoute(
//   //         path: '/product/:id',
//   //         builder: (context, state) {
//   //           final productId = state.pathParameters['id']!;
//   //           return ProductDetailScreen(productId: productId);
//   //         },
//   //       ),
//   //       GoRoute(path: '/cart', builder: (context, state) => const CartScreen()),
//   //       GoRoute(
//   //         path: '/checkout',
//   //         builder: (context, state) => const CheckoutScreen(),
//   //       ),
//   //       GoRoute(
//   //         path: '/profile',
//   //         builder: (context, state) => const ProfileScreen(),
//   //       ),
//   //       GoRoute(
//   //         path: '/admin',
//   //         builder: (context, state) => const AdminPanel(),
//   //       ),
//   //     ],
//   //   );
//   // }
// }
