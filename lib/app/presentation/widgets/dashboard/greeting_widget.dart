import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:taskflow_pro/app/providers/user_provider.dart';
import 'package:taskflow_pro/app/utils/helpers.dart';

class GreetingWidget extends StatelessWidget {
  const GreetingWidget({super.key});

  @override
  Widget build(BuildContext context) {
    final user = Provider.of<UserProvider>(context).currentUser;
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          Helpers.getGreeting(),
          style: Theme.of(context).textTheme.headlineSmall,
        ),
        if (user != null)
          Text(
            user.name,
            style: Theme.of(context).textTheme.displaySmall,
          ),
      ],
    );
  }
}
