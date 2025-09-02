import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:go_router_test/enums.dart';

class ProfilePage extends StatefulWidget {
  const ProfilePage({super.key, required this.name});

  final String name;

  @override
  State<ProfilePage> createState() => _ProfilePageState();
}

class _ProfilePageState extends State<ProfilePage> {
  final TextEditingController _name = TextEditingController();

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Material App Bar')),
      body: Center(
        child: Column(
          spacing: 20,
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Text('Hello ${widget.name}'),

            TextField(controller: _name),

            ElevatedButton(
              onPressed: () {
                context.pushNamed(
                  AppRoutes.profileWithParam.name,
                  pathParameters: {"name": _name.text},
                );
              },
              child: Text("Visit profile"),
            ),


            ElevatedButton(
              onPressed: () {
                context.pushNamed(
                  AppRoutes.profileItem.name,
                  extra: _name.text,
                );
              },
              child: Text("Go to profile item"),
            ),

          ],
        ),
      ),
    );
  }
}
