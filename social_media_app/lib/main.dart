import 'package:flutter/material.dart';

void main() {
  runApp(const SocialMediaApp());
}

class SocialMediaApp extends StatefulWidget {
  const SocialMediaApp({super.key});

  @override
  State<SocialMediaApp> createState() => _SocialMediaAppState();
}

class _SocialMediaAppState extends State<SocialMediaApp> {
  bool isDarkMode = false;

  void toggleTheme() {
    setState(() {
      isDarkMode = !isDarkMode;
    });
  }

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      themeMode: isDarkMode ? ThemeMode.dark : ThemeMode.light,
      theme: ThemeData(
        colorSchemeSeed: Colors.blue,
        useMaterial3: true,
      ),
      darkTheme: ThemeData.dark(useMaterial3: true),
      home: MainScreen(
        toggleTheme: toggleTheme,
        isDarkMode: isDarkMode,
      ),
    );
  }
}

class MainScreen extends StatefulWidget {
  final VoidCallback toggleTheme;
  final bool isDarkMode;

  const MainScreen({
    super.key,
    required this.toggleTheme,
    required this.isDarkMode,
  });

  @override
  State<MainScreen> createState() => _MainScreenState();
}

class _MainScreenState extends State<MainScreen> {
  int selectedIndex = 0;

  @override
  Widget build(BuildContext context) {
    final pages = [
      const HomePage(),
      const ProfilePage(),
    ];

    final appBarTitles = ["Feed 📰", "Your Profile"];

    return Scaffold(
      appBar: AppBar(
        title: Text(appBarTitles[selectedIndex]),
        actions: [
          IconButton(
            icon: Icon(
              widget.isDarkMode ? Icons.dark_mode : Icons.light_mode,
            ),
            onPressed: widget.toggleTheme,
          )
        ],
      ),
      body: pages[selectedIndex],
      bottomNavigationBar: NavigationBar(
        selectedIndex: selectedIndex,
        onDestinationSelected: (index) {
          setState(() {
            selectedIndex = index;
          });
        },
        destinations: const [
          NavigationDestination(
            icon: Icon(Icons.home_outlined),
            selectedIcon: Icon(Icons.home),
            label: "Home",
          ),
          NavigationDestination(
            icon: Icon(Icons.person_outline),
            selectedIcon: Icon(Icons.person),
            label: "Profile",
          ),
        ],
      ),
    );
  }
}

// ------------------- HOME PAGE WITH STORIES -------------------
class HomePage extends StatelessWidget {
  const HomePage({super.key});

  final List<Map<String, String>> stories = const [
    {"username": "Alex", "imageUrl": "https://picsum.photos/id/1005/100/100"},
    {"username": "Mia", "imageUrl": "https://picsum.photos/id/1011/100/100"},
    {"username": "Leo", "imageUrl": "https://picsum.photos/id/1012/100/100"},
    {"username": "Nina", "imageUrl": "https://picsum.photos/id/1013/100/100"},
    {"username": "Sara", "imageUrl": "https://picsum.photos/id/1014/100/100"},
    {"username": "Juan", "imageUrl": "https://picsum.photos/id/1015/100/100"},
    {"username": "Lara", "imageUrl": "https://picsum.photos/id/1016/100/100"},
  ];

