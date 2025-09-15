import 'package:flutter/material.dart';

class ProfilePage extends StatelessWidget {
const ProfilePage({super.key});

@override
Widget build(BuildContext context) {
  return ListView(
  children: [
    const SizedBox(height: 20),
    // صورة البروفايل
    const CircleAvatar(
      radius: 40,
      backgroundImage: AssetImage('images/1.jpg'),
    ),
    const SizedBox(height: 10),
    const Center(
      child: Text(
        'أبرار شمسان ',
        style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
      ),
    ),
    const SizedBox(height: 5),
    const Center(
      child: Text('Flutter Developer Abrar shamsan'),
    ),
    const SizedBox(height: 10),
    // أرقام البروفايل
    Row(
      mainAxisAlignment: MainAxisAlignment.spaceEvenly,
      children: const [
        Column(children: [
          Text('12', style: TextStyle(fontWeight: FontWeight.bold)),
          Text('Posts'),
        ]),
        Column(children: [
          Text('340', style: TextStyle(fontWeight: FontWeight.bold)),
          Text('Followers'),
        ]),
        Column(children: [
          Text('280', style: TextStyle(fontWeight: FontWeight.bold)),
          Text('Following'),
        ]),
      ],
    ),
    const SizedBox(height: 15),
    Center(
      child: ElevatedButton(
        onPressed: () {},
        child: const Text('Edit Profile'),
      ),
    ),
    const Divider(),
    // شبكة الصور
    GridView.builder(
      shrinkWrap: true,
      physics: const NeverScrollableScrollPhysics(),
      gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
        crossAxisCount: 3, // 3 صور في الصف
        crossAxisSpacing: 2,
        mainAxisSpacing: 2,
      ),
      itemCount: 8,
      itemBuilder: (context, index) {
        return Image.asset('images/${index + 1}.jpg', fit: BoxFit.cover);
      },
    ),
  ],
  );
}
}

