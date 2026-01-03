import 'package:flutter/material.dart';

import '../screens/welcome_screen.dart';
import '../screens/login_screen.dart';
import '../screens/signup_screen.dart';
import '../screens/home_screen.dart';
import '../screens/select_disease_screen.dart';
import '../screens/vitamin_select_screen.dart';
import '../screens/heart_form_screen.dart';
import '../screens/diabetes_form_screen.dart';
import '../screens/vitamin_b12_form_screen.dart';
import '../screens/prediction_result_screen.dart';
import '../screens/history_screen.dart';
import '../screens/settings_screen.dart';
import '../screens/password_manager_screen.dart';

class AppRoutes {
  static const welcome = '/';
  static const login = '/login';
  static const signup = '/signup';
  static const home = '/home';
  static const selectDisease = '/select-disease';
  static const selectVitamin = '/select-vitamin';
  static const heartForm = '/heart-form';
  static const diabetesForm = '/diabetes-form';
  static const b12Form = '/b12-form';
  static const result = '/result';
  static const history = '/history';
  static const settings = '/settings';
  static const passwordManager = '/password-manager';

  static Map<String, WidgetBuilder> get routes => {
        welcome: (_) => const WelcomeScreen(),
        login: (_) => const LoginScreen(),
        signup: (_) => const SignupScreen(),
        home: (_) => const HomeScreenNew(),
        selectDisease: (_) => const SelectDiseaseScreen(),
        selectVitamin: (_) => const VitaminSelectScreen(),
        heartForm: (_) => const HeartFormScreen(),
        diabetesForm: (_) => const DiabetesFormScreen(),
        b12Form: (_) => const VitaminB12FormScreen(),
        result: (_) => const PredictionResultScreen(),
        history: (_) => const HistoryScreen(),
        settings: (_) => const SettingsScreen(),
        passwordManager: (_) => const PasswordManagerScreen(),
      };
}
