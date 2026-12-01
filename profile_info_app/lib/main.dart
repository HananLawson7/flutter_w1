import 'package:flutter/material.dart';

// Mini Project: Personal Info App (static screen)
// Shows profile photo, name, skills and contact info.
// EDIT the values in the "EDIT ME" section below before submitting.
void main() {
  runApp(const PersonalInfoApp());
}

// ---------------- EDIT ME ----------------
const String kName = 'Hanan';
const String kRole = 'B.E. Computer Science & Engineering Student';
const List<String> kSkills = [
  'Dart',
  'Flutter',
  'Java',
  'Python',
  'SQL',
  'Machine Learning',
  'Web Development',
];
const String kEmail = 'your.email@example.com';
const String kPhone = '+91 00000 00000';
const String kLocation = 'Chennai, Tamil Nadu';
// -----------------------------------------

class PersonalInfoApp extends StatelessWidget {
  const PersonalInfoApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'Personal Info',
      theme: ThemeData(
        colorScheme: ColorScheme.fromSeed(seedColor: Colors.deepPurple),
        useMaterial3: true,
      ),
      home: const PersonalInfoScreen(),
    );
  }
}

class PersonalInfoScreen extends StatelessWidget {
  const PersonalInfoScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.grey.shade100,
      appBar: AppBar(
        title: const Text('Personal Info'),
        centerTitle: true,
        backgroundColor: Colors.deepPurple,
        foregroundColor: Colors.white,
      ),
      body: SingleChildScrollView(
        child: Center(
          // Limits width on tablets/web so the layout stays neat (responsive).
          child: ConstrainedBox(
            constraints: const BoxConstraints(maxWidth: 600),
            child: Column(
              children: [
                _header(),
                const SizedBox(height: 16),
                _skillsCard(),
                const SizedBox(height: 16),
                _contactCard(),
                const SizedBox(height: 24),
              ],
            ),
          ),
        ),
      ),
    );
  }

  Widget _header() {
    return Container(
      width: double.infinity,
      padding: const EdgeInsets.symmetric(vertical: 30, horizontal: 16),
      decoration: const BoxDecoration(
        color: Colors.deepPurple,
        borderRadius: BorderRadius.only(
          bottomLeft: Radius.circular(30),
          bottomRight: Radius.circular(30),
        ),
      ),
      child: Column(
        children: [
          // Profile photo. To use your own photo: add assets/profile.jpg,
          // declare it in pubspec.yaml and use
          // backgroundImage: AssetImage('assets/profile.jpg') instead of child.
          const CircleAvatar(
            radius: 60,
            backgroundColor: Colors.white,
            child: Icon(Icons.person, size: 70, color: Colors.deepPurple),
          ),
          const SizedBox(height: 14),
          const Text(
            kName,
            style: TextStyle(
                fontSize: 28, fontWeight: FontWeight.bold, color: Colors.white),
          ),
          const SizedBox(height: 4),
          const Text(
            kRole,
            textAlign: TextAlign.center,
            style: TextStyle(fontSize: 15, color: Colors.white70),
          ),
        ],
      ),
    );
  }

  Widget _skillsCard() {
    return Card(
      margin: const EdgeInsets.symmetric(horizontal: 16),
      child: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            const Text('Skills',
                style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold)),
            const SizedBox(height: 12),
            Wrap(
              spacing: 8,
              runSpacing: 8,
              children: kSkills
                  .map((s) => Chip(
                        label: Text(s),
                        backgroundColor: Colors.deepPurple.shade50,
                      ))
                  .toList(),
            ),
          ],
        ),
      ),
    );
  }

  Widget _contactCard() {
    return const Card(
      margin: EdgeInsets.symmetric(horizontal: 16),
      child: Padding(
        padding: EdgeInsets.symmetric(vertical: 8),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Padding(
              padding: EdgeInsets.fromLTRB(16, 8, 16, 0),
              child: Text('Contact',
                  style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold)),
            ),
            ListTile(
              leading: Icon(Icons.email, color: Colors.deepPurple),
              title: Text(kEmail),
            ),
            ListTile(
              leading: Icon(Icons.phone, color: Colors.deepPurple),
              title: Text(kPhone),
            ),
            ListTile(
              leading: Icon(Icons.location_on, color: Colors.deepPurple),
              title: Text(kLocation),
            ),
          ],
        ),
      ),
    );
  }
}