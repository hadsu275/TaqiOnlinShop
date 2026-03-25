import 'package:flutter/material.dart';
import 'package:onlineshop/view/CategoriView.dart';
import 'package:onlineshop/view/ProductView.dart';
import 'package:onlineshop/view/SearchView.dart';
import 'package:onlineshop/view/barView.dart';

void main() {
  WidgetsFlutterBinding.ensureInitialized();
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Taqi App',
      theme: ThemeData(
        colorScheme: ColorScheme.fromSeed(seedColor: Colors.deepPurple),
        useMaterial3: true,
      ),
      home: const MainView(),
    );
  }
}

class MainView extends StatelessWidget {
  const MainView({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        backgroundColor: Theme.of(context).colorScheme.inversePrimary,

        // Titel + BarView i samma rad
        title: Row(
          children: [
            const Text('Taqi App'),
            const SizedBox(width: 20),

            // BarView tar resterande plats i AppBar
            Expanded(child: SizedBox(height: 40, child: BarView())),
          ],
        ),
      ),

      body: Column(
        children: [
          // 🔍 Search bar under AppBar
          SizedBox(
            height: 60,
            child: Padding(
              padding: const EdgeInsets.symmetric(horizontal: 12.0),
              child: SearchView(),
            ),
          ),

          // 📦 Main content
          Expanded(
            child: Row(
              children: [
                // 📂 Categories (vänster)
                Expanded(
                  flex: 1,
                  child: Container(
                    color: const Color.fromARGB(255, 184, 29, 29),
                    child: CategoriView(),
                  ),
                ),

                // Divider (valfri men snygg)
                const VerticalDivider(width: 1),

                // 🛍 Products (höger)
                Expanded(flex: 3, child: ProductView()),
              ],
            ),
          ),
        ],
      ),
    );
  }
}
