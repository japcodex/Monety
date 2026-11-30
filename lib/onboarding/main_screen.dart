import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:monety/common/app_colors.dart';

class MainScreen extends StatelessWidget {
  const MainScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return SafeArea(
      child: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 20.0, vertical: 10),
        child: Column(
          children: [
            Row(
              children: [
                Stack(
                  alignment: Alignment.center,
                  children: [
                    Container(
                      width: 50,
                      height: 50,
                      decoration: BoxDecoration(
                        shape: BoxShape.circle,
                        color: AppColors.charcoalBlue,
                      ),
                    ),
                    Icon(
                      CupertinoIcons.person,
                      color: AppColors.white,
                      ),
                  ],
                ),
                const SizedBox(width: 8,),
                Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      'Bem Vindo!',
                      style: TextStyle(
                        fontFamily: 'Nunito',
                        fontSize: 12.0,
                        fontWeight: FontWeight.w600,
                      ),
                    ),
                    Text(
                      'Matheus Oliveira',
                      style: TextStyle(
                        fontFamily: 'Nunito',
                        fontSize: 18,
                        fontWeight: FontWeight.w800,
                      ),
                    ),
                  ]
                )
              ],
            ),
          ],
        ),
      ),
    );
  }
}
