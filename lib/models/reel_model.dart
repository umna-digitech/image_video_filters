class ReelModel {
  final String videoUrl;
  final String username;
  final String profileUrl;
  final String caption;
  final String musicName;
  final int likes;
  final int comments;
  final int shares;
  bool isLiked;

  ReelModel({
    required this.videoUrl,
    required this.username,
    this.profileUrl = 'https://ui-avatars.com/api/?name=User',
    required this.caption,
    this.musicName = 'Original Audio',
    this.likes = 0,
    this.comments = 0,
    this.shares = 0,
    this.isLiked = false,
  });
}