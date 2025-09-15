import 'package:flutter/material.dart';

class PostWidget extends StatelessWidget {
final int imageIndex;

const PostWidget({super.key, required this.imageIndex});

@override
Widget build(BuildContext context) {
  return Column(
  crossAxisAlignment: CrossAxisAlignment.start,
  children: [
    ListTile(
      leading: const CircleAvatar(
        backgroundImage: AssetImage('images/1.jpg'),
      ),
      title: const Text(
        'user name',
        style: TextStyle(fontWeight: FontWeight.bold),
      ),
      trailing: const Icon(Icons.more_horiz),
    ),
    // الصورة الرئيسية
    Image.asset(
      'images/$imageIndex.jpg',
      fit: BoxFit.cover,
    ),
    // أزرار التفاعل
    Padding(
      padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 5),
      child: Row(
        children: const [
          Icon(Icons.favorite_border),
          SizedBox(width: 15),
          Icon(Icons.chat_bubble_outline),
          SizedBox(width: 15),
          Icon(Icons.send),
          Spacer(),
          Icon(Icons.bookmark_border),
        ],
      ),
    ),

    const Padding(
      padding: EdgeInsets.symmetric(horizontal: 8),
      child: Text('Liked by user1 and others'),
    ),
    const SizedBox(height: 10),
  ],
  );
}
}

