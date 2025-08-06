import 'package:flutter/material.dart';

void main() {
  runApp(const Traval());
}

class Traval extends StatelessWidget {
  const Traval({super.key});

  @override
  Widget build(BuildContext context) {
    final travelPlaces = [
      {
        'icon': Icons.cloud,
        'title': 'สกายวอค กาญจนบุรี',
        'image': 'assets/images/3.jpg', 
      },
      {
        'icon': Icons.terrain,
        'title': 'เขางู ราชบุรี',
        'image': 'assets/images/4.jpg',
      },
      {
        'icon': Icons.water,
        'title': 'น้ำตกเอราวัณ',
        'image': 'assets/images/5.jpg',
      },
    ];

    return SingleChildScrollView(
      child: Container(
        padding: const EdgeInsets.all(16),
        decoration: const BoxDecoration(
          gradient: LinearGradient(
            colors: [Color(0xFFE0F7FA), Color(0xFFB2EBF2)],
            begin: Alignment.topCenter,
            end: Alignment.bottomCenter,
          ),
        ),
        child: Column(
          children: [
            const SizedBox(height: 20),
            const Text(
              'สถานที่ท่องเที่ยว',
              style: TextStyle(
                fontSize: 28,
                fontWeight: FontWeight.bold,
                color: Color(0xFF006064),
              ),
            ),
            const SizedBox(height: 20),

          
            for (var place in travelPlaces)
              Card(
                elevation: 6,
                margin: const EdgeInsets.symmetric(vertical: 10),
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(16),
                ),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    
                    ClipRRect(
                      borderRadius: const BorderRadius.vertical(top: Radius.circular(16)),
                      child: Container(
                        color: Colors.grey[300],
                        height: 250,
                        width: double.infinity,
                        child: place['image'] != null
                            ? Image.asset(
                                place['image'] as String,
                                fit: BoxFit.cover,
                              )
                            : const Icon(
                                Icons.image,
                                size: 80,
                                color: Colors.grey,
                              ),
                      ),
                    ),

  
                    Padding(
                      padding: const EdgeInsets.all(12.0),
                      child: Row(
                        children: [
                          CircleAvatar(
                            backgroundColor: Colors.teal,
                            child: Icon(
                              place['icon'] as IconData,
                              color: Colors.white,
                            ),
                          ),
                          const SizedBox(width: 12),
                          Text(
                            place['title'] as String,
                            style: const TextStyle(
                              fontSize: 20,
                              fontWeight: FontWeight.bold,
                              color: Color(0xFF004D40),
                            ),
                          ),
                        ],
                      ),
                    ),
                  ],
                ),
              ),
          ],
        ),
      ),
    );
  }
}
