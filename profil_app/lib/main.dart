import 'package:flutter/material.dart';
import 'halo.dart';
import 'profil.dart';

void main() {
  runApp(const MainApp());
}

class MainApp extends StatelessWidget {
  const MainApp({super.key});

  @override
  Widget build(BuildContext context) {
    return const MaterialApp(
      title: 'Get to Know Me',
      debugShowCheckedModeBanner: false,
      home: MyHomePage(title: 'Get to Know Me'),
    );
  }
}

class MyHomePage extends StatelessWidget {
  const MyHomePage({super.key, required this.title});

  final String title;

  @override
  Widget build(BuildContext context) {
    final inisial = profilUtama.nama.isNotEmpty
        ? profilUtama.nama[0].toUpperCase()
        : '?';

    return Scaffold(
      backgroundColor: const Color(0xFFFAF6F4),
      appBar: AppBar(
        backgroundColor: const Color(0xFF800020),
        centerTitle: true,
        elevation: 0,
        title: Text(
          title,
          style: const TextStyle(
            fontWeight: FontWeight.w600,
            color: Colors.white,
          ),
        ),
      ),
      body: Center(
        child: Padding(
          padding: const EdgeInsets.all(24),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              CircleAvatar(
                radius: 45,
                backgroundColor: const Color(0xFF800020),
                child: Text(
                  inisial,
                  style: const TextStyle(
                    fontSize: 32,
                    fontWeight: FontWeight.w600,
                    color: Colors.white,
                  ),
                ),
              ),
              const SizedBox(height: 16),
              Text(
                profilUtama.nama,
                style: const TextStyle(
                  fontSize: 22,
                  fontWeight: FontWeight.bold,
                  color: Color(0xFF800020),
                ),
              ),
              const SizedBox(height: 6),
              Text(
                profilUtama.sapa(),
                style: const TextStyle(color: Colors.black54),
              ),
              const SizedBox(height: 24),
              Container(
                width: double.infinity,
                padding: const EdgeInsets.all(20),
                decoration: BoxDecoration(
                  color: Colors.white,
                  borderRadius: BorderRadius.circular(16),
                ),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    const Text(
                      'About Me!',
                      style: TextStyle(
                        fontSize: 18,
                        fontWeight: FontWeight.bold,
                        color: Color(0xFF800020),
                      ),
                    ),
                    const SizedBox(height: 14),
                    Text('Program Studi: ${profilUtama.programStudi}'),
                    const SizedBox(height: 8),
                    Text('Semester: ${profilUtama.semester}'),
                    const SizedBox(height: 14),
                    const Text(
                      'Minat',
                      style: TextStyle(fontWeight: FontWeight.w600),
                    ),
                    const SizedBox(height: 8),
                    Wrap(
                      spacing: 8,
                      children: profilUtama.minat.map((item) {
                        return Chip(
                          label: Text(item),
                          backgroundColor: const Color(0xFFF2E1E5),
                          labelStyle: const TextStyle(
                            color: Color(0xFF800020),
                          ),
                        );
                      }).toList(),
                    ),
                  ],
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
