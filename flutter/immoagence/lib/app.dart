import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';

import 'screnn/home.dart';
import 'screnn/login.dart';
import 'screnn/register.dart';
import 'screnn/biensdetail.dart';
import 'screnn/mesReservation.dart';


final GoRouter router = GoRouter(

  initialLocation: '/login',

  routes: [

    GoRoute(
      path: '/login',
      builder: (context, state) => LoginPage(),
    ),

    GoRoute(
      path: '/register',
      builder: (context, state) => RegisterPage(),
    ),

    GoRoute(
      path: '/home',
      builder: (context, state) => HomePage(),
    ),

    GoRoute(
      path: '/bien/:id',
      builder: (context, state) {
        final id = state.pathParameters['id']!;
        return BienDetailPage(bienId: id);
      },
    ),

    GoRoute(
      path: '/mes-reservations',
      builder: (context, state) => const MesReservationsPage(),
    ),
  ],
);