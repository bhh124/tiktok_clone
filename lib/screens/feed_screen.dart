import 'package:flutter/material.dart';
import '../models/video_model.dart';
import 'comments_sheet.dart';

class FeedScreen extends StatefulWidget {
  const FeedScreen({super.key});

  @override
  State<FeedScreen> createState() => _FeedScreenState();
}

class _FeedScreenState extends State<FeedScreen> {
  final PageController _pageController = PageController();
  int _currentPage = 0;
  bool _isFollowingTab = false;
  late List<VideoModel> _videos;

  @override
  void initState() {
    super.initState();
    _videos = List.from(sampleVideos);
  }

  @override
  void dispose() {
    _pageController.dispose();
    super.dispose();
  }

  String _formatCount(int count) {
    if (count >= 1000000) return '${(count / 1000000).toStringAsFixed(1)}M';
    if (count >= 1000) return '${(count / 1000).toStringAsFixed(1)}K';
    return count.toString();
  }

  @override
  Widget build(BuildContext context) {
    return Stack(
      children: [
        PageView.builder(
          controller: _pageController,
          scrollDirection: Axis.vertical,
          itemCount: _videos.length,
          onPageChanged: (i) => setState(() => _currentPage = i),
          itemBuilder: (ctx, i) => _buildVideoCard(_videos[i]),
        ),
        _buildTopBar(),
      ],
    );
  }

