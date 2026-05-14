import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../providers/stories_provider.dart';
import '../widgets/story_tile.dart';

class HomeScreen extends StatefulWidget {
  const HomeScreen({Key? key}) : super(key: key);

  @override
  _HomeScreenState createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  @override
  void initState() {
    super.initState();
    WidgetsBinding.instance.addPostFrameCallback((_) {
      Provider.of<StoriesProvider>(context, listen: false).fetchTopStories();
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFFF6F6EF),
      appBar: AppBar(
        title: const Text(
          'Hacker News',
          style: TextStyle(fontWeight: FontWeight.bold, color: Colors.black),
        ),
        backgroundColor: const Color(0xFFFF6600), // HN Orange
        elevation: 0,
        actions: [
          IconButton(
            icon: const Icon(Icons.refresh, color: Colors.black),
            onPressed: () {
              Provider.of<StoriesProvider>(context, listen: false).fetchTopStories();
            },
          )
        ],
      ),
      body: Consumer<StoriesProvider>(
        builder: (context, provider, child) {
          if (provider.isLoading) {
            return const Center(child: CircularProgressIndicator());
          }

          if (provider.errorMessage != null) {
            return Center(child: Text('Error: ${provider.errorMessage}'));
          }

          if (provider.stories.isEmpty) {
            return const Center(child: Text('No stories found.'));
          }

          return RefreshIndicator(
            onRefresh: () => provider.fetchTopStories(),
            color: const Color(0xFFFF6600),
            child: ListView.separated(
              itemCount: provider.stories.length,
              separatorBuilder: (context, index) => const Divider(height: 1, color: Colors.grey),
              itemBuilder: (context, index) {
                final story = provider.stories[index];
                return StoryTile(
                  story: story,
                  rank: index + 1,
                );
              },
            ),
          );
        },
      ),
    );
  }
}
