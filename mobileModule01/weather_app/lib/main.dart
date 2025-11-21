import 'package:flutter/material.dart';

void main() {
  runApp(const WeatherApp());
}

class WeatherApp extends StatefulWidget {
  const WeatherApp({super.key});

  @override
  State<WeatherApp> createState() => _WeatherAppState();
}

class _WeatherAppState extends State<WeatherApp>
    with SingleTickerProviderStateMixin {
  late TabController _tabController;
  String displayedText = "";
  final TextEditingController _searchController = TextEditingController();

  @override
  void initState() {
    super.initState();
    _tabController = TabController(length: 3, vsync: this);
  }

  Widget _tabContent(String tabName, double fontSize, double screenHeight) {
    return SingleChildScrollView(
      child: SizedBox(
        height: screenHeight * 0.8,
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Text(
              tabName,
              style: TextStyle(fontSize: fontSize, fontWeight: FontWeight.bold),
            ),
            if (displayedText.isNotEmpty)
              Padding(
                padding: const EdgeInsets.only(top: 12),
                child: Text(
                  displayedText,
                  style: TextStyle(fontSize: fontSize),
                ),
              ),
          ],
        ),
      ),
    );
  }

  void _updateSearch() {
    setState(() {
      displayedText = _searchController.text;
    });
  }

  @override
  Widget build(BuildContext context) {
    final screenHeight = MediaQuery.of(context).size.height;
    final fontSize = screenHeight * 0.03;

    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: "Weather App",
      home: Scaffold(
        appBar: AppBar(
          backgroundColor: Colors.indigo.shade300,

          title: Row(
            children: [
              IconButton(
                icon: const Icon(Icons.search),
                onPressed: _updateSearch,
              ),
              Expanded(
                child: TextField(
                  controller: _searchController,
                  textAlign: TextAlign.right,
                  style: const TextStyle(color: Colors.white),
                  decoration: const InputDecoration(
                    hintText: "Search",
                    hintStyle: TextStyle(color: Colors.white70),
                    border: InputBorder.none,
                    filled: false,
                    fillColor: Colors.transparent,
                    contentPadding:
                        EdgeInsets.symmetric(horizontal: 0, vertical: 8),
                  ),
                  onSubmitted: (value) => _updateSearch(),
                ),
              ),
              IconButton(
                icon: const Icon(Icons.location_on),
                onPressed: () {
                  setState(() {
                    displayedText = "Geolocation";
                  });
                },
              ),
            ],
          ),
        ),
        body: TabBarView(
          controller: _tabController,
          children: [
            _tabContent("Currently", fontSize, screenHeight),
            _tabContent("Today", fontSize, screenHeight),
            _tabContent("Weekly", fontSize, screenHeight),
          ],
        ),
        bottomNavigationBar: BottomAppBar(
          child: TabBar(
            controller: _tabController,
            indicatorColor: Colors.indigo.shade300,
            labelColor: Colors.indigo.shade300,
            unselectedLabelColor: Colors.grey,
            tabs: const [
              Tab(icon: Icon(Icons.wb_sunny), text: "Currently"),
              Tab(icon: Icon(Icons.today), text: "Today"),
              Tab(icon: Icon(Icons.calendar_month), text: "Weekly"),
            ],
          ),
        ),
      ),
    );
  }
}