  Widget _buildTopBar() {
    return Positioned(
      top: 0, left: 0, right: 0,
      child: Container(
        padding: const EdgeInsets.only(top: 44, bottom: 12, left: 16, right: 16),
        decoration: const BoxDecoration(
          gradient: LinearGradient(
            begin: Alignment.topCenter,
            end: Alignment.bottomCenter,
            colors: [Color(0xCC000000), Colors.transparent],
          ),
        ),
        child: Row(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            GestureDetector(
              onTap: () => setState(() => _isFollowingTab = true),
              child: Column(
                children: [
                  Text(
                    'Following',
                    style: TextStyle(
                      color: _isFollowingTab ? Colors.white : Colors.white54,
                      fontSize: 15,
                      fontWeight: _isFollowingTab ? FontWeight.w600 : FontWeight.normal,
                    ),
                  ),
                  if (_isFollowingTab)
                    Container(margin: const EdgeInsets.only(top: 3), height: 2, width: 30, color: Colors.white),
                ],
              ),
            ),
            const SizedBox(width: 20),
            GestureDetector(
              onTap: () => setState(() => _isFollowingTab = false),
              child: Column(
                children: [
                  Text(
                    'For You',
                    style: TextStyle(
                      color: !_isFollowingTab ? Colors.white : Colors.white54,
                      fontSize: 15,
                      fontWeight: !_isFollowingTab ? FontWeight.w600 : FontWeight.normal,
                    ),
                  ),
                  if (!_isFollowingTab)
                    Container(margin: const EdgeInsets.only(top: 3), height: 2, width: 30, color: Colors.white),
                ],
              ),
            ),
            const Spacer(),
            const Icon(Icons.search, color: Colors.white, size: 24),
          ],
        ),
      ),
    );
  }

  Widget _buildVideoCard(VideoModel video) {
    return Stack(
      fit: StackFit.expand,
      children: [
        // Video background (gradient placeholder)
        Container(
          decoration: BoxDecoration(
            gradient: LinearGradient(
              begin: Alignment.topCenter,
              end: Alignment.bottomCenter,
              colors: [video.gradientStart, video.gradientEnd],
            ),
          ),
        ),
        // Dark overlay
        Container(
          decoration: const BoxDecoration(
            gradient: LinearGradient(
              begin: Alignment.topCenter,
              end: Alignment.bottomCenter,
              colors: [Colors.transparent, Color(0xCC000000)],
              stops: [0.4, 1.0],
            ),
          ),
        ),
        // Bottom info
        Positioned(
          bottom: 16,
          left: 12,
          right: 72,
          child: _buildVideoInfo(video),
        ),
        // Side actions
        Positioned(
          right: 8,
          bottom: 20,
          child: _buildSideActions(video),
        ),
      ],
    );
  }

  Widget _buildVideoInfo(VideoModel video) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Row(
          children: [
            Text(
              video.username,
              style: const TextStyle(color: Colors.white, fontSize: 15, fontWeight: FontWeight.w700),
            ),
            const SizedBox(width: 10),
            GestureDetector(
              onTap: () => setState(() => video.isFollowing = !video.isFollowing),
              child: Container(
                padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 3),
                decoration: BoxDecoration(
                  border: Border.all(color: video.isFollowing ? Colors.transparent : Colors.white, width: 1),
                  borderRadius: BorderRadius.circular(4),
                  color: video.isFollowing ? const Color(0xFFEE1D52) : Colors.transparent,
                ),
                child: Text(
                  video.isFollowing ? 'Following' : 'Follow',
                  style: const TextStyle(color: Colors.white, fontSize: 12, fontWeight: FontWeight.w500),
                ),
              ),
            ),
          ],
        ),
        const SizedBox(height: 8),
        Text(
          video.description,
          style: const TextStyle(color: Colors.white, fontSize: 13, height: 1.4),
          maxLines: 2,
          overflow: TextOverflow.ellipsis,
        ),
        const SizedBox(height: 10),
        Row(
          children: [
            const Icon(Icons.music_note, color: Colors.white, size: 14),
            const SizedBox(width: 6),
            Text(
              '${video.songName} - ${video.songArtist}',
              style: const TextStyle(color: Colors.white, fontSize: 12),
            ),
          ],
        ),
      ],
    );
  }

  Widget _buildSideActions(VideoModel video) {
    return Column(
      children: [
        // Avatar
        Stack(
          clipBehavior: Clip.none,
          children: [
            Container(
              width: 48,
              height: 48,
              decoration: BoxDecoration(
                shape: BoxShape.circle,
                color: const Color(0xFF2A2A2A),
                border: Border.all(color: Colors.white, width: 1.5),
              ),
              child: Center(
                child: Text(
                  video.userAvatar,
                  style: const TextStyle(color: Colors.white, fontWeight: FontWeight.w700, fontSize: 18),
                ),
              ),
            ),
            Positioned(
              bottom: -8,
              left: 0, right: 0,
              child: Center(
                child: Container(
                  width: 18, height: 18,
                  decoration: const BoxDecoration(
                    shape: BoxShape.circle,
                    color: Color(0xFFEE1D52),
                  ),
                  child: const Icon(Icons.add, color: Colors.white, size: 12),
                ),
              ),
            ),
          ],
        ),
        const SizedBox(height: 24),
        // Like
        _actionButton(
          icon: video.isLiked ? Icons.favorite : Icons.favorite_border,
          color: video.isLiked ? const Color(0xFFEE1D52) : Colors.white,
          label: _formatCount(video.likes + (video.isLiked ? 1 : 0)),
          onTap: () => setState(() => video.isLiked = !video.isLiked),
        ),
        const SizedBox(height: 18),
        // Comment
        _actionButton(
          icon: Icons.chat_bubble_outline_rounded,
          label: _formatCount(video.comments),
          onTap: () => _showComments(video),
        ),
        const SizedBox(height: 18),
        // Share
        _actionButton(
          icon: Icons.reply_rounded,
          label: _formatCount(video.shares),
          onTap: () {},
          flip: true,
        ),
        const SizedBox(height: 18),
        // Vinyl disc
        _VinylDisc(artist: video.songArtist),
      ],
    );
  }

  Widget _actionButton({
    required IconData icon,
    required String label,
    required VoidCallback onTap,
    Color color = Colors.white,
    bool flip = false,
  }) {
    return GestureDetector(
      onTap: onTap,
      child: Column(
        children: [
          Transform.scale(
            scaleX: flip ? -1 : 1,
            child: Icon(icon, color: color, size: 32),
          ),
          const SizedBox(height: 3),
          Text(label, style: const TextStyle(color: Colors.white, fontSize: 12, fontWeight: FontWeight.w500)),
        ],
      ),
    );
  }

  void _showComments(VideoModel video) {
    showModalBottomSheet(
      context: context,
      isScrollControlled: true,
      backgroundColor: Colors.transparent,
      builder: (_) => CommentsSheet(video: video),
    );
  }
}

class _VinylDisc extends StatefulWidget {
  final String artist;
  const _VinylDisc({required this.artist});

  @override
  State<_VinylDisc> createState() => _VinylDiscState();
}

class _VinylDiscState extends State<_VinylDisc> with SingleTickerProviderStateMixin {
  late AnimationController _ctrl;

  @override
  void initState() {
    super.initState();
    _ctrl = AnimationController(vsync: this, duration: const Duration(seconds: 4))..repeat();
  }

  @override
  void dispose() {
    _ctrl.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return RotationTransition(
      turns: _ctrl,
      child: Container(
        width: 44,
        height: 44,
        decoration: BoxDecoration(
          shape: BoxShape.circle,
          border: Border.all(color: const Color(0xFF555555), width: 2),
          color: const Color(0xFF1A1A1A),
        ),
        child: Center(
          child: Container(
            width: 16,
            height: 16,
            decoration: BoxDecoration(
              shape: BoxShape.circle,
              border: Border.all(color: const Color(0xFF555555), width: 1.5),
              color: const Color(0xFF333333),
            ),
          ),
        ),
      ),
    );
  }
}
