import 'package:flutter/material.dart';
import '../models/dummy_data.dart';
import '../helpers/safe_widgets.dart';

class StoryItem extends StatelessWidget {
  final Story story;

  const StoryItem({super.key, required this.story});

  @override
  Widget build(BuildContext context) {
    return SafeContainer(
      margin: const EdgeInsets.symmetric(horizontal: 8.0),
      child: Column(
        children: [
          // Story circle without gradient
          Container(
            width: 70.0,
            height: 70.0,
            decoration: const BoxDecoration(
              shape: BoxShape.circle,
              color: Color.fromARGB(255, 6, 244, 54), // Solid color only
            ),
            child: Padding(
              padding: const EdgeInsets.all(3.0),
              child: Container(
                decoration: const BoxDecoration(
                  shape: BoxShape.circle,
                  color: Color.fromARGB(255, 253, 254, 255), 
                ),
                child: ClipOval(
                  child: Image.network(
                    story.user.profileImageUrl,
                    width: 64.0,
                    height: 64.0,
                    fit: BoxFit.cover,
                    filterQuality: FilterQuality.low,
                    errorBuilder: (context, error, stackTrace) {
                      return const Icon(Icons.person, size: 30.0);
                    },
                  ),
                ),
              ),
            ),
          ),
          const SizedBox(height: 4.0),
          // Username
          SizedBox(
            width: 70.0,
            child: Text(
              story.user.username,
              textAlign: TextAlign.center,
              overflow: TextOverflow.ellipsis,
              style: const TextStyle(
                fontSize: 12.0,
                fontWeight: FontWeight.w500,
              ),
            ),
          ),
        ],
      ),
    );
  }
}
