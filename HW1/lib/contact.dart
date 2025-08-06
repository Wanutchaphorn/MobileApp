import 'package:flutter/material.dart';

void main() {
  runApp(const Contact());
}

class Contact extends StatelessWidget {
  const Contact({super.key});

  @override
  Widget build(BuildContext context) {
    final contactItems = [
      {
        'icon': Icons.facebook,
        'title': 'Facebook',
        'subtitle': 'Wanutchaphorn Thongkham',
        'color': Colors.indigo
      },
      {
        'icon': Icons.camera_alt,
        'title': 'Instagram',
        'subtitle': '_w_fah_w_',
        'color': Colors.purple
      },
      {
        'icon': Icons.phone,
        'title': 'Phone',
        'subtitle': '091-871-6674',
        'color': Colors.deepPurple
      },
      {
        'icon': Icons.email,
        'title': 'Email',
        'subtitle': 'fah.thongkham@gmail.com',
        'color': Colors.purpleAccent
      },
    ];

    return SingleChildScrollView(
      child: Container(
        height: MediaQuery.of(context).size.height, 
        padding: const EdgeInsets.all(16),
        decoration: const BoxDecoration(
          gradient: LinearGradient(
            colors: [Color(0xFFF3E5F5), Color(0xFFE1BEE7)],
            begin: Alignment.topCenter,
            end: Alignment.bottomCenter,
          ),
        ),
        child: Column(
          children: [
            const SizedBox(height: 20),
            const Text(
              'ติดต่อฉัน',
              style: TextStyle(
                fontSize: 28,
                fontWeight: FontWeight.bold,
                color: Color(0xFF6A1B9A),
              ),
            ),
            const SizedBox(height: 20),


            for (var item in contactItems)
              FractionallySizedBox(
                widthFactor: 0.9, 
                child: Card(
                  elevation: 6,
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(16),
                  ),
                  color: Colors.white,
                  margin: const EdgeInsets.symmetric(vertical: 8),
                  child: ListTile(
                    leading: CircleAvatar(
                      radius: 26,
                      backgroundColor: item['color'] as Color,
                      child: Icon(
                        item['icon'] as IconData,
                        color: Colors.white,
                        size: 28,
                      ),
                    ),
                    title: Text(
                      item['title'] as String,
                      style: const TextStyle(
                        fontSize: 20,
                        fontWeight: FontWeight.bold,
                        color: Color(0xFF4A148C),
                      ),
                    ),
                    subtitle: Text(
                      item['subtitle'] as String,
                      style: const TextStyle(fontSize: 16, color: Colors.black87),
                    ),
                  ),
                ),
              ),
          ],
        ),
      ),
    );
  }
}
