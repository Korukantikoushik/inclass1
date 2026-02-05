import 'package:flutter/material.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return const MaterialApp(
      debugShowCheckedModeBanner: false,
      home: TabsDemo(),
    );
  }
}

class TabsDemo extends StatelessWidget {
  const TabsDemo({super.key});

  @override
  Widget build(BuildContext context) {
    final tabs = ['Tab 1', 'Tab 2', 'Tab 3', 'Tab 4'];

    return DefaultTabController(
      length: tabs.length,
      child: Scaffold(
        appBar: AppBar(
          title: const Text('Tabs Demo'),
          bottom: TabBar(tabs: [for (final tab in tabs) Tab(text: tab)]),
        ),

        // ✅ Bottom App Bar
        bottomNavigationBar: BottomAppBar(
          child: Container(
            height: 50,
            alignment: Alignment.center,
            child: const Text('Bottom App Bar', style: TextStyle(fontSize: 16)),
          ),
        ),

        body: TabBarView(
          children: [
            // ---------------- TAB 1 ----------------
            Container(
              color: Colors.lightBlue.shade100,
              child: Center(
                child: Column(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    const Text(
                      'Welcome to Tab 1',
                      style: TextStyle(
                        fontSize: 22,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                    const SizedBox(height: 20),
                    ElevatedButton(
                      onPressed: () {
                        showDialog(
                          context: context,
                          builder: (context) => AlertDialog(
                            title: const Text('Alert'),
                            content: const Text(
                              'This is an Alert Dialog from Tab 1',
                            ),
                            actions: [
                              TextButton(
                                onPressed: () {
                                  Navigator.pop(context);
                                },
                                child: const Text('OK'),
                              ),
                            ],
                          ),
                        );
                      },
                      child: const Text('Show Alert'),
                    ),
                  ],
                ),
              ),
            ),

            // ---------------- TAB 2 ----------------
            Container(
              color: Colors.green.shade100,
              padding: const EdgeInsets.all(16),
              child: Column(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  Image.network(
                    'https://flutter.dev/assets/homepage/carousel/slide_1-bg-opaque-4e2fcef3e3e8e6e6bb9c8f8e9f6e8a8c.jpg',
                    width: 150,
                    height: 150,
                  ),
                  const SizedBox(height: 20),
                  const TextField(
                    decoration: InputDecoration(
                      border: OutlineInputBorder(),
                      labelText: 'Enter text',
                    ),
                  ),
                ],
              ),
            ),

            // ---------------- TAB 3 ----------------
            Container(
              color: Colors.orange.shade100,
              child: Center(
                child: ElevatedButton(
                  onPressed: () {
                    ScaffoldMessenger.of(context).showSnackBar(
                      const SnackBar(content: Text('Button pressed in Tab 3!')),
                    );
                  },
                  child: const Text('Click Me'),
                ),
              ),
            ),

            // ---------------- TAB 4 ----------------
            Container(
              color: Colors.purple.shade100,
              child: ListView(
                padding: const EdgeInsets.all(10),
                children: [
                  Card(
                    elevation: 4,
                    child: ListTile(
                      title: const Text('Item 1'),
                      subtitle: const Text('Details of Item 1'),
                    ),
                  ),
                  Card(
                    elevation: 4,
                    child: ListTile(
                      title: const Text('Item 2'),
                      subtitle: const Text('Details of Item 2'),
                    ),
                  ),
                  Card(
                    elevation: 4,
                    child: ListTile(
                      title: const Text('Item 3'),
                      subtitle: const Text('Details of Item 3'),
                    ),
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}
