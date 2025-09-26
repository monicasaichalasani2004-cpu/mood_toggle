import 'package:flutter/material.dart';

void main() {
  runApp(MyApp());
}

class MyApp extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      home: DefaultTabController(
        length: 4, // ✅ changed to 4 tabs
        child: _TabsNonScrollableDemo(),
      ),
    );
  }
}

class _TabsNonScrollableDemo extends StatefulWidget {
  @override
  __TabsNonScrollableDemoState createState() =>
      __TabsNonScrollableDemoState();
}

class __TabsNonScrollableDemoState extends State<_TabsNonScrollableDemo>
    with SingleTickerProviderStateMixin, RestorationMixin {
  late TabController _tabController;
  final RestorableInt tabIndex = RestorableInt(0);

  @override
  String get restorationId => 'tab_non_scrollable_demo';

  @override
  void restoreState(RestorationBucket? oldBucket, bool initialRestore) {
    registerForRestoration(tabIndex, 'tab_index');
    _tabController.index = tabIndex.value;
  }

  @override
  void initState() {
    super.initState();
    _tabController = TabController(
      initialIndex: 0,
      length: 4, // ✅ changed to 4
      vsync: this,
    );
    _tabController.addListener(() {
      setState(() {
        tabIndex.value = _tabController.index;
      });
    });
  }

  @override
  void dispose() {
    _tabController.dispose();
    tabIndex.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final tabs = ['Tab 1', 'Tab 2', 'Tab 3', 'Tab 4'];

    return Scaffold(
      appBar: AppBar(
        title: Text('Tabs Demo'),
        bottom: TabBar(
          controller: _tabController,
          tabs: [
            for (final tab in tabs) Tab(text: tab),
          ],
        ),
      ),

      // ✅ Bottom App Bar
      bottomNavigationBar: BottomAppBar(
        color: Colors.blueGrey,
        child: Padding(
          padding: const EdgeInsets.all(12.0),
          child: Text(
            "Bottom App Bar Example",
            style: TextStyle(color: Colors.white),
            textAlign: TextAlign.center,
          ),
        ),
      ),

      body: TabBarView(
        controller: _tabController,
        children: [
          // ✅ Tab 1: Text + AlertDialog
          Container(
            color: Colors.lightBlue[50],
            child: Center(
              child: Column(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  Text(
                    "Welcome to Tab 1",
                    style: TextStyle(fontSize: 22, fontWeight: FontWeight.bold),
                  ),
                  SizedBox(height: 20),
                  ElevatedButton(
                    onPressed: () {
                      showDialog(
                        context: context,
                        builder: (_) => AlertDialog(
                          title: Text("Hello"),
                          content: Text("This is an Alert Dialog in Tab 1"),
                          actions: [
                            TextButton(
                              onPressed: () => Navigator.pop(context),
                              child: Text("OK"),
                            ),
                          ],
                        ),
                      );
                    },
                    child: Text("Show Alert"),
                  ),
                ],
              ),
            ),
          ),

          // ✅ Tab 2: Image + TextField
          Container(
            color: Colors.green[50],
            child: Center(
              child: Column(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  Image.network(
                    'https://picsum.photos/200',
                    width: 150,
                    height: 150,
                  ),
                  SizedBox(height: 20),
                  Padding(
                    padding: const EdgeInsets.symmetric(horizontal: 20),
                    child: TextField(
                      decoration: InputDecoration(
                        border: OutlineInputBorder(),
                        labelText: "Enter some text",
                      ),
                    ),
                  ),
                ],
              ),
            ),
          ),

          // ✅ Tab 3: Button + Snackbar
          Container(
            color: Colors.purple[50],
            child: Center(
              child: ElevatedButton(
                onPressed: () {
                  ScaffoldMessenger.of(context).showSnackBar(
                    SnackBar(
                      content: Text('Button pressed in Tab 3!'),
                    ),
                  );
                },
                child: Text("Click Me"),
              ),
            ),
          ),

          // ✅ Tab 4: ListView + Card
          Container(
            color: Colors.orange[50],
            child: ListView(
              padding: EdgeInsets.all(10),
              children: [
                Card(
                  elevation: 4,
                  child: ListTile(
                    title: Text("Item 1"),
                    subtitle: Text("This is item 1 details"),
                  ),
                ),
                Card(
                  elevation: 4,
                  child: ListTile(
                    title: Text("Item 2"),
                    subtitle: Text("This is item 2 details"),
                  ),
                ),
                Card(
                  elevation: 4,
                  child: ListTile(
                    title: Text("Item 3"),
                    subtitle: Text("This is item 3 details"),
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}