import 'package:flutter/material.dart';
import 'package:flutter_redux/flutter_redux.dart';
import 'package:medical_rec_app/page/calc_list_page/calc_list_page.dart';
import 'package:medical_rec_app/store/app_state.dart';
import 'package:medical_rec_app/store/reducers.dart';
import 'package:medical_rec_app/store/persist_middleware.dart';
import 'package:redux/redux.dart';
import 'page/calc_form_page/index.dart';

void main() async {
  WidgetsFlutterBinding.ensureInitialized();
  
  // Загружаем сохраненных пациентов
  final savedPatients = await PersistMiddleware.loadPatients();
  
  final initialState = savedPatients.isEmpty
      ? AppState.initial()
      : AppState.initial().copyWith(patients: savedPatients);

  final store = Store<AppState>(
    appReducer,
    initialState: initialState,
    middleware: [PersistMiddleware().call],
  );
  
  runApp(MyApp(store: store));
}

const primaryColor = Color(0xFF4CAF50);

class MyApp extends StatelessWidget {
  final Store<AppState> store;
  const MyApp({super.key, required this.store});

  @override
  Widget build(BuildContext context) {
    return StoreProvider<AppState>(
      store: store,
      child: MaterialApp(
        title: 'Рассчет показателей',
        initialRoute: '/',
        routes: {
          '/': (context) => CalcListPage(),
          '/form': (context) => CalcFormPage(),
        },
        theme: ThemeData(
          colorScheme: ColorScheme.light(
            primary: primaryColor,
            secondary: primaryColor,
            onPrimary: Colors.white,
            surface: Colors.white,
          ),
          appBarTheme: const AppBarTheme(
            backgroundColor: Color(0xFFF5F5F5),
          ),
          floatingActionButtonTheme: const FloatingActionButtonThemeData(
            backgroundColor: Color(0xFFF5F5F5),
          ),
          textSelectionTheme: const TextSelectionThemeData(
            cursorColor: primaryColor,
            selectionColor: primaryColor,
            selectionHandleColor: primaryColor,
          ),
          scaffoldBackgroundColor: Colors.white,
          tabBarTheme: const TabBarThemeData(
            labelColor: primaryColor,
            indicatorColor: primaryColor,
          ),
          inputDecorationTheme: const InputDecorationTheme(
            border: OutlineInputBorder(),
            enabledBorder: OutlineInputBorder(
              borderSide: BorderSide(color: Colors.grey),
            ),
            focusedBorder: OutlineInputBorder(
              borderSide: BorderSide(color: primaryColor),
            ),
            floatingLabelStyle: TextStyle(color: primaryColor),
          ),
        ),
      ),
    );
  }
}
