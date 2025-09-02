import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:go_router_test/enums.dart';
import 'package:go_router_test/logger.dart';

class Home extends StatefulWidget {
  const Home({super.key});

  @override
  State<Home> createState() => _HomeState();
}

class _HomeState extends State<Home> {
  final TextEditingController name = TextEditingController();

  late final GoRouterDelegate routerDelegate;
  @override
  void initState() {
    super.initState();
    routerDelegate = GoRouter.of(context).routerDelegate;
    routerDelegate.addListener(routeListener);
  }

  @override
  void dispose() {
    routerDelegate.removeListener(routeListener);
    super.dispose();
  }

  void routeListener() {
    final routeMatchList = GoRouter.of(
      context,
    ).routerDelegate.currentConfiguration;

    final navigationStack = routeMatchList.matches
        .map(
          (el) => el.route is GoRoute ? (el.route as GoRoute).name : 'unnamed',
        )
        .toList();

        // GoRouter.of(context).routerDelegate.currentConfiguration.

    log.i("NAVIGATION STACK: $navigationStack");
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Material App Bar')),
      body: Center(
        child: Column(
          spacing: 20,
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            TextField(),

            ElevatedButton(
              onPressed: () {
                if (name.text.isEmpty) {
                  context.pushNamed(
                    AppRoutes.profile.name,
                    extra: "Sample name from code",
                  );
                } else {
                  context.pushNamed(
                    AppRoutes.profileWithParam.name,
                    pathParameters: {"name": name.text},
                  );
                }
              },
              child: Text('Go to profile'),
            ),
          ],
        ),
      ),
    );
  }
}
