import 'package:flutter/material.dart';
import '../models/dummy_data.dart';
import '../helpers/safe_widgets.dart';

class PostItem extends StatefulWidget {
  final Post post;

  const PostItem({super.key, required this.post});

  @override
  State<PostItem> createState() => _PostItemState();
}

class _PostItemState extends State<PostItem> {
  bool isLiked = false;
  int likeCount = 0;
  List<String> postComments = []; // Local comments list
  final TextEditingController _commentController = TextEditingController();

  @override
  void initState() {
    super.initState();
    likeCount = widget.post.likes;
    postComments = List.from(widget.post.comments); // Copy initial comments
  }

  void _toggleLike() {
    setState(() {
      isLiked = !isLiked;
      likeCount = isLiked ? likeCount + 1 : likeCount - 1;
    });
  }

  // ========== COMMENT FUNCTIONALITY ==========
  void _showCommentDialog(BuildContext context) {
    showDialog(
      context: context,
      builder: (context) {
        return AlertDialog(
          title: const Text('Add Comment'),
          content: TextField(
            controller: _commentController,
            autofocus: true,
            decoration: const InputDecoration(
              hintText: 'Write your comment...',
              border: OutlineInputBorder(),
            ),
            maxLines: 3,
          ),
          actions: [
            TextButton(
              onPressed: () {
                _commentController.clear();
                Navigator.pop(context);
              },
              child: const Text('Cancel'),
            ),
            ElevatedButton(
              onPressed: () {
                _addComment(context);
                Navigator.pop(context);
              },
              child: const Text('Post'),
            ),
          ],
        );
      },
    );
  }

