import 'dart:async';
import 'package:firebase_auth/firebase_auth.dart' as fb;
import 'package:flutter/material.dart';
import 'package:flutter_localizations/flutter_localizations.dart';
import 'package:provider/provider.dart';


import 'core/theme/app_theme.dart';
import 'presentation/providers/cart_provider.dart';
import 'presentation/providers/favorites_provider.dart';
import 'presentation/providers/user_provider.dart';
import 'presentation/providers/auth_provider.dart';
import 'presentation/providers/product_provider.dart';
import 'presentation/providers/role_provider.dart';
import 'presentation/providers/address_provider.dart';
import 'presentation/providers/order_provider.dart';
import 'presentation/providers/chat_provider.dart';
import 'presentation/providers/flash_sale_provider.dart';
import 'presentation/providers/coupon_provider.dart';
import 'presentation/providers/category_provider.dart';
import 'presentation/providers/banner_provider.dart';

import 'presentation/screens/home/home_page.dart';
import 'presentation/screens/cart/cart_screen.dart';
import 'presentation/screens/filter/filter_screen.dart';
import 'presentation/screens/details/details_screen.dart';
import 'presentation/screens/category/category_page.dart';
import 'presentation/screens/profile/profile_screen.dart';
import 'presentation/screens/checkout/checkout_screen.dart';
import 'presentation/screens/auth/signin_screen.dart';
import 'presentation/screens/auth/register_screen.dart';
import 'presentation/screens/favorites/favorites_screen.dart';
import 'presentation/screens/admin/admin_dashboard.dart';
import 'presentation/screens/admin/tabs/flash_sale_tab.dart';
import 'presentation/screens/admin/tabs/products_tab.dart';
import 'presentation/screens/admin/coupons_screen.dart';
import 'presentation/screens/admin/banners_management_screen.dart';
import 'presentation/screens/coupons/user_coupons_screen.dart';
import 'presentation/screens/address/address_list_screen.dart';
import 'presentation/screens/orders/order_history_screen.dart';
import 'presentation/screens/chat/user_chat_screen.dart';
import 'presentation/screens/chat/admin_chat_list_screen.dart';


import 'data/models/product.dart';

class App extends StatelessWidget {
  const App({super.key});

  @override
  Widget build(BuildContext context) {
    return MultiProvider(
      providers: [
        ChangeNotifierProvider(create: (_) => ProductProvider()),
        ChangeNotifierProvider(create: (_) => CartProvider()),
        ChangeNotifierProvider(create: (_) => FavoritesProvider()),
        ChangeNotifierProvider(create: (_) => UserProvider()),
        ChangeNotifierProvider(create: (_) => AuthProvider()),
        ChangeNotifierProvider(create: (_) => RoleProvider()),
        ChangeNotifierProvider(create: (_) => AddressProvider()),
        ChangeNotifierProvider(create: (_) => OrderProvider()),
        ChangeNotifierProvider(create: (_) => ChatProvider()),
        ChangeNotifierProvider(create: (_) => FlashSaleProvider()),
        ChangeNotifierProvider(create: (_) => CouponProvider()),
        ChangeNotifierProvider(create: (_) => CategoryProvider()),
        ChangeNotifierProvider(create: (_) => BannerProvider()),
      ],
      child: MaterialApp(
        debugShowCheckedModeBanner: false,
        theme: buildAppTheme(),
        // Hỗ trợ nhập tiếng Việt
        locale: const Locale('vi', 'VN'),
        supportedLocales: const [
          Locale('vi', 'VN'),
          Locale('en', 'US'),
        ],
        localizationsDelegates: const [
          GlobalMaterialLocalizations.delegate,
          GlobalWidgetsLocalizations.delegate,
          GlobalCupertinoLocalizations.delegate,
        ],
        home: const AuthGate(),
        routes: {
          '/cart': (_) => const CartScreen(),
          '/profile': (_) => const ProfileScreen(),
          '/favorites': (_) => const FavoritesScreen(),
          '/orders': (_) => const OrderHistoryScreen(),
          '/filter': (_) => const FilterScreen(),
          '/checkout': (ctx) {
            final args = ModalRoute.of(ctx)!.settings.arguments;
            if (args is Map<String, dynamic> && args.containsKey('selectedItems')) {
              return CheckoutScreen(selectedItems: args['selectedItems']);
            }
            return const CheckoutScreen();
          },
          '/admin': (_) => const AdminDashboard(),
          '/admin/flash-sale': (_) => Scaffold(
            appBar: AppBar(
              title: const Text('Flash Sale'),
              backgroundColor: const Color(0xFFDB5D00),
            ),
            body: const FlashSaleTab(),
          ),
          '/admin/products': (_) => Scaffold(
            appBar: AppBar(
              title: const Text('Quản lý sản phẩm'),
              backgroundColor: const Color(0xFFDB5D00),
            ),
            body: const ProductsTab(),
          ),
          '/admin/coupons': (_) => const CouponsScreen(),
          '/admin/banners': (_) => const BannersManagementScreen(),
          '/coupons': (_) => const UserCouponsScreen(),
        
          '/addresses': (_) => const AddressListScreen(isSelectMode: false),
          '/chat': (_) => const UserChatScreen(),
          '/admin/chat': (_) => const AdminChatListScreen(),
          '/category': (ctx) {
            final args = ModalRoute.of(ctx)!.settings.arguments;
            final cat = args is FilterResult ? args.category : null;
            if (cat != null) {
              return CategoryPage(categoryFilter: cat);
            }
            return const HomePage();
          },
          '/home-ao': (_) => const HomePage(),
          '/home-quan': (_) => const HomePage(),
        },
        onGenerateRoute: (settings) {
              if (settings.name == '/login') {
                return MaterialPageRoute(builder: (_) => const SignInScreen());
          }
          if (settings.name == '/register') {
            return MaterialPageRoute(builder: (_) => const RegisterScreen());
          }
          if (settings.name == '/details') {
            final args = settings.arguments;
            if (args is Product) {
              return MaterialPageRoute(
                builder: (_) => DetailsScreen(product: args),
                settings: settings,
              );
            }
            return MaterialPageRoute(builder: (_) => const HomePage());
          }
          return null;
        },
      ),
    );
  }
}

