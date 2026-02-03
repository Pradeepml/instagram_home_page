class User {
  final String id;
  final String username;
  final String profileImageUrl;
  
  User({
    required this.id,
    required this.username,
    required this.profileImageUrl,
  });
}

class Story {
  final String id;
  final User user;
  
  Story({
    required this.id,
    required this.user,
  });
}

class Post {
  final String id;
  final User user;
  final String imageUrl;
  final String caption;
  final int likes;
  final List<String> comments;
  final DateTime timestamp;
  
  Post({
    required this.id,
    required this.user,
    required this.imageUrl,
    required this.caption,
    required this.likes,
    required this.comments,
    required this.timestamp,
  });
}

// Static Dummy Data
class DummyData {
  static final List<User> users = [
    User(id: '1', username: 'pradeep_06', profileImageUrl: 'https://picsum.photos/seed/1/200'),
    User(id: '2', username: 'uday_kiran', profileImageUrl: 'https://picsum.photos/seed/2/200'),
    User(id: '3', username: 'dhanush_09', profileImageUrl: 'https://picsum.photos/seed/3/200'),
    User(id: '4', username: 'kumar_08', profileImageUrl: 'https://picsum.photos/seed/4/200'),
    User(id: '5', username: 'shravan_67', profileImageUrl: 'https://picsum.photos/seed/5/200'),
    User(id: '6', username: 'dhoni', profileImageUrl: 'https://picsum.photos/seed/6/200'),
    User(id: '7', username: 'bmw', profileImageUrl: 'https://picsum.photos/seed/7/200'),
    User(id: '8', username: 'tata_ipl', profileImageUrl: 'https://picsum.photos/seed/8/200'),
     User(id: '9', username: 'shravan_67', profileImageUrl: 'https://picsum.photos/seed/5/200'),
    User(id: '10', username: 'dhoni', profileImageUrl: 'https://picsum.photos/seed/6/200'),
    User(id: '11', username: 'bmw', profileImageUrl: 'https://picsum.photos/seed/7/200'),
    User(id: '12', username: 'tata_ipl', profileImageUrl: 'https://picsum.photos/seed/8/200'),
  ];
  
  static final List<Story> stories = users.map((user) {
    return Story(id: user.id, user: user);
  }).toList();
  
  static final List<Post> posts = [
    Post(
      id: '1',
      user: users[0],
      imageUrl: 'https://picsum.photos/seed/captaincool/500/600',
      caption: 'Beautiful day at the mountain! ☀️🌊 #vacation #summer',
      likes: 245,
      comments: ['Looking great!', 'Wish I was there!'],
      timestamp: DateTime.now().subtract(const Duration(hours: 2)),
    ),
    Post(
      id: '2',
      user: users[1],
      imageUrl: 'https://picsum.photos/seed/bmwm4/500/600',
      caption: 'Morning coffee and code ☕️💻 #developerlife',
      likes: 189,
      comments: ['Same here!', 'What are you building?'],
      timestamp: DateTime.now().subtract(const Duration(hours: 5)),
    ),
    Post(
      id: '3',
      user: users[2],
      imageUrl: 'https://picsum.photos/seed/post3/500/600',
      caption: 'Weekend hiking adventures 🏞️ #nature #outdoors',
      likes: 312,
      comments: ['Great view!', 'Where is this?'],
      timestamp: DateTime.now().subtract(const Duration(days: 1)),
    ),
    Post(
      id: '4',
      user: users[3],
      imageUrl: 'https://picsum.photos/seed/post4/500/600',
      caption: 'Delicious homemade pizza night! 🍕 #foodie',
      likes: 156,
      comments: ['Recipe please!', 'Looks amazing!'],
      timestamp: DateTime.now().subtract(const Duration(days: 2)),
    ),
    Post(
      id: '5',
      user: users[4],
      imageUrl: 'https://picsum.photos/seed/post5/500/600',
      caption: 'Working on new Flutter projects 📱 #flutterdev',
      likes: 278,
      comments: ['Nice work!', 'Share the code?'],
      timestamp: DateTime.now().subtract(const Duration(days: 3)),
    ),
    Post(
    id: '6',
      user: users[5],
      imageUrl: 'https://picsum.photos/seed/post6/500/600',
      caption: 'Sunset vibes 🌅 #relaxation',
      likes: 340,
      comments: ['So peaceful!', 'Beautiful colors!'],
      timestamp: DateTime.now().subtract(const Duration(hours: 10)),
    ),
    Post(
      id: '7',
      user: users[6],
      imageUrl: 'https://picsum.photos/seed/post7/500/600',
      caption: 'City lights at night 🌃 #urbanlife',
      likes: 412,
      comments: ['Stunning view!', 'Where is this?'],
      timestamp: DateTime.now().subtract(const Duration(hours: 8)),
    ),
    Post(
      id: '8',
      user: users[7],
      imageUrl: 'https://picsum.photos/seed/post8/500/600',
      caption: 'Beach day fun! 🏖️ #summerdays',
      likes: 290,
      comments: ['Wish I was there!', 'Looks fun!'],
      timestamp: DateTime.now().subtract(const Duration(days: 1, hours: 3)),
    ),
  ];
}