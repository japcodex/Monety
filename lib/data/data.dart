import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:font_awesome_flutter/font_awesome_flutter.dart';
import 'package:monety/common/app_colors.dart';

List<Map<String, dynamic>> transactionsData = [
  {
    'icon': const FaIcon(FontAwesomeIcons.burger, color: AppColors.white),
    'color': Colors.yellow[700],
    'name': 'Comida',
    'totalAmount': '-R\$45,50',
    'date': 'Hoje',
  },
  {
    'icon': const FaIcon(FontAwesomeIcons.bagShopping, color: AppColors.white),
    'color': Colors.purple,
    'name': 'Compras',
    'totalAmount': '-R\$285,67',
    'date': 'Ontem',
  },
  {
    'icon': const FaIcon(FontAwesomeIcons.cameraRetro, color: AppColors.white),
    'color': Colors.red[700],
    'name': 'Netflix',
    'totalAmount': '-R\$50,00',
    'date': 'Ontem',
  },
  {
    'icon': const FaIcon(FontAwesomeIcons.heartCircleCheck, color: AppColors.white),
    'color': Colors.green[500],
    'name': 'Saúde',
    'totalAmount': '-R\$185,00',
    'date': 'Há 2 dias',
  },
];
