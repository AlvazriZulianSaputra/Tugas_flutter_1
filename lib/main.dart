import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return const CupertinoApp(
      debugShowCheckedModeBanner: false,
      title: 'Telegram prototype',
      theme: CupertinoThemeData(
        primaryColor: Color.fromARGB(255, 255, 255, 255),
      ),
      home: HomePage(),
    );
  }
}

class HomePage extends StatelessWidget {
  const HomePage({super.key});

  final List<Map<String, String>> chats = const [
    {"name": "Seved Messages", "message": "Video", "time": "10:45"},
    {"name": "Alvazri", "message": "Lagi ngoding?", "time": "09:20"},
    {
      "name": "Grup sekolah",
      "message": "Oke, makasih ya 🙏",
      "time": "Kemarin"
    },
    {
      "name": "Grup MC",
      "message": "Ada update baru di Mc 1.21",
      "time": "Senin"
    },
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Color.fromARGB(255, 255, 255, 255),
      appBar: const CupertinoNavigationBar(
        backgroundColor: Color.fromARGB(255, 0, 136, 204),
        leading: Row(
          children: [
            Icon(CupertinoIcons.line_horizontal_3),
            SizedBox(width: 10),
            Text(
              'Telegram',
              style: TextStyle(
                fontSize: 16,
                color: Colors.white,
                fontWeight: FontWeight.w700,
              ),
            ),
          ],
        ),
        trailing: Icon(CupertinoIcons.search),
      ),
      body: ListView.builder(
        itemCount: chats.length,
        itemBuilder: (context, index) {
          final chat = chats[index];
          return ListTile(
            leading: const CircleAvatar(
              child: Icon(Icons.person),
            ),
            title: Text(chat["name"]!),
            subtitle: Text(chat["message"]!),
            trailing: Text(
              chat["time"]!,
              style: const TextStyle(
                  color: Color.fromARGB(255, 255, 255, 255), fontSize: 12),
            ),
          );
        },
      ),
      floatingActionButton: FloatingActionButton(
        onPressed: () {},
        child: const Icon(CupertinoIcons.pen),
      ),
    );
  }
}