  @override
  Widget build(BuildContext context) {
    final allStories = [
      {
        "username": "My Story",
        "imageUrl":
        "https://images.unsplash.com/photo-1535713875002-d1d0cf377fde"
      },
      ...stories
    ];

    return ListView(
      padding: const EdgeInsets.all(12),
      children: [
        SizedBox(
          height: 110,
          child: ListView.builder(
            scrollDirection: Axis.horizontal,
            itemCount: allStories.length,
            itemBuilder: (context, index) {
              final story = allStories[index];
              return Padding(
                padding: const EdgeInsets.only(right: 12),
                child: Column(
                  children: [
                    GestureDetector(
                      onTap: () {
                        ScaffoldMessenger.of(context).showSnackBar(
                          SnackBar(
                            content:
                            Text("${story['username']}'s story tapped!"),
                          ),
                        );
                      },
                      child: CircleAvatar(
                        radius: 35,
                        backgroundColor:
                        index == 0 ? Colors.green : Colors.blueAccent,
                        child: CircleAvatar(
                          radius: 33,
                          backgroundImage: NetworkImage(story['imageUrl']!),
                        ),
                      ),
                    ),
                    const SizedBox(height: 5),
                    Text(story['username']!, style: const TextStyle(fontSize: 12)),
                  ],
                ),
              );
            },
          ),
        ),
        const SizedBox(height: 20),

        // ---------------- Posts ----------------
        const PostCard(
          username: "Juan Dela Cruz",
          imageUrl:
          "https://images.unsplash.com/photo-1506744038136-46273834b3fb?auto=format&fit=crop&w=800&q=80",
          caption: "Exploring nature 🌿",
        ),
        const PostCard(
          username: "Lara Valencia",
          imageUrl:
          "https://images.unsplash.com/photo-1492724441997-5dc865305da7?auto=format&fit=crop&w=800&q=80",
          caption: "With my new Setup 💻",
        ),
        const PostCard(
          username: "Miguel Santos",
          imageUrl: "https://picsum.photos/id/1018/800/600",
          caption: "Mountain View ⛰️",
        ),
        const PostCard(
          username: "Ana Cruz",
          imageUrl:
          "https://images.unsplash.com/photo-1485217988980-11786ced9454?auto=format&fit=crop&w=800&q=80",
          caption: "Having me time ✨",
        ),
        const PostCard(
          username: "Rico Reyes",
          imageUrl:
          "https://images.unsplash.com/photo-1495562569060-2eec283d3391?auto=format&fit=crop&w=800&q=80",
          caption: "Sunny Day ☀️",
        ),
        const PostCard(
          username: "Maya Lopez",
          imageUrl: "https://picsum.photos/id/1025/800/600",
          caption: "Nature w/ my Doggy! 🐶",
        ),
        const PostCard(
          username: "Carlos Gutierrez",
          imageUrl:
          "https://images.unsplash.com/photo-1511765224389-37f0e77cf0eb?auto=format&fit=crop&w=800&q=80",
          caption: "Ocean breeze 🌊",
        ),
        const PostCard(
          username: "Sofia Ramirez",
          imageUrl:
          "https://images.unsplash.com/photo-1529626455594-4ff0802cfb7e?auto=format&fit=crop&w=800&q=80",
          caption: "Weekend getaway 🏖️",
        ),
      ],
    );
  }
}

// ------------------- POST CARD -------------------
class PostCard extends StatefulWidget {
  final String username;
  final String imageUrl;
  final String caption;

  const PostCard({
    super.key,
    required this.username,
    required this.imageUrl,
    required this.caption,
  });

  @override
  State<PostCard> createState() => _PostCardState();
}

class _PostCardState extends State<PostCard> {
  bool isLiked = false;

  @override
  Widget build(BuildContext context) {
    return Card(
      margin: const EdgeInsets.only(bottom: 20),
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(15),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          ListTile(
            title: Text(widget.username,
                style: const TextStyle(fontWeight: FontWeight.bold)),
            trailing: const Icon(Icons.more_vert),
          ),
          ClipRRect(
            borderRadius: BorderRadius.circular(15),
            child: SizedBox(
              height: 300, // max height limit
              child: AspectRatio(
                aspectRatio: 3 / 4, // vertical ratio
                child: Image.network(
                  widget.imageUrl,
                  fit: BoxFit.cover,
                ),
              ),
            ),
          ),
          Row(
            children: [
              IconButton(
                icon: AnimatedSwitcher(
                  duration: const Duration(milliseconds: 300),
                  transitionBuilder: (child, animation) =>
                      ScaleTransition(scale: animation, child: child),
                  child: Icon(
                    isLiked ? Icons.favorite : Icons.favorite_border,
                    key: ValueKey(isLiked),
                    color: isLiked ? Colors.red : null,
                  ),
                ),
                onPressed: () {
                  setState(() {
                    isLiked = !isLiked;
                  });
                },
              ),
              const Icon(Icons.comment_outlined),
              const SizedBox(width: 10),
              const Icon(Icons.share_outlined),
            ],
          ),
          Padding(
            padding: const EdgeInsets.all(12),
            child: Text(widget.caption),
          )
        ],
      ),
    );
  }
}

// ------------------- PROFILE PAGE -------------------
class ProfilePage extends StatelessWidget {
  const ProfilePage({super.key});

  @override
  Widget build(BuildContext context) {
    return SingleChildScrollView(
      child: Column(
        children: [
          const SizedBox(height: 20),
          const CircleAvatar(
            radius: 50,
            backgroundImage: NetworkImage(
              "https://images.unsplash.com/photo-1535713875002-d1d0cf377fde",
            ),
          ),
          const SizedBox(height: 10),
          const Text(
            "David",
            style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
          ),
          const SizedBox(height: 5),
          const Text("Hi there!"),
          const SizedBox(height: 20),
          GridView.count(
            shrinkWrap: true,
            physics: const NeverScrollableScrollPhysics(),
            crossAxisCount: 3,
            children: List.generate(
              6,
                  (index) => Padding(
                padding: const EdgeInsets.all(4),
                child: Image.network(
                  "https://picsum.photos/200?random=$index",
                  fit: BoxFit.cover,
                ),
              ),
            ),
          )
        ],
      ),
    );
  }
}