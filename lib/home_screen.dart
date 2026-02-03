import 'package:flutter/material.dart';
import 'widgets/post_item.dart';
import 'models/dummy_data.dart';

class HomeScreen extends StatelessWidget {
  const HomeScreen({super.key});

  
  
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        backgroundColor: const Color.fromARGB(255, 4, 3, 3),
        elevation: 0.5,
        title: Row(
          children: [
            // FIXED: Replaced missing asset with text
            const Text(
              'Instagram',
              style: TextStyle(
                fontSize: 24.0,
                fontWeight: FontWeight.bold,
                color: Color.fromARGB(255, 230, 224, 224),
                fontFamily: 'Instagram', // Optional Instagram-like font
                letterSpacing: -0.5,
              ),
            ),
            const Spacer(),
            IconButton(
              icon: const Icon(Icons.add_box_outlined, color: Color.fromARGB(255, 252, 251, 251)),
              onPressed: () {},
            ),
            IconButton(
              icon: const Icon(Icons.favorite_border, color: Color.fromARGB(255, 255, 252, 252)),
              onPressed: () {},
            ),
            IconButton(
              icon: const Icon(Icons.send_outlined, color: Color.fromARGB(255, 249, 247, 247)),
              onPressed: () {},
            ),
          ],
        ),
      ),
      body: Column(
        children: [
          // Stories Section - FIXED FOR IMPELLER
          Container(
            height: 130.0,
            color: const Color.fromARGB(255, 10, 10, 10),  
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                // Stories label
                const Padding(
                  padding: EdgeInsets.only(left: 16.0, top: 8.0, bottom: 8.0),
                  child: Text(
                    'Stories',
                    style: TextStyle(
                      fontSize: 17.0,
                      fontWeight: FontWeight.bold,
                      color: Color.fromARGB(255, 251, 249, 249),
                    ),
                  ),
                ),
                
                // Horizontal stories list
                Expanded(
                  child: ListView.builder(
                    scrollDirection: Axis.horizontal,
                    physics: const BouncingScrollPhysics(),
                    padding: const EdgeInsets.symmetric(horizontal: 8.0),
                    itemCount: DummyData.stories.length,
                    itemBuilder: (context, index) {
                      return Container(
                        width: 80.0, // Fixed width for scrolling
                        margin: const EdgeInsets.symmetric(horizontal: 6.0),
                        child: Column(
                          children: [
                            // Story circle - SIMPLIFIED for Impeller
                            Container(
                              width: 70.0,
                              height: 70.0,
                              decoration: BoxDecoration(
                                shape: BoxShape.circle,
                                color: const Color.fromARGB(255, 0, 0, 0), // Solid color, no gradient
                                border: Border.all(
                                  color: const Color.fromARGB(255, 0, 255, 68),
                                  width: 1.5,
                                ),
                              ),
                              child: Padding(
                                padding: const EdgeInsets.all(3.0),
                                child: Container(
                                  decoration: const BoxDecoration(
                                    shape: BoxShape.circle, 
                                    color: Color.fromARGB(255, 250, 250, 248),  
                                  ),
                                  child: ClipOval(
                                    child: Image.network(
                                      DummyData.stories[index].user.profileImageUrl,
                                      width: 60.0,
                                      height: 60.0,
                                      fit: BoxFit.cover,
                                      errorBuilder: (context, error, stackTrace) {
                                        return const Icon(
                                          Icons.person,
                                          size: 30.0,
                                          color: Color.fromARGB(255, 232, 228, 228),
                                        );
                                      },
                                    ),
                                  ),
                                ),
                              ),
                            ),
                            const SizedBox(height: 4.0),
                            // Username
                            Text(
                              DummyData.stories[index].user.username,
                              textAlign: TextAlign.center,
                              overflow: TextOverflow.ellipsis,
                              maxLines: 1,
                              style: const TextStyle(
                                fontSize: 12.0,
                                color: Color.fromARGB(255, 247, 244, 244),
                                fontWeight: FontWeight.w500,
                              ),
                            ),
                          ],
                        ),
                      );
                    },
                  ),
                ),
              ],
            ),
          ),
          
          // Divider
          Container(
            height: 1.0,
            color: const Color.fromARGB(255, 31, 8, 8),//white
          ),
          
          // Posts Section
          Expanded(
            child: RefreshIndicator(
              onRefresh: () async {
                // Simulate refresh
                await Future.delayed(const Duration(seconds: 1));
              },
              child: ListView.builder(
                padding: const EdgeInsets.only(top: 8.0),
                itemCount: DummyData.posts.length,
                itemBuilder: (context, index) {
                  return PostItem(post: DummyData.posts[index]);
                },
              ),
            ),
          ),
        ],
      ),
      
      // Bottom Navigation Bar
      bottomNavigationBar: BottomNavigationBar(
        type: BottomNavigationBarType.fixed,
        showSelectedLabels: false,
        showUnselectedLabels: false,
        backgroundColor: const Color.fromARGB(255, 17, 1, 1),
        items: const [
          BottomNavigationBarItem(
            icon: Icon(Icons.home_filled, size: 28.0, color: Color.fromARGB(255, 255, 254, 254)),
            label: 'Home',
          ),
          BottomNavigationBarItem(
            icon: Icon(Icons.search, size: 28.0, color: Color.fromARGB(255, 248, 243, 243)),
            label: 'Search',
          ),
          BottomNavigationBarItem(
            icon: Icon(Icons.video_library_outlined, size: 28.0, color: Color.fromARGB(255, 252, 250, 250)),
            label: 'Reels',
          ),
          BottomNavigationBarItem(
            icon: Icon(Icons.shopping_bag_outlined, size: 28.0, color: Color.fromARGB(255, 250, 249, 249)),
            label: 'Shop',
          ),
          BottomNavigationBarItem(
            icon: CircleAvatar(
              radius: 14.0,
              backgroundImage: NetworkImage('https://picsum.photos/seed/1/200'),
            ),
            label: 'Profile',
          ),
        ],
      ),
    );
  }
}