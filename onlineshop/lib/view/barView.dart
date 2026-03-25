import 'package:flutter/material.dart';

class BarView extends StatefulWidget {
  const BarView({super.key});

  @override
  State<BarView> createState() => _MyWidgetState();
}

class _MyWidgetState extends State<BarView> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Column(
        children: [
          // Fem knappar i en rad högst upp
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceEvenly,
            children: [
              ElevatedButton(
                onPressed: () {},
                child: const Text(
                  'Knapp 1',
                  style: TextStyle(
                    fontSize: 16,
                    color: Color.fromARGB(255, 24, 22, 22),
                  ),
                ),
              ),
              ElevatedButton(
                onPressed: () {},
                child: const Text(
                  'Knapp 2',
                  style: TextStyle(
                    fontSize: 16,
                    color: Color.fromARGB(255, 24, 22, 22),
                  ),
                ),
              ),
              ElevatedButton(
                onPressed: () {},
                child: const Text(
                  'Knapp 3',
                  style: TextStyle(
                    fontSize: 16,
                    color: Color.fromARGB(255, 24, 22, 22),
                  ),
                ),
              ),
              ElevatedButton(
                onPressed: () {},
                child: const Text(
                  'Knapp 4',
                  style: TextStyle(
                    fontSize: 16,
                    color: Color.fromARGB(255, 24, 22, 22),
                  ),
                ),
              ),
              ElevatedButton(
                onPressed: () {},

                child: const Text(
                  'Knapp 5',
                  style: TextStyle(
                    fontSize: 16,
                    color: Color.fromARGB(255, 24, 22, 22),
                  ),
                ),
              ),
            ],
          ),
          // Resten av innehållet kommer här under
          Expanded(child: Center(child: Text('Innehåll under knapparna'))),
        ],
      ),
    );
  }
}
