import 'package:fikra/e-commerce/presentation/screens/all_products.dart';
import 'package:fikra/e-commerce/presentation/screens/products_details.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:fikra/bloc_observer.dart';
import 'package:fikra/counter/counter_screen.dart';
import 'package:fikra/e-commerce/presentation/provider/cart_provider.dart';
import 'package:fikra/freelancer/cubit/auth_cubit.dart';
import 'package:fikra/routes.dart';
import 'package:fikra/screens/counter.dart';
import 'package:fikra/freelancer/freelancer_details.dart';
import 'package:fikra/freelancer/home.dart';
import 'package:fikra/freelancer/login.dart';
import 'package:fikra/e-commerce/presentation/screens/main_nav_screen.dart';
import 'package:fikra/todo/data/notes_shared_db.dart';
import 'package:fikra/todo/data/notes_sqlite_db.dart';
import 'package:fikra/todo/presentaion/provider/notes_provider.dart';
import 'package:fikra/todo/presentaion/screens/notes.dart';
import 'package:fikra/freelancer/signup.dart';
import 'package:provider/provider.dart';
import 'package:shared_preferences/shared_preferences.dart';



void main()async{
  WidgetsFlutterBinding.ensureInitialized();
//  await NotesSharedDb.init();
//  await NotesSqliteDb.init();
  Bloc.observer = MyBlocObserver();
  runApp(
    BlocProvider(
      create: (context) => AuthCubit(),
      child: MaterialApp(
        debugShowCheckedModeBanner: false,
        routes: {
          Routes.login: (context) => Login(),
          Routes.home: (context) => Home(),
          Routes.signup: (context) => Signup(),
          Routes.allProducts: (context) => MainNavScreen(),
          Routes.freelancerDetails: (context) => FreelancerDetails(),
        },
        home: Home(),
      ),
    ),
  );
}