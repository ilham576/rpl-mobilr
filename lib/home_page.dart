import 'package:flutter/material.dart';

class HomePage extends StatefulWidget {
  const HomePage({super.key});

  @override
  State<HomePage> createState() => _HomePageState();
}

class _HomePageState extends State<HomePage> {
  final Color primaryRed = const Color(0xFFC2000E);
  int _current = 0;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      bottomNavigationBar: ClipRRect(
        borderRadius: const BorderRadius.vertical(top: Radius.circular(20)),
        child: BottomNavigationBar(
          backgroundColor: primaryRed,
          currentIndex: _current,
          selectedItemColor: Colors.white,
          unselectedItemColor: Colors.white70,
          onTap: (i) {
            setState(() => _current = i);
            if (i == 1) Navigator.pushNamed(context, '/edit');
          },
          items: const [
            BottomNavigationBarItem(icon: Icon(Icons.home), label: ''),
            BottomNavigationBarItem(icon: Icon(Icons.person), label: ''),
            BottomNavigationBarItem(icon: Icon(Icons.notifications), label: ''),
          ],
        ),
      ),
      body: Stack(
        children: [
          // header merah
          Container(
            height: 180,
            decoration: BoxDecoration(
              gradient: LinearGradient(
                colors: [primaryRed, primaryRed.withOpacity(0.9)],
                begin: Alignment.topCenter,
                end: Alignment.bottomCenter,
              ),
            ),
          ),

          // konten putih melengkung
          Positioned.fill(
            top: 120,
            child: Container(
              decoration: const BoxDecoration(
                color: Colors.white,
                borderRadius: BorderRadius.vertical(top: Radius.circular(28)),
              ),
              padding: const EdgeInsets.all(20),
              child: ListView(
                children: [
                  Row(
                    children: [
                      Expanded(
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: const [
                            Text(
                              'Hi, LiA!',
                              style: TextStyle(
                                fontSize: 22,
                                fontWeight: FontWeight.bold,
                              ),
                            ),
                            SizedBox(height: 4),
                            Text('Sabtu, 19 Juni 2025'),
                          ],
                        ),
                      ),
                      GestureDetector(
                        onTap: () => Navigator.pushNamed(context, '/edit'),
                        child: const CircleAvatar(
                          radius: 28,
                          backgroundImage: AssetImage('assets/profile.png'),
                        ),
                      ),
                    ],
                  ),
                  const SizedBox(height: 24),
                  const Text(
                    'Mata Kuliah',
                    style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
                  ),
                  const SizedBox(height: 12),
                  _courseCard('Jaringan Komputer', 'Yasir Arafat', 'TI-11'),
                  _courseCard('Rekayasa Perangkat Lunak', 'Yusril Eka Mahendra',
                      'TI-4'),
                  _courseCard('Pemrograman Web', 'Ferry Faisal', 'TI-12'),
                  const SizedBox(height: 24),
                  const Text(
                    'Tugas',
                    style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
                  ),
                  const SizedBox(height: 12),
                  _taskCard('PBL Kelompok', 'Sept 25'),
                  _taskCard('Project RPL', 'Sept 30'),
                  _taskCard('Project Pemrograman Web', 'Okt 9'),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }

  Widget _courseCard(String title, String dosen, String kelas) {
    return Container(
      margin: const EdgeInsets.only(bottom: 8),
      decoration: BoxDecoration(
        border: Border.all(color: const Color(0xFFC2000E)),
        borderRadius: BorderRadius.circular(8),
        color: const Color(0xFFFFE5E5),
      ),
      child: ListTile(
        title: Text(title),
        subtitle: Text(dosen),
        trailing: Text(kelas),
      ),
    );
  }

  Widget _taskCard(String title, String date) {
    return Container(
      margin: const EdgeInsets.only(bottom: 8),
      decoration: BoxDecoration(
        border: Border.all(color: const Color(0xFFC2000E)),
        borderRadius: BorderRadius.circular(8),
        color: const Color(0xFFFFCCCC),
      ),
      child: ListTile(
        title: Text(title),
        trailing: Text(date),
      ),
    );
  }
}
