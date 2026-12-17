import 'package:flutter/material.dart';
class ProfilePage extends StatefulWidget {
  const ProfilePage({super.key});

  @override
  State<ProfilePage> createState() => _ProfilePageState();
}

class _ProfilePageState extends State<ProfilePage> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,

      appBar: AppBar(
        title: const Text('About Me'),
        centerTitle: true,
        backgroundColor: Colors.green[200],
        leading: const Icon(Icons.home),
        actions: [
          IconButton(
            onPressed: () {},
            icon: const Icon(Icons.search),
          ),
          IconButton(
            onPressed: () {},
            icon: const Icon(Icons.security_rounded),
          ),
        ],
        shape: const RoundedRectangleBorder(
          borderRadius: BorderRadius.vertical(
            bottom: Radius.circular(30),
          ),
        ),
        elevation: 30,
      ),

      body: SingleChildScrollView(
        padding: const EdgeInsets.symmetric(
          horizontal: 29,
          vertical: 8,
        ),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Center(
              child: Column(
                children: [
                  const CircleAvatar(
                    radius: 55,
                    backgroundImage: AssetImage(
           'assets/images/fouza.jpeg',
                    ),
                  ),
                  const SizedBox(height: 18),
                  const Text(
                    'FOUZA SHIRIN',
                    style: TextStyle(
                      fontSize: 22,
                      fontWeight: FontWeight.w700,
                    ),
                  ),
                  const SizedBox(
                    height: 40,
                    width: 80,
                    child: Divider(
                      thickness: 2,
                      color: Colors.greenAccent,
                    ),
                  ),
                  const Text(
                    'Intern at DEWROUTE',
                    style: TextStyle(
                      fontSize: 19,
                      fontWeight: FontWeight.w600,
                    ),
                  ),
                  const SizedBox(height: 28),
        const Text(
         'ABOUT',
         style: TextStyle(
         fontSize: 18,
          fontWeight: FontWeight.bold,
                    ),
                  ),
                  const SizedBox(height: 10),
                  const Text(
                    'I am currently pursuing Software Engineering at DewRoute. '
                    'I am at the beginning of my journey into the world of technology, '
                    'exploring new concepts, learning new skills, and discovering '
                    'my passion for development. I love creativity, designing, coding, '
                    'and trying new things. I believe every small step brings me '
                    'closer to something bigger.',
                  ),
                ],
              ),
            ),

            const SizedBox(height: 20),

            const Align(
              alignment: Alignment.centerLeft,
              child: Text(
                'My Skills',
                style: TextStyle(
                  fontSize: 20,
                  fontWeight: FontWeight.bold,
                ),
              ),
            ),

            const SizedBox(height: 10),

            const Wrap(
              spacing: 10,
              runSpacing: 10,
              children: [
                Chip(label: Text('C')),
                Chip(label: Text('HTML & CSS')),
                Chip(label: Text('Flutter')),
                Chip(label: Text('Dart')),
              ],
            ),
          ],
        ),
      ),
    );
  }
}
