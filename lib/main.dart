import 'package:material_ui/material_ui.dart';

import 'models/pet.dart';
import 'screens/pet_list_screen.dart';
import 'theme.dart';

void main() => runApp(const PetShopApp());

class PetShopApp extends StatelessWidget {
  const PetShopApp({super.key, this.initialPets = const []});

  final List<Pet> initialPets;

  @override
  Widget build(BuildContext context) => MaterialApp(
        title: 'Pata & Companhia',
        debugShowCheckedModeBanner: false,
        locale: const Locale('pt', 'BR'),
        supportedLocales: const [Locale('pt', 'BR')],
        localizationsDelegates: GlobalMaterialLocalizations.delegates,
        theme: ThemeData(
          useMaterial3: true,
          colorScheme: ColorScheme.fromSeed(seedColor: teal, surface: cream),
          scaffoldBackgroundColor: cream,
          appBarTheme: const AppBarTheme(
            backgroundColor: cream,
            foregroundColor: ink,
            centerTitle: false,
            elevation: 0,
          ),
          inputDecorationTheme: InputDecorationTheme(
            filled: true,
            fillColor: Colors.white,
            border: OutlineInputBorder(
              borderRadius: BorderRadius.circular(16),
              borderSide: const BorderSide(color: Color(0xFFD8E2DA)),
            ),
            enabledBorder: OutlineInputBorder(
              borderRadius: BorderRadius.circular(16),
              borderSide: const BorderSide(color: Color(0xFFD8E2DA)),
            ),
            contentPadding: const EdgeInsets.all(20),
          ),
          filledButtonTheme: FilledButtonThemeData(
            style: FilledButton.styleFrom(
              backgroundColor: teal,
              foregroundColor: Colors.white,
              padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 20),
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(16),
              ),
            ),
          ),
        ),
        home: PetListScreen(initialPets: initialPets),
      );
}
