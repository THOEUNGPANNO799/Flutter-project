import 'package:flutter/material.dart';

class TaskPage extends StatelessWidget {
  const TaskPage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      appBar: AppBar(
        backgroundColor: Colors.white,
        elevation: 0,
        title: const Padding(
          padding: EdgeInsets.only(top: 8.0),
          child: TextField(
            decoration: InputDecoration(
              hintText: "Search...",
              prefixIcon: Icon(Icons.search, color: Colors.green),
              border: OutlineInputBorder(
                borderRadius: BorderRadius.all(Radius.circular(12)),
              ),
              contentPadding: EdgeInsets.symmetric(horizontal: 12),
            ),
          ),
        ),
      ),
      body: ListView(
        children: [
          const SizedBox(height: 20),
          _buildSection(
            context,
            title: "Travel and Recreation",
            items: [
              {
                "title": "Vacation",
                "image": "https://picsum.photos/200/300?random=1",
              },
              {
                "title": "Countries",
                "image": "https://picsum.photos/200/300?random=2",
              },
              {
                "title": "Excursion",
                "image": "https://picsum.photos/200/300?random=3",
              },
              {
                "title": "Tour",
                "image": "https://picsum.photos/200/300?random=4",
              },
            ],
          ),
          _buildSection(
            context,
            title: "Sport and Fitness",
            items: [
              {
                "title": "Fitness and health",
                "image": "https://picsum.photos/200/300?random=5",
              },
              {
                "title": "Skiing",
                "image": "https://picsum.photos/200/300?random=6",
              },
              {
                "title": "Cycling",
                "image": "https://picsum.photos/200/300?random=7",
              },
              {
                "title": "Yoga",
                "image": "https://picsum.photos/200/300?random=8",
              },
            ],
          ),
          _buildSection(
            context,
            title: "Hobbies and leisure",
            items: [
              {
                "title": "Music",
                "image": "https://picsum.photos/200/300?random=9",
              },
              {
                "title": "Fishing",
                "image": "https://picsum.photos/200/300?random=10",
              },
              {
                "title": "Arts",
                "image": "https://picsum.photos/200/300?random=11",
              },
              {
                "title": "Reading",
                "image": "https://picsum.photos/200/300?random=12",
              },
            ],
          ),
          _buildSection(
            context,
            title: "Nature",
            items: [
              {
                "title": "Seasons",
                "image": "https://picsum.photos/200/300?random=13",
              },
              {
                "title": "Winter",
                "image": "https://picsum.photos/200/300?random=14",
              },
              {
                "title": "Spring",
                "image": "https://picsum.photos/200/300?random=15",
              },
              {
                "title": "Flowers",
                "image": "https://picsum.photos/200/300?random=16",
              },
            ],
          ),
        ],
      ),
    );
  }

  Widget _buildSection(
    BuildContext context, {
    required String title,
    required List<Map<String, String>> items,
  }) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Padding(
          padding: const EdgeInsets.symmetric(horizontal: 16.0, vertical: 8.0),
          child: Text(
            title,
            style: const TextStyle(
              fontSize: 22,
              fontWeight: FontWeight.bold,
              color: Colors.black87,
            ),
          ),
        ),
        SizedBox(
          height: 150, // Height of the horizontal list
          child: ListView.builder(
            scrollDirection: Axis.horizontal,
            padding: const EdgeInsets.symmetric(horizontal: 10),
            itemCount: items.length,
            itemBuilder: (context, index) {
              final item = items[index];
              return Padding(
                padding: const EdgeInsets.symmetric(horizontal: 6.0),
                child: _buildGridItem(
                  title: item["title"]!,
                  imageUrl: item["image"]!,
                ),
              );
            },
          ),
        ),
        const SizedBox(height: 20),
      ],
    );
  }

  Widget _buildGridItem({required String title, required String imageUrl}) {
    return Container(
      width: 150,
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(12),
        boxShadow: [
          BoxShadow(
            color: Colors.grey.withOpacity(0.5),
            spreadRadius: 1,
            blurRadius: 5,
            offset: const Offset(0, 3),
          ),
        ],
      ),
      child: ClipRRect(
        borderRadius: BorderRadius.circular(12),
        child: Stack(
          fit: StackFit.expand,
          children: [
            Image.network(imageUrl, fit: BoxFit.cover),
            Container(
              decoration: BoxDecoration(
                borderRadius: BorderRadius.circular(12),
                color: Colors.black.withOpacity(0.3),
              ),
            ),
            Positioned(
              left: 10,
              bottom: 10,
              child: Text(
                title,
                style: const TextStyle(
                  color: Colors.white,
                  fontSize: 18,
                  fontWeight: FontWeight.bold,
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
