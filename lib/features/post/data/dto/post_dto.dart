class PostDTO {
  final String postId;
  final String content;
  final int likes;

  const PostDTO({required this.postId, required this.content, required this.likes});

  factory PostDTO.fromJson(Map<String, dynamic> json) => PostDTO(
    postId: json['post_id'],
    content: json['content'],
    likes: json['likes']
  );

  Map<String, dynamic> toJson() => {
    'post_id': postId,
    'content': content,
    'likes': likes
  };
}