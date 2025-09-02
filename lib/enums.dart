import 'package:go_router_test/string_extension.dart';

enum AppRoutes {
  home,
  profile,
  profileWithParam,
  profileItem;

  String get path => name.kebabCase;
}
