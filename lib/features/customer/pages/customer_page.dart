import 'package:flutter/material.dart';

class CustomerPage extends StatelessWidget {
  const CustomerPage({super.key});

  @override
  Widget build(BuildContext context) {
    return Center(
      child: Text(
        'Customer Page',
        style: Theme.of(context).textTheme.headlineMedium,
      ),
    );
  }
}