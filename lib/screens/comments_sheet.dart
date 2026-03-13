import 'package:flutter/material.dart';
import '../models/video_model.dart';

class CommentsSheet extends StatefulWidget {
  final VideoModel video;
  const CommentsSheet({super.key, required this.video});

  @override
  State<CommentsSheet> createState() => _CommentsSheetState();
}

class _CommentsSheetState extends State<CommentsSheet> {
  final TextEditingController _commentCtrl = TextEditingController();
  final List<_Comment> _comments = [
    _Comment(user: 'sarah_m', text: 'This is literally so good 😭🔥', likes: 4821, time: '2h', isLiked: false),
    _Comment(user: 'jake.films', text: 'How do you edit this?? The transitions 🤯', likes: 2340, time: '3h', isLiked: true),
    _Comment(user: 'michelleg', text: 'POV you watched this 10 times already 👀', likes: 1200, time: '4h', isLiked: false),
    _Comment(user: 'notarobot42', text: 'The way I immediately saved this 😂', likes: 987, time: '5h', isLiked: false),
    _Comment(user: 'creativekid', text: 'Okay but where is this location?!', likes: 643, time: '6h', isLiked: false),
    _Comment(user: 'luna.sky', text: 'This sound goes so hard with these clips', likes: 521, time: '7h', isLiked: true),
    _Comment(user: 'ty_edits', text: 'Tutorial pleaseeeee 🙏🙏🙏', likes: 412, time: '8h', isLiked: false),
    _Comment(user: 'aestheticvibes', text: 'Not me watching this on repeat 💀', likes: 380, time: '10h', isLiked: false),
  ];

  String _formatCount(int n) {
    if (n >= 1000) return '${(n / 1000).toStringAsFixed(1)}K';
    return n.toString();
  }

  @override
  void dispose() {
    _commentCtrl.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return DraggableScrollableSheet(
      initialChildSize: 0.7,
      minChildSize: 0.4,
      maxChildSize: 0.9,
      builder: (_, scrollController) {
        return Container(
          decoration: const BoxDecoration(
            color: Color(0xFF1A1A1A),
            borderRadius: BorderRadius.vertical(top: Radius.circular(16)),
          ),
          child: Column(
            children: [
              // Handle
              Center(
                child: Container(
                  margin: const EdgeInsets.only(top: 10, bottom: 4),
                  width: 36, height: 4,
                  decoration: BoxDecoration(
                    color: const Color(0xFF555555),
                    borderRadius: BorderRadius.circular(2),
                  ),
                ),
              ),
              // Header
              Padding(
                padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 10),
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    Text(
                      '${_formatCount(widget.video.comments)} comments',
                      style: const TextStyle(color: Colors.white, fontSize: 15, fontWeight: FontWeight.w600),
                    ),
                    GestureDetector(
                      onTap: () => Navigator.pop(context),
                      child: const Icon(Icons.close, color: Colors.white, size: 20),
                    ),
                  ],
                ),
              ),
              const Divider(color: Color(0xFF2A2A2A), height: 1),
              // Comments list
              Expanded(
                child: ListView.builder(
                  controller: scrollController,
                  padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
                  itemCount: _comments.length,
                  itemBuilder: (ctx, i) => _buildComment(_comments[i], i),
                ),
              ),
              // Comment input
              _buildCommentInput(),
            ],
          ),
        );
      },
    );
  }

  Widget _buildComment(_Comment comment, int index) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 10),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          CircleAvatar(
            radius: 18,
            backgroundColor: const Color(0xFF2A2A2A),
            child: Text(
              comment.user[0].toUpperCase(),
              style: const TextStyle(color: Colors.white, fontSize: 13, fontWeight: FontWeight.w600),
            ),
          ),
          const SizedBox(width: 10),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(comment.user, style: const TextStyle(color: Color(0xFF888888), fontSize: 12)),
                const SizedBox(height: 3),
                Text(comment.text, style: const TextStyle(color: Colors.white, fontSize: 14, height: 1.4)),
                const SizedBox(height: 6),
                Row(
                  children: [
                    Text(comment.time, style: const TextStyle(color: Color(0xFF666666), fontSize: 12)),
                    const SizedBox(width: 16),
                    GestureDetector(
                      onTap: () {},
                      child: const Text('Reply', style: TextStyle(color: Color(0xFF888888), fontSize: 12, fontWeight: FontWeight.w500)),
                    ),
                  ],
                ),
              ],
            ),
          ),
          const SizedBox(width: 8),
          GestureDetector(
            onTap: () => setState(() => comment.isLiked = !comment.isLiked),
            child: Column(
              children: [
                Icon(
                  comment.isLiked ? Icons.favorite : Icons.favorite_border,
                  color: comment.isLiked ? const Color(0xFFEE1D52) : const Color(0xFF888888),
                  size: 16,
                ),
                const SizedBox(height: 2),
                Text(
                  _formatCount(comment.likes + (comment.isLiked ? 1 : 0)),
                  style: const TextStyle(color: Color(0xFF888888), fontSize: 11),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildCommentInput() {
    return Container(
      padding: EdgeInsets.only(
        left: 16, right: 16, top: 8,
        bottom: MediaQuery.of(context).viewInsets.bottom + 16,
      ),
      decoration: const BoxDecoration(
        color: Color(0xFF1A1A1A),
        border: Border(top: BorderSide(color: Color(0xFF2A2A2A), width: 0.5)),
      ),
      child: Row(
        children: [
          const CircleAvatar(
            radius: 16,
            backgroundColor: Color(0xFF2A2A2A),
            child: Icon(Icons.person, color: Color(0xFF888888), size: 18),
          ),
          const SizedBox(width: 10),
          Expanded(
            child: Container(
              height: 38,
              decoration: BoxDecoration(
                color: const Color(0xFF2A2A2A),
                borderRadius: BorderRadius.circular(20),
              ),
              child: TextField(
                controller: _commentCtrl,
                style: const TextStyle(color: Colors.white, fontSize: 14),
                decoration: const InputDecoration(
                  hintText: 'Add a comment...',
                  hintStyle: TextStyle(color: Color(0xFF666666), fontSize: 14),
                  border: InputBorder.none,
                  contentPadding: EdgeInsets.symmetric(horizontal: 16, vertical: 8),
                ),
              ),
            ),
          ),
          const SizedBox(width: 8),
          Row(
            children: [
              const Icon(Icons.emoji_emotions_outlined, color: Color(0xFF888888), size: 22),
              const SizedBox(width: 10),
              GestureDetector(
                onTap: () {
                  if (_commentCtrl.text.isNotEmpty) {
                    setState(() {
                      _comments.insert(0, _Comment(
                        user: 'you',
                        text: _commentCtrl.text,
                        likes: 0,
                        time: 'now',
                        isLiked: false,
                      ));
                      _commentCtrl.clear();
                    });
                  }
                },
                child: const Icon(Icons.send_rounded, color: Color(0xFFEE1D52), size: 22),
              ),
            ],
          ),
        ],
      ),
    );
  }
}

class _Comment {
  final String user;
  final String text;
  final int likes;
  final String time;
  bool isLiked;

  _Comment({
    required this.user,
    required this.text,
    required this.likes,
    required this.time,
    required this.isLiked,
  });
}
