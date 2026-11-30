import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:monety/common/app_colors.dart';
import 'package:monety/onboarding/main_screen.dart';

class HomePage extends StatelessWidget {
  const HomePage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.prussianBlue,
      appBar: AppBar(),
      bottomNavigationBar: ClipRRect(
        borderRadius: const BorderRadius.vertical(top: Radius.circular(30)),
        child: BottomNavigationBar(
          backgroundColor: AppColors.inkBlack,
          selectedItemColor: AppColors.charcoalBlue,
          unselectedItemColor: AppColors.white,
          showSelectedLabels: false,
          showUnselectedLabels: false,
          elevation: 3,
          items: const [
            BottomNavigationBarItem(
              icon: Icon(CupertinoIcons.home),
              label: 'Home',
            ),
            BottomNavigationBarItem(
              icon: Icon(CupertinoIcons.graph_square_fill),
              label: 'Stats',
            ),
          ],
        ),
      ),
      floatingActionButtonLocation: FloatingActionButtonLocation.centerDocked,
      floatingActionButton: FloatingActionButton(
        onPressed: () {},
        backgroundColor: AppColors.charcoalBlue,
        shape: const CircleBorder(),
        child: const Icon(
          CupertinoIcons.add,
          color: AppColors.white,
          )
        ),
      body: const MainScreen(),
    );
  }
}