  void _addComment(BuildContext context) {
    if (_commentController.text.trim().isNotEmpty) {
      setState(() {
        postComments.add(_commentController.text.trim());
        _commentController.clear();
      });
      // Show success snackbar
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(
          content: Text('Comment added!'),
          duration: Duration(seconds: 2),
        ),
      );
    }
  }

  // ========== SEND MESSAGE FUNCTIONALITY ==========
  void _showSendOptions(BuildContext context) {
    showModalBottomSheet(
      context: context,
      shape: const RoundedRectangleBorder(
        borderRadius: BorderRadius.vertical(top: Radius.circular(20.0)),
      ),
      builder: (context) {
        return Container(
          padding: const EdgeInsets.all(20.0),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              const Text(
                'Send to',
                style: TextStyle(fontSize: 18.0, fontWeight: FontWeight.bold),
              ),
              const SizedBox(height: 10.0),

              // Search bar
              TextField(
                decoration: InputDecoration(
                  hintText: 'Search...',
                  prefixIcon: const Icon(Icons.search),
                  border: OutlineInputBorder(
                    borderRadius: BorderRadius.circular(10.0),
                  ),
                ),
              ),

              const SizedBox(height: 20.0),

              // User list to send to
              Expanded(
                child: ListView.builder(
                  shrinkWrap: true,
                  itemCount: DummyData.users.length,
                  itemBuilder: (context, index) {
                    final user = DummyData.users[index];
                    return ListTile(
                      leading: CircleAvatar(
                        backgroundImage: NetworkImage(user.profileImageUrl),
                      ),
                      title: Text(user.username),
                      trailing: IconButton(
                        icon: const Icon(Icons.send, color: Colors.blue),
                        onPressed: () {
                          _sendPostToUser(user, context);
                          Navigator.pop(context);
                        },
                      ),
                    );
                  },
                ),
              ),

              const SizedBox(height: 20.0),

              // Send as message
              SizedBox(
                width: double.infinity,
                child: ElevatedButton(
                  onPressed: () {
                    Navigator.pop(context);
                    _navigateToMessageScreen(context);
                  },
                  child: const Text('Send as Message'),
                ),
              ),
            ],
          ),
        );
      },
    );
  }

  void _sendPostToUser(User user, BuildContext context) {
    // Simulate sending post to user
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        content: Text('Post sent to ${user.username}'),
        duration: const Duration(seconds: 2),
        action: SnackBarAction(
          label: 'View',
          onPressed: () {
            _navigateToMessageScreen(context);
          },
        ),
      ),
    );
  }

  void _navigateToMessageScreen(BuildContext context) {
    // Navigate to message screen
    Navigator.push(
      context,
      MaterialPageRoute(builder: (context) => MessageScreen(post: widget.post)),
    );
  }

  // ========== VIEW ALL COMMENTS ==========
  void _showAllComments(BuildContext context) {
    showModalBottomSheet(
      context: context,
      isScrollControlled: true,
      shape: const RoundedRectangleBorder(
        borderRadius: BorderRadius.vertical(top: Radius.circular(20.0)),
      ),
      builder: (context) {
        return DraggableScrollableSheet(
          expand: false,
          initialChildSize: 0.7,
          maxChildSize: 0.9,
          minChildSize: 0.5,
          builder: (context, scrollController) {
            return Container(
              padding: const EdgeInsets.all(16.0),
              child: Column(
                children: [
                  // Header
                  Container(
                    width: 60.0,
                    height: 4.0,
                    decoration: BoxDecoration(
                      color: Colors.grey[300],
                      borderRadius: BorderRadius.circular(2.0),
                    ),
                  ),
                  const SizedBox(height: 10.0),
                  Text(
                    'Comments (${postComments.length})',
                    style: const TextStyle(
                      fontSize: 18.0,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                  const Divider(),

                  // Comments list
                  Expanded(
                    child: ListView.builder(
                      controller: scrollController,
                      itemCount: postComments.length,
                      itemBuilder: (context, index) {
                        return ListTile(
                          leading: const CircleAvatar(
                            backgroundColor: Colors.grey,
                            child: Icon(Icons.person, color: Colors.white),
                          ),
                          title: Text(
                            'User ${index + 1}',
                            style: const TextStyle(fontWeight: FontWeight.bold),
                          ),
                          subtitle: Text(postComments[index]),
                          trailing: Text(
                            '${index + 1}h',
                            style: TextStyle(
                              color: Colors.grey[600],
                              fontSize: 12.0,
                            ),
                          ),
                        );
                      },
                    ),
                  ),

                  // Add comment input
                  Padding(
                    padding: const EdgeInsets.only(top: 10.0),
                    child: Row(
                      children: [
                        Expanded(
                          child: TextField(
                            controller: _commentController,
                            decoration: InputDecoration(
                              hintText: 'Add a comment...',
                              border: OutlineInputBorder(
                                borderRadius: BorderRadius.circular(20.0),
                              ),
                              contentPadding: const EdgeInsets.symmetric(
                                horizontal: 15.0,
                                vertical: 10.0,
                              ),
                            ),
                          ),
                        ),
                        IconButton(
                          icon: const Icon(Icons.send, color: Colors.blue),
                          onPressed: () => _addComment(context),
                        ),
                      ],
                    ),
                  ),
                ],
              ),
            );
          },
        );
      },
    );
  }

  @override
  Widget build(BuildContext context) {
    return SafeContainer(
      margin: const EdgeInsets.only(bottom: 8.0), 
      color: const Color.fromARGB(255, 249, 249, 247), 
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          // User info row
          Padding(
            padding: const EdgeInsets.all(12.0),
            child: Row(
              children: [
                safeCircleAvatar(
                  widget.post.user.profileImageUrl,
                  radius: 20.0,
                ),
                const SizedBox(width: 12.0),
                Text(
                  widget.post.user.username,
                  style: const TextStyle(
                    fontSize: 14.0,
                    fontWeight: FontWeight.bold,
                  ),
                ),
                const Spacer(),
                IconButton(
                  icon: const Icon(Icons.more_vert),
                  onPressed: () {
                    _showPostOptions(context);
                  },
                  padding: EdgeInsets.zero,
                  constraints: const BoxConstraints(),
                ),
              ],
            ),
          ),

          // Post image
          SizedBox(
            height: 400.0,
            width: double.infinity,
            child: safeNetworkImage(
              widget.post.imageUrl,
              height: 400.0,
              fit: BoxFit.cover,
            ),
          ),

          // Action buttons
          Padding(
            padding: const EdgeInsets.symmetric(
              horizontal: 12.0,
              vertical: 8.0,
            ),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Row(
                  children: [
                    // Like button
                    IconButton(
                      icon: Icon(
                        isLiked ? Icons.favorite : Icons.favorite_border,
                        color: isLiked
                            ? Colors.red
                            : const Color.fromARGB(255, 7, 3, 3),
                      ),
                      onPressed: _toggleLike,
                      padding: const EdgeInsets.all(4.0),
                      constraints: const BoxConstraints(),
                    ),

                    // Comment button
                    IconButton(
                      icon: const Icon(Icons.comment_outlined),
                      onPressed: () {
                        _showCommentDialog(context);
                      },
                      padding: const EdgeInsets.all(4.0),
                      constraints: const BoxConstraints(),
                    ),

                    // Send button
                    IconButton(
                      icon: const Icon(Icons.send_outlined),
                      onPressed: () {
                        _showSendOptions(context);
                      },
                      padding: const EdgeInsets.all(4.0),
                      constraints: const BoxConstraints(),
                    ),

                    const Spacer(),

                    // Bookmark button
                    IconButton(
                      icon: const Icon(Icons.bookmark_border),
                      onPressed: () {},
                      padding: const EdgeInsets.all(4.0),
                      constraints: const BoxConstraints(),
                    ),
                  ],
                ),

                // Like count
                Padding(
                  padding: const EdgeInsets.only(left: 8.0, bottom: 4.0),
                  child: Text(
                    '$likeCount likes',
                    style: const TextStyle(
                      fontSize: 14.0,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                ),

                // Caption
                Padding(
                  padding: const EdgeInsets.only(left: 8.0, bottom: 4.0),
                  child: RichText(
                    text: TextSpan(
                      style: const TextStyle(
                        color: Color.fromARGB(255, 2, 1, 1), //black
                        fontSize: 14.0,
                      ),
                      children: [
                        TextSpan(
                          text: '${widget.post.user.username} ',
                          style: const TextStyle(fontWeight: FontWeight.bold),
                        ),
                        TextSpan(text: widget.post.caption),
                      ],
                    ),
                  ),
                ),

                // Comments preview - CLICKABLE
                GestureDetector(
                  onTap: () {
                    _showAllComments(context);
                  },
                  child: Padding(
                    padding: const EdgeInsets.only(left: 8.0, bottom: 4.0),
                    child: Text(
                      'View all ${postComments.length} comments',
                      style: const TextStyle(fontSize: 14.0, color: Color.fromARGB(255, 165, 158, 158)),
                    ),
                  ),
                ),

                // Timestamp
                Padding(
                  padding: const EdgeInsets.only(left: 8.0),
                  child: Text(
                    _getTimeAgo(widget.post.timestamp),
                    style: TextStyle(fontSize: 12.0, color: Colors.grey[500]),
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }

  void _showPostOptions(BuildContext context) {
    showModalBottomSheet(
      context: context,
      builder: (context) {
        return SafeArea(
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              ListTile(
                leading: const Icon(Icons.report, color: Colors.red),
                title: const Text('Report'),
                onTap: () {
                  Navigator.pop(context);
                  _showReportDialog(context);
                },
              ),
              ListTile(
                leading: const Icon(Icons.copy),
                title: const Text('Copy Link'),
                onTap: () {
                  Navigator.pop(context);
                  _copyPostLink(context);
                },
              ),
              ListTile(
                leading: const Icon(Icons.share),
                title: const Text('Share to...'),
                onTap: () {
                  Navigator.pop(context);
                  _showSendOptions(context);
                },
              ),
              ListTile(
                leading: const Icon(Icons.cancel),
                title: const Text('Cancel'),
                onTap: () => Navigator.pop(context),
              ),
            ],
          ),
        );
      },
    );
  }

  void _showReportDialog(BuildContext context) {
    showDialog(
      context: context,
      builder: (context) => AlertDialog(
        title: const Text('Report Post'),
        content: const Text('Why are you reporting this post?'),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(context),
            child: const Text('Cancel'),
          ),
          ElevatedButton(
            onPressed: () {
              Navigator.pop(context);
              ScaffoldMessenger.of(
                context,
              ).showSnackBar(const SnackBar(content: Text('Post reported')));
            },
            child: const Text('Report'),
          ),
        ],
      ),
    );
  }

  void _copyPostLink(BuildContext context) {
    ScaffoldMessenger.of(
      context,
    ).showSnackBar(const SnackBar(content: Text('Link copied to clipboard')));
  }

  String _getTimeAgo(DateTime timestamp) {
    final duration = DateTime.now().difference(timestamp);

    if (duration.inMinutes < 60) {
      return '${duration.inMinutes}m ago';
    } else if (duration.inHours < 24) {
      return '${duration.inHours}h ago';
    } else {
      return '${duration.inDays}d ago';
    }
  }
}

// ========== MESSAGE SCREEN ==========
class MessageScreen extends StatelessWidget {
  final Post post;

  const MessageScreen({super.key, required this.post});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Messages'),
        actions: [
          IconButton(icon: const Icon(Icons.video_call), onPressed: () {}),
          IconButton(icon: const Icon(Icons.info_outline), onPressed: () {}),
        ],
      ),
      body: Column(
        children: [
          // Post preview
          Container(
            padding: const EdgeInsets.all(12.0),
            child: Row(
              children: [
                // Post image
                Container(
                  width: 60.0,
                  height: 60.0,
                  decoration: BoxDecoration(
                    borderRadius: BorderRadius.circular(8.0),
                    image: DecorationImage(
                      image: NetworkImage(post.imageUrl),
                      fit: BoxFit.cover,
                    ),
                  ),
                ),
                const SizedBox(width: 12.0),
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      const Text(
                        'You shared a post',
                        style: TextStyle(
                          fontSize: 14.0,
                          color: Color.fromARGB(255, 209, 21, 21),
                        ),
                      ),
                      Text(
                        'Tap to view',
                        style: TextStyle(
                          fontSize: 12.0,
                          color: Colors.grey[400],
                        ),
                      ),
                    ],
                  ),
                ),
              ],
            ),
          ),

          const Divider(),

          // Messages list
          Expanded(
            child: ListView.builder(
              padding: const EdgeInsets.all(16.0),
              itemCount: 10,
              itemBuilder: (context, index) {
                bool isMe = index % 2 == 0;
                return Row(
                  mainAxisAlignment: isMe
                      ? MainAxisAlignment.end
                      : MainAxisAlignment.start,
                  children: [
                    if (!isMe)
                      CircleAvatar(
                        backgroundImage: NetworkImage(
                          post.user.profileImageUrl,
                        ),
                        radius: 16.0,
                      ),
                    Container(
                      margin: const EdgeInsets.all(8.0),
                      padding: const EdgeInsets.all(12.0),
                      decoration: BoxDecoration(
                        color: isMe ? Colors.blue : Colors.grey[200],
                        borderRadius: BorderRadius.circular(20.0),
                      ),
                      child: Text(
                        'Message $index ${isMe ? '(You)' : ''}',
                        style: TextStyle(
                          color: isMe ? Colors.white : Colors.black,
                        ),
                      ),
                    ),
                    if (isMe)
                      const CircleAvatar(
                        backgroundColor: Colors.green,
                        radius: 8.0,
                        child: Icon(
                          Icons.check,
                          size: 10.0,
                          color: Colors.white,     
                        ),
                      ),
                  ],
                );
              },
            ),
          ),

          // Message input
          Container(
            padding: const EdgeInsets.all(12.0),
            decoration: const BoxDecoration(
              border: Border(
                top: BorderSide(color: Color.fromARGB(255, 75, 34, 165)),
              ),
            ),
            child: Row(
              children: [
                IconButton(
                  icon: const Icon(Icons.add_circle_outline),
                  onPressed: () {},
                ),
                Expanded(
                  child: TextField(
                    decoration: InputDecoration(
                      hintText: 'Message...',
                      border: OutlineInputBorder(
                        borderRadius: BorderRadius.circular(20.0),
                      ),
                      contentPadding: const EdgeInsets.symmetric(
                        horizontal: 15.0,
                        vertical: 10.0,
                      ),
                    ),
                  ),
                ),
                IconButton(
                  icon: const Icon(Icons.camera_alt),
                  onPressed: () {},
                ),
                IconButton(icon: const Icon(Icons.mic), onPressed: () {}),
                IconButton(
                  icon: const Icon(Icons.send, color: Colors.blue),
                  onPressed: () {},
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}
