import 'package:flutter/material.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'Praktikum 3 - Dadan Julianto',
      theme: ThemeData(
        colorScheme: ColorScheme.fromSeed(seedColor: Colors.orange),
        useMaterial3: true,
      ),
      home: const ClassroomPage(),
    );
  }
}

class ClassroomPage extends StatelessWidget {
  const ClassroomPage({super.key});

  @override
  Widget build(BuildContext context) {
    final List<Map<String, String>> assignments = List.generate(
      15,
      (index) => {
        "title": "Tugas Praktikum Ke-${index + 1}",
        "desc": "Lengkapi tampilan kartu list dan rapikan warna komponen modul ke-${index + 1}.",
        "date": index == 0 ? "Due tomorrow" : (index == 1 ? "Posted today" : "Materials added"),
        "type": index % 3 == 0 ? "A" : (index % 3 == 1 ? "Q" : "P"), 
      },
    );

    return Scaffold(
      appBar: AppBar(
        backgroundColor: Colors.white,
        elevation: 0,
        leading: const Icon(Icons.menu, color: Colors.black54),
        title: const Text("Classroom", style: TextStyle(color: Colors.black54, fontSize: 18)),
        actions: [
          const CircleAvatar(
            radius: 15,
            backgroundColor: Colors.orange,
            child: Text("D", style: TextStyle(color: Colors.white, fontSize: 12)),
          ),
          const SizedBox(width: 15),
          const Icon(Icons.more_vert, color: Colors.black54),
          const SizedBox(width: 10),
        ],
      ),
      body: Column(
        children: [
          Container(
            width: double.infinity,
            padding: const EdgeInsets.all(20),
            margin: const EdgeInsets.all(12),
            decoration: BoxDecoration(
              color: Colors.orange.shade800,
              borderRadius: BorderRadius.circular(8),
              image: const DecorationImage(
                image: NetworkImage('https://www.gstatic.com/classroom/themes/img_read.jpg'),
                fit: BoxFit.cover,
                opacity: 0.2,
              ),
            ),
            child: const Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text("Praktikum 3", style: TextStyle(color: Colors.white, fontSize: 22, fontWeight: FontWeight.bold)),
                Text("Row, Column, Expanded, & Card", style: TextStyle(color: Colors.white, fontSize: 14)),
              ],
            ),
          ),
          
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 10),
            child: Row(
              mainAxisAlignment: MainAxisAlignment.start,
              children: [
                _buildTabItem("Stream", true),
                _buildTabItem("Classwork", false),
                _buildTabItem("People", false),
              ],
            ),
          ),
          const Divider(height: 1),

          Expanded(
            child: ListView.builder(
              itemCount: assignments.length,
              itemBuilder: (context, index) {
                return Card(
                  elevation: 0.5,
                  margin: const EdgeInsets.symmetric(horizontal: 12, vertical: 6),
                  shape: RoundedRectangleBorder(
                    side: BorderSide(color: Colors.grey.shade300, width: 1),
                    borderRadius: BorderRadius.circular(8),
                  ),
                  child: Padding(
                    padding: const EdgeInsets.all(16.0),
                    child: Row(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        CircleAvatar(
                          backgroundColor: _getAvatarColor(assignments[index]["type"]!),
                          child: Icon(_getIcon(assignments[index]["type"]!), color: Colors.white),
                        ),
                        const SizedBox(width: 16),
                        
                        Expanded(
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Row(
                                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                                children: [
                                  Text(
                                    assignments[index]["title"]!,
                                    style: const TextStyle(fontWeight: FontWeight.bold, fontSize: 15),
                                  ),
                                  Text(
                                    assignments[index]["date"]!,
                                    style: TextStyle(fontSize: 11, color: Colors.grey.shade600),
                                  ),
                                ],
                              ),
                              const SizedBox(height: 4),
                              Text(
                                assignments[index]["desc"]!,
                                style: const TextStyle(fontSize: 13, color: Colors.black87),
                              ),
                              const SizedBox(height: 12),
                              const Divider(),
                              Row(
                                children: [
                                  const Icon(Icons.assignment_outlined, size: 18, color: Colors.orange),
                                  const SizedBox(width: 8),
                                  Text("View task", style: TextStyle(color: Colors.orange.shade900, fontSize: 13, fontWeight: FontWeight.w500)),
                                  const SizedBox(width: 20),
                                  const Icon(Icons.chat_bubble_outline, size: 18, color: Colors.orange),
                                  const SizedBox(width: 8),
                                  Text("Comment", style: TextStyle(color: Colors.orange.shade900, fontSize: 13, fontWeight: FontWeight.w500)),
                                ],
                              )
                            ],
                          ),
                        ),
                      ],
                    ),
                  ),
                );
              },
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildTabItem(String label, bool isActive) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
      margin: const EdgeInsets.only(right: 8, bottom: 8, top: 8),
      decoration: BoxDecoration(
        color: isActive ? Colors.orange.shade50 : Colors.transparent,
        borderRadius: BorderRadius.circular(20),
        border: Border.all(color: isActive ? Colors.orange : Colors.grey.shade400),
      ),
      child: Text(
        label,
        style: TextStyle(
          color: isActive ? Colors.orange.shade900 : Colors.grey.shade700, 
          fontWeight: isActive ? FontWeight.bold : FontWeight.normal
        ),
      ),
    );
  }

  Color _getAvatarColor(String type) {
    if (type == "A") return Colors.grey.shade600;
    if (type == "Q") return Colors.blue.shade700;
    return Colors.orange.shade600;
  }

  IconData _getIcon(String type) {
    if (type == "A") return Icons.assignment;
    if (type == "Q") return Icons.quiz;
    return Icons.description;
  }
}