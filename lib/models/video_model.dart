import 'package:flutter/material.dart';

class VideoModel {
  final String id;
  final String username;
  final String userAvatar;
  final String description;
  final String songName;
  final String songArtist;
  final int likes;
  final int comments;
  final int shares;
  final Color gradientStart;
  final Color gradientEnd;
  bool isLiked;
  bool isFollowing;

  VideoModel({
    required this.id,
    required this.username,
    required this.userAvatar,
    required this.description,
    required this.songName,
    required this.songArtist,
    required this.likes,
    required this.comments,
    required this.shares,
    required this.gradientStart,
    required this.gradientEnd,
    this.isLiked = false,
    this.isFollowing = false,
  });
}

final List<VideoModel> sampleVideos = [
  VideoModel(
    id: '1',
    username: '@alexcreates',
    userAvatar: 'A',
    description: 'Golden hour vibes hitting different today ✨ #sunset #aesthetic #fyp',
    songName: 'Golden Hour',
    songArtist: 'JVKE',
    likes: 248300,
    comments: 4821,
    shares: 12400,
    gradientStart: const Color(0xFFFF6B35),
    gradientEnd: const Color(0xFF1A0533),
  ),
  VideoModel(
    id: '2',
    username: '@dancewithme',
    userAvatar: 'D',
    description: 'New transition trend 🔥 try this! #dance #transition #viral #trending',
    songName: 'As It Was',
    songArtist: 'Harry Styles',
    likes: 1200000,
    comments: 32100,
    shares: 89000,
    gradientStart: const Color(0xFF6A11CB),
    gradientEnd: const Color(0xFF0A0A0A),
  ),
  VideoModel(
    id: '3',
    username: '@foodiefam',
    userAvatar: 'F',
    description: 'This pasta recipe will change your life 🍝 #food #recipe #cooking #foodtok',
    songName: 'Good 4 U',
    songArtist: 'Olivia Rodrigo',
    likes: 543200,
    comments: 9870,
    shares: 34500,
    gradientStart: const Color(0xFF11998E),
    gradientEnd: const Color(0xFF0A0A0A),
  ),
  VideoModel(
    id: '4',
    username: '@travelbug',
    userAvatar: 'T',
    description: 'Hidden gem in Bali nobody talks about 🌴 #travel #bali #explore #wanderlust',
    songName: 'Levitating',
    songArtist: 'Dua Lipa',
    likes: 892000,
    comments: 15600,
    shares: 67800,
    gradientStart: const Color(0xFF2193B0),
    gradientEnd: const Color(0xFF0A0A0A),
  ),
  VideoModel(
    id: '5',
    username: '@petlover99',
    userAvatar: 'P',
    description: 'My dog learned a new trick and I\'m obsessed 🐶❤️ #dog #pets #cute #animals',
    songName: 'Blinding Lights',
    songArtist: 'The Weeknd',
    likes: 3400000,
    comments: 78000,
    shares: 210000,
    gradientStart: const Color(0xFFEB5757),
    gradientEnd: const Color(0xFF0A0A0A),
  ),
];
