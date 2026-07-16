import 'package:flutter/material.dart';

class KhataPage extends StatelessWidget {
  const KhataPage({super.key});

  @override
  Widget build(BuildContext context) {
    return Center(
      child: Text(
        'Khata Page',
        style: Theme.of(context).textTheme.headlineMedium,
      ),
    );
  }
}