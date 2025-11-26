import 'package:flutter/material.dart';
import 'package:hive_flutter/hive_flutter.dart';
import '../models/amiibo_model.dart';
import '../screens/main_screen.dart';

void main() async {
  // Wajib dipanggil sebelum Hive.initFlutter()
  WidgetsFlutterBinding.ensureInitialized();

  // Inisialisasi Hive dan daftarkan TypeAdapter
  await Hive.initFlutter();
  // AmiiboAdapter dibuat oleh build_runner
  Hive.registerAdapter(AmiiboAdapter());

  runApp(const AmiiboApp());
}

class AmiiboApp extends StatelessWidget {
  const AmiiboApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Nitendo Amiibo App',
      theme: ThemeData(
        primarySwatch: Colors.blue,
        appBarTheme: const AppBarTheme(
          backgroundColor: Colors.white,
          foregroundColor: Colors.black,
          elevation: 1,
        ),
      ),
      home: const MainScreen(),
      debugShowCheckedModeBanner: false,
    );
  }
}
