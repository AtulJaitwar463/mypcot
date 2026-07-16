import 'package:flutter/material.dart';
import 'package:mypcot_app/features/Home/widgets/dashboard_section.dart';
import 'package:mypcot_app/features/Home/widgets/date_section.dart';
import 'package:mypcot_app/features/Home/widgets/header_section.dart';

class MainHomePage extends StatelessWidget {
  const MainHomePage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.grey.shade100,
      body: SingleChildScrollView( 
        child: Column(
          children: const [
            const HeaderSection(),
            const Dashboardsection(),
            const SizedBox(height: 20),
            const DateSection(),
          ],
        ),
      ),
    );
  }
}