import 'package:flutter/material.dart';

class HomePage extends StatefulWidget {
  const HomePage({super.key});

  @override
  State<HomePage> createState() => _HomePageState();
}

class _HomePageState extends State<HomePage>
    with SingleTickerProviderStateMixin {
  late TabController _tabController;
  int _bottomIndex = 0;

  @override
  void initState() {
    super.initState();
    _tabController = TabController(length: 4, vsync: this);

    // keep TabBar and BottomNavigationBar in sync
    _tabController.addListener(() {
      if (_tabController.indexIsChanging == false) {
        setState(() {
          _bottomIndex = _tabController.index;
        });
      }
    });
  }

  @override
  void dispose() {
    _tabController.dispose();
    super.dispose();
  }

  Widget _buildTaskCard(String title, String deadline) {
    return Container(
      margin: const EdgeInsets.symmetric(vertical: 8, horizontal: 12),
      padding: const EdgeInsets.all(12),
      decoration: BoxDecoration(
        color: Colors.green.shade100,
        borderRadius: BorderRadius.circular(10),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          // Title + Deadline
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Text(title, style: const TextStyle(fontWeight: FontWeight.bold)),
              Text(
                "Deadline : $deadline",
                style: const TextStyle(fontSize: 12),
              ),
            ],
          ),
          const SizedBox(height: 20),
          const Text("Grammar conjunction and article   8/8"),
          const Text("Grammar conjunction and article   2/4"),
          const SizedBox(height: 20),
          const Text(
            "100% completed",
            style: TextStyle(fontWeight: FontWeight.w600),
          ),
        ],
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        toolbarHeight: 0, // hide default appbar
        backgroundColor: Colors.white,
        elevation: 0,
      ),
      body: Column(
        children: [
          // Search bar
          Padding(
            padding: const EdgeInsets.all(12),
            child: TextField(
              decoration: InputDecoration(
                hintText: "Search...",
                prefixIcon: const Icon(Icons.search),
                contentPadding: const EdgeInsets.symmetric(horizontal: 10),
                border: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(10),
                ),
              ),
            ),
          ),

          // Tabs
          TabBar(
            controller: _tabController,
            labelColor: Colors.black,
            unselectedLabelColor: Colors.grey,
            indicatorColor: Colors.green,
            tabs: const [
              Tab(text: "Your plan"),
              Tab(text: "Task"),
              Tab(text: "Grammar"),
              Tab(text: "Favorites"),
            ],
          ),

          // Tab content
          Expanded(
            child: TabBarView(
              controller: _tabController,
              children: [
                // Example tasks
                ListView(
                  children: [
                    _buildTaskCard("Lesson 1", "02/010/2025"),
                    _buildTaskCard("Task 2", "02/010/2025"),
                    _buildTaskCard("Task 3", "02/010/2025"),
                    _buildTaskCard("Task 4", "02/010/2025"),
                  ],
                ),
                const Center(child: Text("Task Page")),
                const Center(child: Text("Grammar Page")),
                const Center(child: Text("Favorites Page")),
              ],
            ),
          ),
        ],
      ),
    );
  }
}
