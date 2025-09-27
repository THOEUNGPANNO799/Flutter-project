import 'package:flutter/material.dart';

class FavoritesPage extends StatelessWidget {
  const FavoritesPage({Key? key}) : super(key: key);

  final List<Map<String, String>> items = const [
    {
      'title': 'Vocabulary',
      'image': 'https://via.placeholder.com/150',
      'count': '200',
    },
    {
      'title': 'Completed topic',
      'image': 'https://via.placeholder.com/150',
      'count': '200',
    },
    {
      'title': 'Today Topics',
      'image': 'https://via.placeholder.com/150',
      'count': '200',
    },
    {
      'title': 'Grammar',
      'image': 'https://via.placeholder.com/150',
      'count': '200',
    },
    {
      'title': 'Gramer to learn',
      'image': 'https://via.placeholder.com/150',
      'count': '200',
    },
    {
      'title': 'Musics',
      'image': 'https://via.placeholder.com/150',
      'count': '200',
    },
    {
      'title': 'Books',
      'image': 'https://via.placeholder.com/150',
      'count': '200',
    },
    {
      'title': 'New',
      'image': 'https://via.placeholder.com/150',
      'count': '200',
    },
  ];

  Widget buildGridItem(Map<String, String> item) {
    return Stack(
      children: [
        Container(
          decoration: BoxDecoration(
            image: DecorationImage(
              image: NetworkImage(item['image']!),
              fit: BoxFit.cover,
            ),
            borderRadius: BorderRadius.circular(8),
          ),
        ),
        Container(
          decoration: BoxDecoration(
            color: Colors.black.withOpacity(0.3),
            borderRadius: BorderRadius.circular(8),
          ),
        ),
        Padding(
          padding: const EdgeInsets.all(8),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                item['title']!,
                style: const TextStyle(
                  color: Colors.white,
                  fontSize: 16,
                  fontWeight: FontWeight.bold,
                ),
              ),
              const Spacer(),
              Text(
                item['count']!,
                style: const TextStyle(color: Colors.white, fontSize: 16),
              ),
            ],
          ),
        ),
      ],
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        toolbarHeight: 80,
        backgroundColor: Colors.white,
        elevation: 0,
        title: Container(
          height: 40,
          padding: const EdgeInsets.symmetric(horizontal: 12),
          decoration: BoxDecoration(
            border: Border.all(color: Colors.green),
            borderRadius: BorderRadius.circular(8),
          ),
          child: const TextField(
            decoration: InputDecoration(
              icon: Icon(Icons.search),
              hintText: 'Search',
              border: InputBorder.none,
            ),
          ),
        ),
      ),
      body: Padding(
        padding: const EdgeInsets.all(12),
        child: GridView.builder(
          itemCount: items.length,
          gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
            crossAxisCount: 2,
            crossAxisSpacing: 12,
            mainAxisSpacing: 12,
            childAspectRatio: 1,
          ),
          itemBuilder: (context, index) {
            return buildGridItem(items[index]);
          },
        ),
      ),
    );
  }
}
