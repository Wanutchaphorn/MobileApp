import 'package:flutter/material.dart';

void main() {
  runApp(const Hobby());
}

class Hobby extends StatelessWidget {
  const Hobby({super.key});

  @override
  Widget build(BuildContext context) {
        return SingleChildScrollView(
          child: Container(
            height: MediaQuery.of(context).size.height, 
            padding: const EdgeInsets.all(16),
            decoration: const BoxDecoration(
              gradient: LinearGradient(
                colors: [Color(0xFFFFF3E0), Color(0xFFFFE0B2)],
                begin: Alignment.topCenter,
                end: Alignment.bottomCenter,
              ),
            ),
            child: Column(
              children: [
                const SizedBox(height: 20),
                const Text(
                  'งานอดิเรกของฉัน',
                  style: TextStyle(
                    fontSize: 28,
                    fontWeight: FontWeight.bold,
                    color: Color(0xFFE65100),
                  ),
                ),
                const SizedBox(height: 10),
                const Icon(
                  Icons.pets,
                  color: Color(0xFFFB8C00),
                  size: 50,
                ),
                const SizedBox(height: 20),


                ClipRRect(
                  borderRadius: BorderRadius.circular(16),
                  child: Image.asset(
                    'assets/images/2.jpg', 
                    fit: BoxFit.cover,
                    height: 200,
                    width: double.infinity,
                  ),
                ),
                const SizedBox(height: 20),


                Container(
                  padding: const EdgeInsets.all(16),
                  decoration: BoxDecoration(
                    color: Colors.white.withOpacity(0.9),
                    borderRadius: BorderRadius.circular(12),
                    boxShadow: [
                      BoxShadow(
                        color: Colors.orange.withOpacity(0.2),
                        blurRadius: 8,
                        offset: const Offset(0, 4),
                      ),
                    ],
                  ),
                  child: const Text(
                    'ชอบใช้เวลาว่างอยู่กับแมว เล่นกับมัน ลูบขนฟูนุ่มๆ และมองดูแมวหลับ '
                    'ความน่ารักของมันช่วยให้รู้สึกผ่อนคลายและมีความสุขทุกครั้งที่ได้อยู่ด้วยกัน',
                    style: TextStyle(
                      fontSize: 18,
                      color: Colors.black87,
                      height: 1.5,
                    ),
                    textAlign: TextAlign.center,
                  ),
                ),

                const SizedBox(height: 20),

                Wrap(
                  spacing: 20,
                  runSpacing: 10,
                  alignment: WrapAlignment.center,
                  children: const [
                    Icon(Icons.favorite, color: Colors.pink, size: 36),
                    Icon(Icons.pets, color: Colors.brown, size: 36),
                    Icon(Icons.catching_pokemon, color: Colors.orange, size: 36),
                    Icon(Icons.home, color: Colors.deepOrange, size: 36),
                  ],
                ),
                const SizedBox(height: 30),
              ],
            ),
          ),
        );
  }
}
