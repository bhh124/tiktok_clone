import 'package:flutter/material.dart';

class ProfileScreen extends StatefulWidget {
  const ProfileScreen({super.key});

  @override
  State<ProfileScreen> createState() => _ProfileScreenState();
}

class _ProfileScreenState extends State<ProfileScreen> with SingleTickerProviderStateMixin {
  late TabController _tabController;

  @override
  void initState() {
    super.initState();
    _tabController = TabController(length: 3, vsync: this);
  }

  @override
  void dispose() {
    _tabController.dispose();
    super.dispose();
  }

  final List<List<Color>> _videoColors = [
    [const Color(0xFFFF6B35), const Color(0xFF1A0533)],
    [const Color(0xFF6A11CB), const Color(0xFF0A0A0A)],
    [const Color(0xFF11998E), const Color(0xFF0A0A0A)],
    [const Color(0xFF2193B0), const Color(0xFF0A0A0A)],
    [const Color(0xFFEB5757), const Color(0xFF0A0A0A)],
    [const Color(0xFFFFB347), const Color(0xFF0A0A0A)],
    [const Color(0xFFa18cd1), const Color(0xFF0A0A0A)],
    [const Color(0xFF84fab0), const Color(0xFF0A0A0A)],
    [const Color(0xFFfccb90), const Color(0xFF0A0A0A)],
  ];

  final List<int> _views = [1200, 543, 892, 3400, 248, 120, 765, 430, 210];

