import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:monety/common/app_colors.dart';

class MainScreen extends StatelessWidget {
  const MainScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Container(
      color: AppColors.prussianBlue,
      child: SafeArea(
        child: Padding(
          padding: const EdgeInsets.symmetric(horizontal: 20.0, vertical: 10),
          child: Column(
            children: [
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  // Perfil do usuário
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
                          Icon(CupertinoIcons.person, color: AppColors.white),
                        ],
                      ),
                      const SizedBox(width: 8),
                      Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(
                            'Bem Vindo!',
                            style: TextStyle(
                              fontFamily: 'Nunito',
                              fontSize: 12,
                              fontWeight: FontWeight.w600,
                              color: AppColors.white,
                            ),
                          ),
                          Text(
                            'Matheus Oliveira',
                            style: TextStyle(
                              fontFamily: 'Nunito',
                              fontSize: 18,
                              fontWeight: FontWeight.w800,
                              color: AppColors.white,
                            ),
                          ),
                        ],
                      ),
                    ],
                  ),

                  // Ícones de ações
                  Row(
                    children: [
                      IconButton(
                        onPressed: () {},
                        icon: Icon(
                          CupertinoIcons.eye,
                          color: AppColors.white,
                          size: 22,
                          weight: 600,
                        ),
                      ),
                      const SizedBox(width: 10),
                      IconButton(
                        onPressed: () {},
                        icon: Icon(
                          CupertinoIcons.bell,
                          color: AppColors.white,
                          size: 22,
                          weight: 600,
                        ),
                      ),
                      const SizedBox(width: 10),
                      IconButton(
                        onPressed: () {},
                        icon: Icon(
                          CupertinoIcons.question_circle,
                          color: AppColors.white,
                          size: 22,
                          weight: 600,
                        ),
                      ),
                    ],
                  ),
                ],
              ),

              // Card principal
              const SizedBox(height: 20),

              Container(
                width: double.infinity,
                height: MediaQuery.of(context).size.width / 2,
                decoration: BoxDecoration(
                  borderRadius: BorderRadius.circular(24),
                  boxShadow: [
                    BoxShadow(
                      color: Colors.black.withOpacity(0.5),
                      blurRadius: 25,
                      offset: const Offset(0, 12),
                    ),
                  ],
                  gradient: const LinearGradient(
                    begin: Alignment.topLeft,
                    end: Alignment.bottomRight,
                    colors: [
                      Color(0xFF1B2B3A),
                      Color(0xFF101B27),
                      Color(0xFF080D14),
                    ],
                  ),
                ),
                child: Column(
                    children: [
                    const  SizedBox(height: 20,),
                    Text(
                      'Total:',
                      style: TextStyle(
                        fontFamily: 'Nunito',
                        fontSize: 18,
                        fontWeight: FontWeight.w800,
                        color: AppColors.white,
                      ),
                    ),
                    Text(
                      'R\$ 2754,85',
                      style: TextStyle(
                        fontFamily: 'Nunito',
                        fontSize: 48,
                        fontWeight: FontWeight.w900,
                        color: AppColors.white,
                      ),
                    ),
                    ],
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
