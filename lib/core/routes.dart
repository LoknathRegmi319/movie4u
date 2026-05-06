import 'package:flutter/material.dart';
import '../screens/home_screen.dart';
import '../screens/search_screen.dart';
import '../screens/detail_screen.dart';
import '../screens/watchlist_screen.dart';

class AppRoutes {
  static const String home = '/';
  static const String search = '/search';
  static const String detail = '/detail';
  static const String watchlist = '/watchlist';

  static Map<String, WidgetBuilder> routes = {
    home: (_) => const HomeScreen(),
    search: (_) => const SearchScreen(),
    watchlist: (_) => const WatchlistScreen(),
  };

  // Arguments chaahine screens ko lagi
  static Route<dynamic> onGenerateRoute(RouteSettings settings) {
    if (settings.name == detail) {
      final id = settings.arguments as int;
      return MaterialPageRoute(builder: (_) => DetailScreen(movieId: id));
    }
    return MaterialPageRoute(builder: (_) => const HomeScreen());
  }
}
