import 'package:flutter/material.dart';

void main() {
  runApp(const Study());
}

class Study extends StatelessWidget {
  const Study({super.key});

  @override
  Widget build(BuildContext context) {
    return SingleChildScrollView(
      child: Container(
        height: MediaQuery.of(context).size.height,
        padding: const EdgeInsets.all(16),
        decoration: const BoxDecoration(
          gradient: LinearGradient(
            colors: [Color(0xFFFFE4EC), Color(0xFFFFC1D6)],
            begin: Alignment.topCenter,
            end: Alignment.bottomCenter,
          ),
        ),
        child: Column(
          children: [
            const SizedBox(height: 20),
            const Text(
              'การศึกษา',
              style: TextStyle(
                fontSize: 28,
                fontWeight: FontWeight.bold,
                color: Color(0xFFD81B60),
              ),
            ),
            const SizedBox(height: 20),

            _buildEducationCard(
              icon: Icons.school,
              title: 'มัธยม',
              subtitle: 'โรงเรียนถามรานุกูล',
            ),

            _buildEducationCard(
              icon: Icons.school_outlined,
              title: 'ปวช.',
              subtitle: 'วิทยาลัยเทคนิคสมุทรสงคราม',
            ),

            _buildEducationCard(
              icon: Icons.school_outlined,
              title: 'ปวส.',
              subtitle: 'วิทยาลัยเทคนิคสมุทรสงคราม',
            ),

            _buildEducationCard(
              icon: Icons.account_balance,
              title: 'มหาวิทยาลัย',
              subtitle: 'เทคโนโลยีราชมงคลธัญบุรี',
            ),
          ],
        ),
      ),
    );
  }

  static Widget _buildEducationCard({
    required IconData icon,
    required String title,
    required String subtitle,
  }) {
    return Card(
      elevation: 6,
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
      color: Colors.white,
      margin: const EdgeInsets.symmetric(vertical: 10),
      child: ListTile(
        leading: CircleAvatar(
          radius: 26,
          backgroundColor: const Color(0xFFF8BBD0),
          child: Icon(icon, color: Colors.white, size: 28),
        ),
        title: Text(
          title,
          style: const TextStyle(
            fontSize: 20,
            fontWeight: FontWeight.bold,
            color: Color(0xFFD81B60),
          ),
        ),
        subtitle: Text(
          subtitle,
          style: const TextStyle(fontSize: 16, color: Colors.black87),
        ),
      ),
    );
  }
}
