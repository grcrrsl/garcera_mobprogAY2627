import 'package:flutter/material.dart';
import '../widgets/post_card.dart';

class NewsFeedScreen extends StatelessWidget {
  const NewsFeedScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return ListView(
      children: const [
        PostCard(
          userName: 'Roselle Garcera',
          postContent: 'Kamusta',
          numOfLikes: 100,
          date: 'October 11',
        ),

        PostCard(
          userName: 'Roben Juanatas',
          postContent: 'Kicking off the holiday season with JCpEP-NCR!',
          numOfLikes: 200,
          hasImage: true,
          date: 'December 2',
          imageSource: 'assets/images/owl.jpg',
          isNetworkImage: false,
        ),

        PostCard(
          userName: 'Kholoe Balallo',
          postContent: 'Enjoying my day!',
          numOfLikes: 150,
          date: 'November 20',
        ),

        PostCard(
          userName: 'Karel Santos',
          postContent: 'Keep moving forward.',
          numOfLikes: 250,
          hasImage: true,
          date: 'November 19',
        ),

        PostCard(
          userName: 'Cyrus Robles',
          postContent: 'Life is beautiful.',
          numOfLikes: 300,
          date: 'November 18',
        ),

        PostCard(
          userName: 'Angela Sapno',
          postContent: 'Have a wonderful day!',
          numOfLikes: 180,
          date: 'November 18',
        ),

        PostCard(
          userName: 'Anne Umali',
          postContent: 'Embrace the journey.',
          numOfLikes: 220,
          hasImage: true,
          date: 'November 17',
        ),

        PostCard(
          userName: 'John Reyes',
          postContent: 'Stay positive!',
          numOfLikes: 120,
          date: 'November 16',
        ),

        PostCard(
          userName: 'Sofia Garcia',
          postContent: 'Believe in yourself.',
          numOfLikes: 190,
          date: 'November 15',
        ),

        PostCard(
          userName: 'Mark Lopez',
          postContent: 'Chasing dreams.',
          numOfLikes: 210,
          hasImage: true,
          date: 'November 14',
        ),

        PostCard(
          userName: 'Ella Flores',
          postContent: 'Another day, another blessing.',
          numOfLikes: 350,
          hasImage: true,
          date: 'November 13',
        ),
      ],
    );
  }
}