class AuthGate extends StatefulWidget {
  const AuthGate({super.key});

  @override
  State<AuthGate> createState() => _AuthGateState();
}

class _AuthGateState extends State<AuthGate> {
  StreamSubscription? _sub;
  bool _loadingUserData = false;
  AuthProvider? _authProvider;

  @override
  void initState() {
    super.initState();
    // Check current user immediately on init
    WidgetsBinding.instance.addPostFrameCallback((_) {
      _authProvider = context.read<AuthProvider>();
      _authProvider!.addListener(_onAuthProviderChanged);
      _sub = _authProvider!.authStateChanges().listen(_onAuthChanged);
      // Trigger check for current user immediately
      final currentUser = _authProvider!.user;
      if (currentUser != null) {
        debugPrint('[AuthGate] initState: found existing user=${currentUser.uid}');
        _onAuthChanged(currentUser);
      }
    });
  }

  void _onAuthProviderChanged() {
    debugPrint('[AuthGate] AuthProvider notified change, user=${_authProvider?.user?.uid}');
    if (mounted) setState(() {});
  }

  Future<void> _onAuthChanged(fb.User? user) async {
    final cart = context.read<CartProvider>();
    final fav = context.read<FavoritesProvider>();
    final userProv = context.read<UserProvider>();
    final roleProv = context.read<RoleProvider>();

    if (user == null) {
      debugPrint('[AuthGate] user signed out');
      // user logged out -> clear local user-scoped data
      cart.clear();
      fav.clear();
      // stop listeners
      cart.stopListening();
      fav.stopListening();
      userProv.signOut();
      roleProv.clearRole(); // 🔥 Clear role
      // ensure UI updates
      if (mounted) setState(() {});
    } else {
      debugPrint('[AuthGate] user signed in uid=${user.uid}, name=${user.displayName}');
      // Local cache deprecated - load directly from Firestore via real-time listeners

      // update profile quickly
      userProv.updateProfile(name: user.displayName, email: user.email, phone: null);

      // 🔥 Load role
      await roleProv.loadCurrentUserRole();
      roleProv.listenToRoleChanges(); // Listen for role changes

      // start realtime listeners immediately so remote changes arrive asap
      cart.startListeningForUser(user.uid);
      fav.startListeningForUser(user.uid);

      // perform remote loads asynchronously (do not block showing Home)
      unawaited(_loadRemoteUserData(user.uid, cart, fav));
    }
  }

  // load remote data but don't block UI; still show debug loading state while fetching
  Future<void> _loadRemoteUserData(String uid, CartProvider cart, FavoritesProvider fav) async {
    if (mounted) setState(() => _loadingUserData = true);
    try {
      // ✅ FIX: Get Firestore products to pass to cart
      final productProvider = context.read<ProductProvider>();
      final firestoreProducts = productProvider.products;
      
      await Future.wait([
        cart.loadForUser(uid, firestoreProducts),
        fav.loadForUser(uid),
      ]);
      debugPrint('[AuthGate] remote user data loaded for uid=$uid');
    } catch (e) {
      debugPrint('[AuthGate] failed remote load: $e');
    } finally {
      if (mounted) setState(() => _loadingUserData = false);
    }
  }

  @override
  void dispose() {
    _authProvider?.removeListener(_onAuthProviderChanged);
    _sub?.cancel();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final auth = context.watch<AuthProvider>();
    final user = auth.user;
    final roleProvider = context.watch<RoleProvider>();
    
    debugPrint('[AuthGate] build called: user=${user?.uid}, loading=$_loadingUserData, role=${roleProvider.currentRole}');

    // Show splash while checking initial auth state
    if (user == null) {
      return const SignInScreen();
    }

    // User is logged in - check if still loading role or remote data
    if (_loadingUserData || roleProvider.isLoading) {
      return const Scaffold(
        body: Center(child: CircularProgressIndicator()),
      );
    }
    
    // 🔥 Route based on role
    if (roleProvider.isAdmin) {
      debugPrint('[AuthGate] Admin detected → AdminDashboard');
      return const AdminDashboard();
    } else {
      debugPrint('[AuthGate] Regular user → HomePage');
      return const HomePage();
    }
  }
}
