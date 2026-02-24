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
      home: FacebookUI(),
    );
  }
}

class FacebookUI extends StatelessWidget {
  const FacebookUI({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.black,

      /// App Bar
      appBar: AppBar(
        backgroundColor: Colors.black,
        elevation: 1,
        title: const Text(
          "Ronald boljoran",
          style: TextStyle(
            color: Colors.blue,
            fontWeight: FontWeight.bold,
            fontSize: 26,
          ),
        ),
        actions: const [
          Icon(Icons.search, color: Colors.black),
          SizedBox(width: 15),
          Icon(Icons.message, color: Colors.black),
          SizedBox(width: 10),
        ],
      ),

      /// Body
      body: SingleChildScrollView(
        child: Column(
          children: [

            /// Create Post Section
            Container(
              color: Colors.blue,
              padding: const EdgeInsets.all(12),
              child: Row(
                children: const [
                  CircleAvatar(
                    backgroundImage:
                    NetworkImage("https://lh3.googleusercontent.com/a/ACg8ocJlhNAtiht94lCfTBh4tkHewhEbWaZ03SRaTrWqqnCwiOkFe9IK=s216-c-no"),
                  ),
                  SizedBox(width: 10),
                  Expanded(
                    child: TextField(
                      decoration: InputDecoration(
                        hintText: "What's on your mind?",
                        border: OutlineInputBorder(
                          borderRadius:
                          BorderRadius.all(Radius.circular(30)),
                        ),
                        contentPadding:
                        EdgeInsets.symmetric(horizontal: 15),
                      ),
                    ),
                  ),
                ],
              ),
            ),

            const SizedBox(height: 8),

            /// Stories Section
            Container(
              height: 110,
              color: Colors.black,
              child: ListView(
                scrollDirection: Axis.horizontal,
                padding: const EdgeInsets.all(8),
                children: const [
                  StoryCard(),
                  StoryCard(),
                  StoryCard(),
                  StoryCard(),
                ],
              ),
            ),

            const SizedBox(height: 8),

            /// Posts
            const PostCard(
              username: "ronald boljoran",
              caption: "hotsilog",
              imageUrl: "https://lh3.googleusercontent.com/a/ACg8ocJlhNAtiht94lCfTBh4tkHewhEbWaZ03SRaTrWqqnCwiOkFe9IK=s216-c-no",
            ),
            const PostCard(
              username: "ronald boljoran",
              caption: "hatdog",
              imageUrl: "https://lh3.googleusercontent.com/a/ACg8ocJlhNAtiht94lCfTBh4tkHewhEbWaZ03SRaTrWqqnCwiOkFe9IK=s216-c-no",
            ),
          ],
        ),
      ),

      /// Bottom Navigation
      bottomNavigationBar: BottomNavigationBar(
        type: BottomNavigationBarType.fixed,
        selectedItemColor: Colors.blue,
        unselectedItemColor: Colors.grey,
        items: const [
          BottomNavigationBarItem(icon: Icon(Icons.home), label: "Home"),
          BottomNavigationBarItem(icon: Icon(Icons.people), label: "Friends"),
          BottomNavigationBarItem(icon: Icon(Icons.video_library), label: "Watch"),
          BottomNavigationBarItem(icon: Icon(Icons.notifications), label: "Alerts"),
          BottomNavigationBarItem(icon: Icon(Icons.menu), label: "Menu"),
        ],
      ),
    );
  }
}

class StoryCard extends StatelessWidget {
  const StoryCard({super.key});

  @override
  Widget build(BuildContext context) {
    return Container(
      width: 80,
      margin: const EdgeInsets.symmetric(horizontal: 5),
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(12),
        image: const DecorationImage(
          image: NetworkImage("https://lh3.googleusercontent.com/a/ACg8ocJlhNAtiht94lCfTBh4tkHewhEbWaZ03SRaTrWqqnCwiOkFe9IK=s216-c-no"),
          fit: BoxFit.cover,
        ),
      ),
    );
  }
}

class PostCard extends StatelessWidget {
  final String username;
  final String caption;
  final String imageUrl;

  const PostCard({
    super.key,
    required this.username,
    required this.caption,
    required this.imageUrl,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      margin: const EdgeInsets.only(bottom: 8),
      color: Colors.black,
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [

          /// Header
          ListTile(
            leading: const CircleAvatar(
              backgroundImage:
              NetworkImage("https://lh3.googleusercontent.com/a/ACg8ocJlhNAtiht94lCfTBh4tkHewhEbWaZ03SRaTrWqqnCwiOkFe9IK=s216-c-no"),
            ),
            title: Text(username,
                style: const TextStyle(fontWeight: FontWeight.bold)),
            subtitle: const Text("2 hrs ago"),
            trailing: const Icon(Icons.more_horiz),
          ),

          /// Caption
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 12),
            child: Text(caption),
          ),

          const SizedBox(height: 10),

          /// Image
          Image.network(imageUrl),

          const SizedBox(height: 10),

          /// Buttons
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceAround,
            children: const [
              Text("👍 Like"),
              Text("💬 Comment"),
              Text("↗ Share"),
            ],
          ),

          const SizedBox(height: 10),
        ],
      ),
    );
  }
}