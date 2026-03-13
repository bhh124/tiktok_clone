import 'package:flutter/material.dart';
import 'feed_screen.dart';
import 'profile_screen.dart';

class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  int _currentIndex = 0;

  final List<Widget> _screens = const [
    FeedScreen(),
    ExploreScreen(),
    SizedBox(), // placeholder for Add button
    InboxScreen(),
    ProfileScreen(),
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.black,
      body: IndexedStack(
        index: _currentIndex == 2 ? 0 : _currentIndex,
        children: _screens,
      ),
      bottomNavigationBar: _buildBottomNav(),
    );
  }

  Widget _buildBottomNav() {
    return Container(
      height: 60,
      decoration: const BoxDecoration(
        color: Colors.black,
        border: Border(top: BorderSide(color: Color(0xFF222222), width: 0.5)),
      ),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceAround,
        children: [
          _navItem(0, Icons.home_rounded, Icons.home_outlined, 'Home'),
          _navItem(1, Icons.search_rounded, Icons.search_rounded, 'Discover'),
          _addButton(),
          _navItem(3, Icons.chat_bubble_rounded, Icons.chat_bubble_outline_rounded, 'Inbox'),
          _navItem(4, Icons.person_rounded, Icons.person_outline_rounded, 'Profile'),
        ],
      ),
    );
  }

  Widget _navItem(int index, IconData activeIcon, IconData inactiveIcon, String label) {
    final isActive = _currentIndex == index;
    return GestureDetector(
      onTap: () => setState(() => _currentIndex = index),
      behavior: HitTestBehavior.opaque,
      child: SizedBox(
        width: 60,
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Icon(
              isActive ? activeIcon : inactiveIcon,
              color: isActive ? Colors.white : const Color(0xFF888888),
              size: 26,
            ),
            const SizedBox(height: 2),
            Text(
              label,
              style: TextStyle(
                fontSize: 10,
                color: isActive ? Colors.white : const Color(0xFF888888),
                fontWeight: isActive ? FontWeight.w600 : FontWeight.normal,
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _addButton() {
    return GestureDetector(
      onTap: () {},
      child: SizedBox(
        width: 60,
        child: Center(
          child: Stack(
            clipBehavior: Clip.none,
            children: [
              Positioned(
                left: -4,
                child: Container(
                  width: 38,
                  height: 28,
                  decoration: BoxDecoration(
                    color: const Color(0xFF69C9D0),
                    borderRadius: BorderRadius.circular(6),
                  ),
                ),
              ),
              Positioned(
                right: -4,
                child: Container(
                  width: 38,
                  height: 28,
                  decoration: BoxDecoration(
                    color: const Color(0xFFEE1D52),
                    borderRadius: BorderRadius.circular(6),
                  ),
                ),
              ),
              Container(
                width: 38,
                height: 28,
                decoration: BoxDecoration(
                  color: Colors.white,
                  borderRadius: BorderRadius.circular(6),
                ),
                child: const Center(
                  child: Icon(Icons.add, color: Colors.black, size: 20),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

class ExploreScreen extends StatelessWidget {
  const ExploreScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.black,
      body: SafeArea(
        child: Column(
          children: [
            Padding(
              padding: const EdgeInsets.all(16),
              child: Container(
                height: 42,
                decoration: BoxDecoration(
                  color: const Color(0xFF1A1A1A),
                  borderRadius: BorderRadius.circular(8),
                ),
                child: const Row(
                  children: [
                    SizedBox(width: 12),
                    Icon(Icons.search, color: Color(0xFF888888), size: 20),
                    SizedBox(width: 8),
                    Text('Search', style: TextStyle(color: Color(0xFF888888), fontSize: 15)),
                  ],
                ),
              ),
            ),
            Expanded(
              child: GridView.builder(
                padding: const EdgeInsets.symmetric(horizontal: 2),
                gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
                  crossAxisCount: 3,
                  childAspectRatio: 0.6,
                  crossAxisSpacing: 2,
                  mainAxisSpacing: 2,
                ),
                itemCount: 18,
                itemBuilder: (ctx, i) {
                  final colors = [
                    [const Color(0xFFFF6B35), const Color(0xFF1A0533)],
                    [const Color(0xFF6A11CB), const Color(0xFF0A0A0A)],
                    [const Color(0xFF11998E), const Color(0xFF0A0A0A)],
                    [const Color(0xFF2193B0), const Color(0xFF0A0A0A)],
                    [const Color(0xFFEB5757), const Color(0xFF0A0A0A)],
                    [const Color(0xFFFFB347), const Color(0xFF0A0A0A)],
                  ];
                  final c = colors[i % colors.length];
                  return Container(
                    decoration: BoxDecoration(
                      gradient: LinearGradient(
                        begin: Alignment.topCenter,
                        end: Alignment.bottomCenter,
                        colors: [c[0], c[1]],
                      ),
                    ),
                    child: Align(
                      alignment: Alignment.bottomLeft,
                      child: Padding(
                        padding: const EdgeInsets.all(6),
                        child: Row(
                          children: [
                            const Icon(Icons.play_arrow, color: Colors.white, size: 12),
                            Text(
                              '${(i + 1) * 123}K',
                              style: const TextStyle(color: Colors.white, fontSize: 11, fontWeight: FontWeight.w600),
                            ),
                          ],
                        ),
                      ),
                    ),
                  );
                },
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class InboxScreen extends StatelessWidget {
  const InboxScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final messages = [
      {'user': 'alexcreates', 'msg': 'Loved your last video! 🔥', 'time': '2m'},
      {'user': 'dancewithme', 'msg': 'Can we collab sometime?', 'time': '15m'},
      {'user': 'foodiefam', 'msg': 'That recipe was amazing!', 'time': '1h'},
      {'user': 'travelbug', 'msg': 'Where was that filmed?', 'time': '3h'},
      {'user': 'petlover99', 'msg': 'Your dog is so cute omg', 'time': '5h'},
    ];

    return Scaffold(
      backgroundColor: Colors.black,
      appBar: AppBar(
        backgroundColor: Colors.black,
        title: const Text('Inbox', style: TextStyle(color: Colors.white, fontSize: 17, fontWeight: FontWeight.w600)),
        centerTitle: true,
        actions: [
          IconButton(icon: const Icon(Icons.more_horiz, color: Colors.white), onPressed: () {}),
        ],
      ),
      body: ListView.builder(
        itemCount: messages.length,
        itemBuilder: (ctx, i) {
          final m = messages[i];
          return ListTile(
            leading: CircleAvatar(
              backgroundColor: const Color(0xFF2A2A2A),
              child: Text(m['user']![0].toUpperCase(), style: const TextStyle(color: Colors.white, fontWeight: FontWeight.w600)),
            ),
            title: Text('@${m['user']}', style: const TextStyle(color: Colors.white, fontSize: 14, fontWeight: FontWeight.w600)),
            subtitle: Text(m['msg']!, style: const TextStyle(color: Color(0xFF888888), fontSize: 13)),
            trailing: Text(m['time']!, style: const TextStyle(color: Color(0xFF555555), fontSize: 12)),
          );
        },
      ),
    );
  }
}