  String _formatViews(int v) {
    if (v >= 1000) return '${(v / 1000).toStringAsFixed(1)}K';
    return v.toString();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.black,
      body: NestedScrollView(
        headerSliverBuilder: (_, __) => [
          SliverAppBar(
            backgroundColor: Colors.black,
            floating: false,
            pinned: true,
            expandedHeight: 0,
            title: Row(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                const Text('yourhandle', style: TextStyle(color: Colors.white, fontSize: 16, fontWeight: FontWeight.w600)),
                const SizedBox(width: 4),
                const Icon(Icons.keyboard_arrow_down_rounded, color: Colors.white, size: 18),
              ],
            ),
            actions: [
              IconButton(icon: const Icon(Icons.person_add_outlined, color: Colors.white), onPressed: () {}),
              IconButton(icon: const Icon(Icons.more_horiz, color: Colors.white), onPressed: () {}),
            ],
          ),
          SliverToBoxAdapter(child: _buildProfileHeader()),
          SliverPersistentHeader(
            pinned: true,
            delegate: _TabBarDelegate(
              TabBar(
                controller: _tabController,
                indicatorColor: Colors.white,
                indicatorWeight: 1.5,
                labelColor: Colors.white,
                unselectedLabelColor: const Color(0xFF666666),
                tabs: const [
                  Tab(icon: Icon(Icons.grid_on_rounded, size: 22)),
                  Tab(icon: Icon(Icons.favorite_border_rounded, size: 22)),
                  Tab(icon: Icon(Icons.bookmark_border_rounded, size: 22)),
                ],
              ),
            ),
          ),
        ],
        body: TabBarView(
          controller: _tabController,
          children: [
            _buildVideoGrid(_videoColors, _views),
            _buildVideoGrid(
              [_videoColors[0], _videoColors[4], _videoColors[1]],
              [3400, 1200, 543],
            ),
            _buildVideoGrid(
              [_videoColors[2], _videoColors[5]],
              [892, 120],
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildProfileHeader() {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
      child: Column(
        children: [
          // Avatar
          Container(
            width: 88,
            height: 88,
            decoration: BoxDecoration(
              shape: BoxShape.circle,
              border: Border.all(color: const Color(0xFF333333), width: 1),
              gradient: const LinearGradient(
                colors: [Color(0xFFEE1D52), Color(0xFF69C9D0)],
                begin: Alignment.topLeft,
                end: Alignment.bottomRight,
              ),
            ),
            child: const Center(
              child: Text('Y', style: TextStyle(color: Colors.white, fontSize: 36, fontWeight: FontWeight.w700)),
            ),
          ),
          const SizedBox(height: 10),
          const Text('@yourhandle', style: TextStyle(color: Colors.white, fontSize: 16, fontWeight: FontWeight.w700)),
          const SizedBox(height: 16),
          // Stats
          Row(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              _statColumn('12.4K', 'Following'),
              _divider(),
              _statColumn('284K', 'Followers'),
              _divider(),
              _statColumn('2.1M', 'Likes'),
            ],
          ),
          const SizedBox(height: 14),
          // Action buttons
          Row(
            children: [
              Expanded(
                child: _outlineButton('Edit profile', onTap: () {}),
              ),
              const SizedBox(width: 8),
              Expanded(
                child: _outlineButton('Promote', onTap: () {}),
              ),
              const SizedBox(width: 8),
              _iconButton(Icons.person_add_outlined),
            ],
          ),
          const SizedBox(height: 12),
          // Bio
          const Text(
            '✨ Creating content daily\n🎬 Filmmaker & storyteller\n📍 Los Angeles, CA',
            style: TextStyle(color: Colors.white, fontSize: 13, height: 1.6),
            textAlign: TextAlign.center,
          ),
          const SizedBox(height: 12),
          // Link
          Row(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              const Icon(Icons.link, color: Color(0xFF888888), size: 14),
              const SizedBox(width: 4),
              Text(
                'linktr.ee/yourhandle',
                style: const TextStyle(color: Color(0xFF69C9D0), fontSize: 13),
              ),
            ],
          ),
          const SizedBox(height: 4),
        ],
      ),
    );
  }

  Widget _statColumn(String value, String label) {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 20),
      child: Column(
        children: [
          Text(value, style: const TextStyle(color: Colors.white, fontSize: 18, fontWeight: FontWeight.w700)),
          const SizedBox(height: 2),
          Text(label, style: const TextStyle(color: Color(0xFF888888), fontSize: 12)),
        ],
      ),
    );
  }

  Widget _divider() {
    return Container(width: 0.5, height: 28, color: const Color(0xFF333333));
  }

  Widget _outlineButton(String label, {required VoidCallback onTap}) {
    return GestureDetector(
      onTap: onTap,
      child: Container(
        height: 36,
        decoration: BoxDecoration(
          border: Border.all(color: const Color(0xFF333333), width: 0.5),
          borderRadius: BorderRadius.circular(4),
        ),
        child: Center(
          child: Text(label, style: const TextStyle(color: Colors.white, fontSize: 14, fontWeight: FontWeight.w500)),
        ),
      ),
    );
  }

  Widget _iconButton(IconData icon) {
    return Container(
      width: 36,
      height: 36,
      decoration: BoxDecoration(
        border: Border.all(color: const Color(0xFF333333), width: 0.5),
        borderRadius: BorderRadius.circular(4),
      ),
      child: Icon(icon, color: Colors.white, size: 18),
    );
  }

  Widget _buildVideoGrid(List<List<Color>> colors, List<int> views) {
    return GridView.builder(
      padding: const EdgeInsets.all(1),
      gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
        crossAxisCount: 3,
        crossAxisSpacing: 1.5,
        mainAxisSpacing: 1.5,
        childAspectRatio: 0.6,
      ),
      itemCount: colors.length,
      itemBuilder: (ctx, i) {
        return Container(
          decoration: BoxDecoration(
            gradient: LinearGradient(
              begin: Alignment.topCenter,
              end: Alignment.bottomCenter,
              colors: colors[i],
            ),
          ),
          child: Align(
            alignment: Alignment.bottomLeft,
            child: Padding(
              padding: const EdgeInsets.all(6),
              child: Row(
                children: [
                  const Icon(Icons.play_arrow, color: Colors.white, size: 13),
                  const SizedBox(width: 2),
                  Text(
                    '${_formatViews(views[i])}',
                    style: const TextStyle(color: Colors.white, fontSize: 11, fontWeight: FontWeight.w600),
                  ),
                ],
              ),
            ),
          ),
        );
      },
    );
  }
}

class _TabBarDelegate extends SliverPersistentHeaderDelegate {
  final TabBar tabBar;
  const _TabBarDelegate(this.tabBar);

  @override
  double get minExtent => tabBar.preferredSize.height;
  @override
  double get maxExtent => tabBar.preferredSize.height;

  @override
  Widget build(BuildContext context, double shrinkOffset, bool overlapsContent) {
    return Container(color: Colors.black, child: tabBar);
  }

  @override
  bool shouldRebuild(_TabBarDelegate old) => false;
}
