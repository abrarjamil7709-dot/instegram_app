import 'package:flutter/material.dart';
import 'package:instagram/StoriesWidget.dart';
import 'package:instagram/PostWidget.dart';
import 'package:instagram/ProfilePage.dart';

class HomePage extends StatefulWidget {
const HomePage({super.key});

@override
State<HomePage> createState() => _HomePageState();
}

class _HomePageState extends State<HomePage> {
int _selectedIndex = 0;

final List<Widget> _pages = [
// الصفحة الرئيسية
ListView(
children: const [
StoriesWidget(),
PostWidget(imageIndex: 1),
PostWidget(imageIndex: 2),
PostWidget(imageIndex: 3),
PostWidget(imageIndex: 4),
PostWidget(imageIndex: 5),
PostWidget(imageIndex: 6),
PostWidget(imageIndex: 7),
PostWidget(imageIndex: 8),
],
),
const Center(child: Text('Search Page')),
const Center(child: Text('Reels Page')),
const Center(child: Text('Shop Page')),
const ProfilePage(), // صفحة البروفايل
];

void _onItemTapped(int index) {
setState(() {
_selectedIndex = index;
});
}

@override
Widget build(BuildContext context) {
return Scaffold(
appBar: AppBar(
backgroundColor: Colors.white,
elevation: 1,
title: const Text(
'Instagram',
style: TextStyle(
color: Colors.black,
fontFamily: 'Billabong',
fontSize: 32,
),
),
actions: [
IconButton(
icon: const Icon(Icons.add_box_outlined, color: Colors.black),
onPressed: () {},
),
IconButton(
icon: const Icon(Icons.favorite_border, color: Colors.black),
onPressed: () {},
),
IconButton(
icon: const Icon(Icons.chat_bubble_outline, color: Colors.black),
onPressed: () {},
),
],
),
body: _pages[_selectedIndex],
bottomNavigationBar: BottomNavigationBar(
currentIndex: _selectedIndex,
onTap: _onItemTapped,
type: BottomNavigationBarType.fixed,



selectedItemColor: Colors.black,
unselectedItemColor: Colors.grey,
items: const [
BottomNavigationBarItem(icon: Icon(Icons.home), label: 'Home'),
BottomNavigationBarItem(icon: Icon(Icons.search), label: 'Search'),
BottomNavigationBarItem(icon: Icon(Icons.video_collection), label: 'Reels'),
BottomNavigationBarItem(icon: Icon(Icons.shopping_bag), label: 'Shop'),
BottomNavigationBarItem(icon: Icon(Icons.person), label: 'Profile'),
],
),
);
}
}

